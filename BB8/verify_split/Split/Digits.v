(** An unconditional check of the final twelve digits, with the final
    write counted. No assumption is made about the tape before start. *)
From Split Require Export UResult Vector.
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
Lemma num_done :
  calc 436648820926 388719146945 591796667366 591796667366
       429558074084 47849697292 25519838551 786815643178 mod dec12=297662721693.
Proof. vm_compute. reflexivity. Qed.

Lemma print_low : forall h j k m a b c d u v,
  rem12 h 436648820926 -> rem12 j 388719146945 ->
  rem12 k 591796667366 -> rem12 m 591796667366 ->
  rem12 a 429558074084 -> rem12 b 47849697292 ->
  rem12 c 25519838551 -> rem12 d 786815643178 ->
  v=calc h j k m a b c d+Mz*u -> v mod dec12=297662721693.
Proof.
  intros h j k m a b c d u v [r H] [s J] [t K] [p M] [f A] [w B] [x C] [y D] V.
  set (z:=3*f+2*w+3*x+2*y+r+8*s-2*p+t*(40*Qz-591796667366-k-9)+(Mz/dec12)*u).
  assert (F:v=calc 436648820926 388719146945 591796667366 591796667366
      429558074084 47849697292 25519838551 786815643178+z*dec12).
  { rewrite V. unfold z,calc. rewrite H,J,K,M,A,B,C,D.
    replace (Mz*u) with (dec12*(Mz/dec12)*u) by (rewrite <-factor;reflexivity). ring. }
  rewrite F,Z.mod_add by discriminate. exact num_done.
Qed.

Open Scope nat_scope.
Lemma final_digits : forall score, evidence score ->
   (Z.of_nat score mod 1000000000000=297662721693)%Z.
Proof.
  intros score (x&l&a&b&c&d&h&v&H0&T&Live&->).
  destruct H0 as [H [k [r M]]].
  change (models x l h false v H k r) in M.
  unfold marked in T. destruct (peeks x) as [|p| |] eqn:P;try discriminate.
  repeat rewrite andb_true_iff in T.
  destruct T as [[[[[A B] C] D] [[[Sh Sj] Sk] Sp]] [[[Sa Sb] Sc] Sd]].
  pose proof (wallet_ok M) as W.
  pose proof (lpos_ok _ _ A l (funds W) (count_vars W)) as AP.
  pose proof (lpos_ok _ _ B l (funds W) (count_vars W)) as BP0.
  pose proof (lpos_ok _ _ C l (funds W) (count_vars W)) as CP.
  pose proof (lpos_ok _ _ D l (funds W) (count_vars W)) as DP.
  pose proof (entries M) as F. rewrite P in F. cbn [depicts] in F.
  destruct F as [m [L V]].
  pose proof (flower (fringe M)) as R. rewrite P in R.
  destruct (pre_calc _ _ _ _ _ _ h (value_of l a) (value_of l b)
     (value_of l c) (value_of l d) (live_order _ _ _ _ Live) R V) as [u U].
  eapply print_low;[| | | | | | | |exact U].
  - rewrite <-(height M). exact (stamp_ok _ _ Sh l).
  - rewrite <-(tally M). exact (stamp_ok _ _ Sj l).
  - rewrite <-(latest_level M). exact (stamp_ok _ _ Sk l).
  - rewrite <-L. exact (stamp_ok _ _ Sp l).
  - unfold value_of. rewrite Z2Nat.id by lia. exact (stamp_ok _ _ Sa l).
  - unfold value_of. rewrite Z2Nat.id by lia. exact (stamp_ok _ _ Sb l).
  - unfold value_of. rewrite Z2Nat.id by lia. exact (stamp_ok _ _ Sc l).
  - unfold value_of. rewrite Z2Nat.id by lia. exact (stamp_ok _ _ Sd l).
Qed.

Local Opaque F_omega_plus_one anchor_bound.
Theorem split_digits :
   exists time score, run_Z champion time score /\
     F_omega_plus_one 172 < score /\ score < time /\ time < F_omega_plus_one 173 /\
     (Z.of_nat score mod 1000000000000=297662721693)%Z.
Proof.
  destruct measured as [n [s [R [L [T [U [_ V]]]]]]].
  exists n,s. split;[exact R|].
  split;[exact (Nat.le_lt_trans _ _ _ lower172 L)|]. split;[exact T|].
  split;[exact (Nat.lt_le_trans _ _ _ U top173)|exact (final_digits _ V)].
Qed.
Check split_digits.
Print Assumptions split_digits.
