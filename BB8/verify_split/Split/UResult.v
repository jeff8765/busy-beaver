(** Simultaneous bounds for ones and time from the printed start.
    A single checked trajectory gives the size and the residue evidence. *)
From Split Require Export UAbsorb GRoute.
From SplitCert Require Export FinalCall.
From GCert Require Graham.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Local Opaque f evalR commonA commonV Nat.iter fin_fgh omega GSeed.seed
  start_table drive first_word final_word plans ceiling172 travel_cost.

Definition F_omega_plus_one (x:nat) := Nat.iter x omega x.
Definition anchor_bound := Nat.iter 172 omega anchor.

Lemma lower172 : F_omega_plus_one 172 <= anchor_bound.
Proof.
  apply (it_base omega omega_steep omega_mono);[lia|].
  assert (P:172<=fin_fgh 2 6).
  { rewrite f2_pow. change (172<=64*6). lia. }
  pose proof (f_index 2 5 6 ltac:(lia) ltac:(lia)).
  unfold anchor. lia.
Qed.
Lemma top173 : ceiling172<=F_omega_plus_one 173.
Proof.
  assert (T:fin_fgh 20 100<=omega 173).
  { change (fin_fgh 20 100<=fin_fgh 173 173).
    eapply Nat.le_trans;[|apply (f_index 20 173);lia]. apply f_mono;lia. }
  unfold F_omega_plus_one. rewrite itr.
  exact (it_base _ omega_steep omega_mono 172 (fin_fgh 20 100) (omega 173)
    ltac:(pose proof (steep_f 20 100 ltac:(lia));lia) T).
Qed.
Local Opaque Graham.A Graham.g.
Lemma start_above : Graham.g 1 + 2 <= anchor.
Proof.
  change (Graham.A 4 3 + 2 <= anchor). unfold anchor.
  pose proof (Graham.arrows_upper 4 3 ltac:(lia)).
  change (Graham.A 4 3<=fin_fgh 5 6) in H. lia.
Qed.
Local Opaque anchor.
Lemma extra_level : Graham.g 173 + 2 <= anchor_bound.
Proof.
  exact (Graham.graham_iterations 172 1 anchor
    ltac:(pose proof (Graham.g_lower 1);pose proof start_above;lia) start_above).
Qed.
Lemma upper_level : ceiling172 < Graham.g 174.
Proof. exact (Graham.ceilings 172). Qed.
Lemma at173 : strong_target 173=anchor_bound.
Proof. unfold strong_target,anchor_bound. reflexivity. Qed.
Local Opaque F_omega_plus_one anchor_bound strong_target.

(** Information retained for the final digit calculation. *)
Definition value_of l a := Z.to_nat (number l a).
Definition evidence (score:nat) :=
  exists x l a b c d h v,
    honest x l (State h false v) /\ marked x [a;b;c;d]=true /\
    live (view final_word (vals l [a;b;c;d])) h false v /\
    score=preScore (value_of l a) (value_of l b) (value_of l c) (value_of l d) h v.

Definition bounded_run time score :=
    run_Z champion time score /\ anchor_bound < score /\ score < time /\
    time < ceiling172 /\ halts_in championTM c0 (time-1) /\ evidence score.

Lemma endpoint_price : forall x m l r k, honest x l r ->
   wins x m && deep x && marked x m=true ->
   limited ceiling172 r (vals l m) k ->
   journey k commonLeft Split.UEnvelope.initial (view final_word (vals l m)) r ->
   exists time score, bounded_run time score.
Proof.
  intros x m l [h z v] k M0 B0 T J.
  pose proof M0 as [H [j [rho M]]].
  change (models x l h z v H j rho) in M.
  apply andb_true_iff in B0 as [B0 Stamp].
  unfold wins in B0. repeat rewrite andb_true_iff in B0.
  destruct B0 as [[[[Z0 P] L] N] D0]. apply Nat.eqb_eq in L,N.
  rewrite (flag_ok M) in Z0. apply negb_true_iff in Z0. subst z.
  pose proof (wallet_ok M) as W.
  pose proof (lpos_ok _ _ P l (funds W) (count_vars W)) as G.
  rewrite (height M) in G.
  pose proof (deep_ok _ _ _ _ _ _ _ _ M N D0) as Deep.
  rewrite at173 in Deep.
  destruct m as [|a [|b [|c [|d [|e m]]]]]; cbn [length] in L;try discriminate.
  pose proof (trip_held _ _ _ _ _ J live_start) as Live.
  destruct T as [t [U [K [V [D [[Y F] C]]]]]].
  cbn [vec remH] in V,Y,F.
  set (q:=number l a). set (w:=number l b).
  set (u:=number l c). set (p:=number l d).
  change (marks t [q;w;u;p]) in D.
  pose proof (mark_nth t _ 0 D) as R0. pose proof (mark_nth t _ 1 D) as R1.
  pose proof (mark_nth t _ 2 D) as R2. pose proof (mark_nth t _ 3 D) as R3.
  cbn [nth] in R0,R1,R2,R3.
  pose proof (from_blank k _ _ J) as E.
  change (reachable (travel_cost k) (view final_word [q;w;u;p]) h false v) in E.
  rewrite finish_view in E.
  destruct (ending k _ _ _ _ _ _ t E ltac:(lia) F ltac:(lia) ltac:(lia) ltac:(lia) ltac:(lia) Y V)
     as [n [Run [Later [Price Halts]]]].
  exists n. eexists. unfold bounded_run. split;[exact Run|].
  split;[pose proof (score_large (Z.to_nat q) (Z.to_nat w) (Z.to_nat u) (Z.to_nat p) h v);lia|].
  split;[exact Later|]. split;[exact (Nat.le_lt_trans _ _ _ (Nat.le_trans _ _ _ Price (absorb _ _ U K)) C)|].
  split;[exact Halts|]. unfold evidence. exists x,l,a,b. exists c,d,h,v. split;[exact M0|]. split;[exact Stamp|].
  split;[exact Live|reflexivity].
Qed.

Theorem measured : exists time score, bounded_run time score.
Proof.
  pose proof last_checked as C. unfold last_success in C.
  destruct (drive machine plans start_table []) as [[x m]|] eqn:D;[|discriminate].
  destruct honest_start as [l M].
  destruct (record_drive machine honest sound_machine plans first_word final_word
       start_table [] x m l _ route_checked M (Forall_nil _) D)
     as [t [r [k [A [_ [L J]]]]]].
  change (journey k (view first_word []) Split.UEnvelope.initial (view final_word (vals t m)) r) in J.
  rewrite start_view in J. exact (endpoint_price _ _ _ _ _ A C (envelope _ _ _ L) J).
Qed.

Theorem exact_split :
  exists time score, run_Z champion time score /\
    F_omega_plus_one 172 < score /\ anchor_bound < score /\
    score<time /\ time<ceiling172 /\ time<F_omega_plus_one 173 /\
    Graham.g 173<score /\ time<Graham.g 174 /\
    (forall m count, run_Z champion m count -> m=time /\ count=score).
Proof.
  destruct measured as [n [s [R [L [G [U _]]]]]].
  pose proof lower172. pose proof top173. pose proof extra_level. pose proof upper_level.
  exists n,s. split;[exact R|].
  split;[lia|]. split;[exact L|]. split;[exact G|]. split;[exact U|].
  split;[lia|]. split;[lia|]. split;[lia|].
  intros m count T. exact (G12.GEndpoint.run_Z_unique _ _ _ _ _ T R).
Qed.

Theorem BB8_lower172 : forall B,
  (forall tm n, halts_in tm c0 n -> n<=B) -> F_omega_plus_one 172 < B.
Proof.
  intros B H. destruct measured as [n [s [_ [L [G [_ [R _]]]]]]].
  pose proof (H _ _ R). pose proof lower172. lia.
Qed.
From Coq Require Import String.
Local Open Scope string_scope.
Print champion.
Check exact_split.
Print Assumptions exact_split.
Print Assumptions BB8_lower172.
