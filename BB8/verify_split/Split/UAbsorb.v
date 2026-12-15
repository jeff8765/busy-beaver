(** Absorb the polynomial width estimate and the final configuration
    count. Five applications of F2 already suffice. *)
From Split Require Export UEnvelope UFinish.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Local Opaque fin_fgh f Nat.iter omega.

Lemma cubic : forall t, 100<=t -> 64*t*t<=fin_fgh 2 t.
Proof.
  intros t T. rewrite f2_pow. pose proof (pow_square t ltac:(lia)). nia.
Qed.
Lemma turn_bound : forall t a b, 100<=t -> a<=t -> b<=t ->
    turn_fee a b<=fin_fgh 2 t.
Proof.
  intros t a b T A B. eapply Nat.le_trans;[|exact (cubic t T)].
  unfold turn_fee. nia.
Qed.
Lemma width_bound : forall t, 100<=t -> last_width t<=fin_fgh 2 t.
Proof.
  intros t T. eapply Nat.le_trans;[|exact (cubic t T)]. unfold last_width. nia.
Qed.
Lemma constant_budget : forall u, 100<=u -> sweepBound<=fin_fgh 2 u /\ 2019<=fin_fgh 2 u.
Proof.
  intros u U. pose proof (square_budget u U).
  change (256*128<=fin_fgh 2 u /\ 2019<=fin_fgh 2 u). lia.
Qed.
Local Opaque sweepBound.

Lemma wide_bill : forall k t, 100<=t -> k<=t ->
    bill k t<=Nat.iter 4 (fin_fgh 2) t.
Proof.
  intros k t T K. destruct (constant_budget t T) as [P Q].
  pose proof (width_bound t T) as D. pose proof (steep_f 2 t ltac:(lia)) as T1.
  set (u:=fin_fgh 2 t) in *.
  pose proof (turn_bound u 2019 160 ltac:(lia) ltac:(lia) ltac:(lia)) as J.
  pose proof (turn_bound u 512 128 ltac:(lia) ltac:(lia) ltac:(lia)) as L.
  pose proof (cubic u ltac:(lia)) as C.
  pose proof (steep_f 2 u ltac:(lia)) as T2.
  set (v:=fin_fgh 2 u) in *.
  assert (A:32+k*margin<=v) by (unfold margin;nia).
  pose proof (turn_bound v sweepBound (32+k*margin) ltac:(lia) ltac:(lia) A) as B.
  pose proof (many_times 2 v ltac:(lia) ltac:(lia)) as H.
  set (w:=fin_fgh 2 v) in *.
  assert (E:start_cost<=w) by (unfold start_cost,cost0,unit0;lia).
  change (bill k t<=fin_fgh 2 w).
  eapply Nat.le_trans;[|apply cubic;lia].
  unfold bill,travel_cost,allowance. nia.
Qed.

Theorem absorb : forall k t, 100<=t -> k<=t -> 2^bill k t<=fin_fgh 5 t.
Proof.
  intros k t T K. eapply Nat.le_trans;[|apply (f_index 3 5);lia].
  eapply Nat.le_trans;[|apply (several 2 5);lia].
  rewrite its. rewrite f2_pow.
  pose proof (it_up _ (steep_f 2) 4 t ltac:(lia)).
  pose proof (Nat.pow_le_mono_r 2 _ _ ltac:(lia) (wide_bill k t T K)). nia.
Qed.
