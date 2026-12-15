(** An unconditional check of the final twelve digits, with the final
    write counted. No assumption is made about the tape before start. *)
From Tail Require Export Capture Vector.
From G12 Require Import GEight.
Set Default Goal Selector "!".
Open Scope Z_scope.
Local Opaque drive plans machine start_table Qz Mz.

Lemma dot_zero : forall c,
  forallb (fun a=>Z.eqb (a mod dec12) 0) c=true ->
  forall l, exists u, dot c l=dec12*u.
Proof.
  induction c as [|a c IH];intros H l.
  - exists 0. rewrite Z.mul_0_r. reflexivity.
  - cbn [forallb] in H. apply andb_true_iff in H. destruct H as [E T].
    apply Z.eqb_eq in E.
    destruct l as [|b l];[exists 0;rewrite dot_nil,Z.mul_0_r;reflexivity|].
    destruct (IH T l) as [w W]. rewrite dot_cons,W.
    apply Z.mod_divide in E;[|discriminate]. destruct E as [t K].
    exists (t*b+w). rewrite K. ring.
Qed.
Definition rem12 x r := exists t, x=r+dec12*t.
Lemma stamp_ok : forall x z, stamp x z=true -> forall l, rem12 (number l x) z.
Proof.
  intros x z S0 l. unfold stamp in S0. apply andb_true_iff in S0.
  destruct S0 as [E T]. apply Z.eqb_eq in E. rewrite Z.mod_eq in E by discriminate.
  destruct (dot_zero _ T l) as [u W]. rewrite number_dot,W.
  exists (free x/dec12+u). rewrite <-E. ring.
Qed.
Lemma factor : Mz=dec12*(Mz/dec12).
Proof. vm_compute. reflexivity. Qed.
Lemma num_done : calc 859116148050 304643985921 127245575970 127245575970 706439045972
  mod dec12=950039047533.
Proof. vm_compute. reflexivity. Qed.
Lemma print_low : forall h j k m a u v,
  rem12 h 859116148050 -> rem12 j 304643985921 ->
  rem12 k 127245575970 -> rem12 m 127245575970 -> rem12 a 706439045972 ->
  v=calc h j k m a+Mz*u -> v mod dec12=950039047533.
Proof.
  intros h j k m a u v [r H] [s J] [t K] [p M] [q A] V.
  set (d:=2*q+r+8*s-2*p+t*(40*Qz-127245575970-k-9)+(Mz/dec12)*u).
  assert (F:v=calc 859116148050 304643985921 127245575970 127245575970 706439045972+d*dec12).
  { rewrite V. unfold d,calc. rewrite H,J,K,M,A.
    replace (Mz*u) with (dec12*(Mz/dec12)*u) by (rewrite <-factor; reflexivity). ring. }
  rewrite F,Z.mod_add by discriminate. exact num_done.
Qed.

Open Scope nat_scope.
Lemma exact_last : forall x m l r, honest x l r -> running final_word (vals l m) r ->
   marked x m=true -> exists time score, run_Z champion time score /\
      (Z.of_nat score mod 1000000000000=950039047533)%Z.
Proof.
  intros x m l [h z v] [H [k [e M]]] R B.
  change (models x l h z v H k e) in M.
  unfold marked in B.
  destruct (peeks x) as [|p| |] eqn:P;try discriminate.
  destruct m as [|a [|b t]];try discriminate.
  repeat rewrite andb_true_iff in B.
  destruct B as [[[[[[[Z0 H0] A0] Sh] Sj] Sk] Sp] Sa].
  rewrite (flag_ok M) in Z0. subst z.
  pose proof (wallet_ok M) as W.
  pose proof (lpos_ok _ _ H0 l (funds W) (count_vars W)) as HP.
  pose proof (lpos_ok _ _ A0 l (funds W) (count_vars W)) as AP.
  rewrite (height M) in HP.
  assert (HH:0<h) by lia.
  assert (UU:0<2*Z.to_nat (number l a)+1) by lia.
  unfold running,vals in R. change (live (view final_word [number l a]) h true v) in R.
  rewrite finish_view in R.
  destruct (normalized_terminal _ _ _ _ R UU HH) as [n [c [S0 [T0 V0]]]].
  eexists _,_. split;[exact (count_last _ _ (append_halt _ _ _ S0 T0 V0))|].
  pose proof (entries M) as F. rewrite P in F. cbn [depicts] in F.
  destruct F as [d [D B]].
  pose proof (flower (fringe M)) as C. rewrite P in C.
  destruct (pre_calc _ _ _ _ _ _ h (Z.to_nat (number l a)) (live_order _ _ _ _ R) C B)
    as [u U].
  pose proof (tally M) as J. change (number l (indexJ x)=Z.of_nat (length v)) in J.
  eapply print_low;[| | | | |exact U].
  - rewrite <-(height M). exact (stamp_ok _ _ Sh l).
  - rewrite <-J. exact (stamp_ok _ _ Sj l).
  - rewrite <-(latest_level M). exact (stamp_ok _ _ Sk l).
  - rewrite <-D. exact (stamp_ok _ _ Sp l).
  - rewrite Z2Nat.id by lia. exact (stamp_ok _ _ Sa l).
Qed.

Theorem eight_tail : exists time score, run_Z champion time score /\
      (Z.of_nat score mod 1000000000000=950039047533)%Z.
Proof.
  pose proof capture_ok as C. unfold capture in C.
  destruct (drive machine plans start_table []) as [[x m]|] eqn:D;[|discriminate].
  destruct honest_start as [l M].
  assert (S0:running first_word (vals l []) (State commonA false commonV)).
  { change (live (view first_word []) commonA false commonV). rewrite start_view. exact live_start. }
  destruct (drive_ok machine honest sound_machine plans first_word final_word
    start_table [] x m l _ route_checked M (Forall_nil _) S0 D) as [t [b [U [A R]]]].
  exact (exact_last _ _ _ _ U R C).
Qed.
Theorem eight_digits : exists time score, run_Z champion time score /\
   F_omega_plus_one 97<score /\ score<time /\
   (Z.of_nat score mod 1000000000000=950039047533)%Z.
Proof.
  destruct eight_tail as (t&n&R&B).
  destruct champion_Z97 as (s&u&X&Y&Z0&L).
  destruct (L _ _ R) as [D E]. subst t n. exists s,u. split;[exact X|].
  split;[exact (Nat.le_lt_trans _ _ _ comparison Y)|]. split;[clear -Z0;lia|exact B].
Qed.
Check eight_digits.
Print Assumptions eight_digits.
