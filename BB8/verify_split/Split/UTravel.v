(** A journey of k passes enlarges the finite left word on any one
    pass by at most sweepBound+6 cells. This gives a polynomial width
    allowance even for the costliest compressed turns. *)
From Split Require Export UStart UTrace.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Local Opaque f Nat.iter sweepBound start_cost.

Definition margin := sweepBound+6.
Definition allowance g := turn_fee sweepBound g+32.
Definition ahead t l r := reachable t l (remH r) (flag r) (vec r).

Lemma left_growth : forall i l u, short_step i l u ->
   length u<=length l+margin.
Proof.
  intros i l u P. unfold margin. destruct P as [x l u T|x l u T|l u T|l].
  - pose proof (short_size _ _ T). rewrite length_app in H. lia.
  - pose proof (short_size _ _ T). rewrite length_app in H. lia.
  - pose proof (short_size _ _ T). rewrite length_app. change (length Y) with 2. lia.
  - rewrite length_app. change (length W) with 6. lia.
Qed.
Lemma fee_up : forall g l m, short_turn l m -> length l<=g ->
   paid_turn (turn_fee sweepBound g) l m.
Proof.
  intros g l m T L r. eapply way_more;[exact (short_priced _ _ T r)|].
  unfold turn_fee. apply Nat.mul_le_mono_l,Nat.mul_le_mono_r;lia.
Qed.

Lemma to_next : forall i l u r s, short_step i l u -> pulse_step i r s ->
   forall g t, length l<=g -> ahead t l r -> ahead (t+allowance g) u s.
Proof.
  intros i l u r s P K g t Z J. unfold ahead in J |- *.
  destruct P as [x l u T|x l u T|l u T|l];inversion K;subst;
     cbn [remH flag vec] in J |- *;unfold allowance.
  - eapply reachable_more;[|eapply step_even;[exact J|eassumption|eassumption|exact (fee_up _ _ _ T Z)]]. lia.
  - eapply reachable_more;[|eapply step_pos;[exact J|eassumption|exact (fee_up _ _ _ T Z)]]. lia.
  - eapply step_zero;[exact J|eassumption|exact (fee_up _ _ _ T Z)].
  - eapply reachable_more;[|eapply step_fold;[exact J|eassumption]]. lia.
Qed.
Lemma price_run : forall k l r m s, journey k l r m s ->
   forall g t, length l+k*margin<=g ->
   ahead t l r -> ahead (t+k*allowance g) m s.
Proof.
  intros k l r m s J. induction J as [l r|i k l u m r a s L P J I];intros g t W A.
  - replace (t+0*allowance g) with t by lia. exact A.
  - rewrite Nat.mul_succ_l in W |- *. rewrite (Nat.add_comm (k*allowance g)),Nat.add_assoc.
    apply I;[pose proof (left_growth _ _ _ L);lia|].
    exact (to_next _ _ _ _ _ L P g t ltac:(lia) A).
Qed.
Definition travel_cost k := start_cost + k * allowance (32+k*margin).
Theorem from_blank : forall k m s,
   journey k commonLeft (State commonA false commonV) m s ->
   ahead (travel_cost k) m s.
Proof.
  intros k m s T. unfold travel_cost. apply (price_run _ _ _ _ _ T).
  - assert (length commonLeft<=32) by (vm_compute;lia). lia.
  - exact common_fee.
Qed.
