(** Turn the bound on the terminal vector into a bound on the
    number of ordinary transitions, including the final write. *)
From Meter Require Export Budget BEnd.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque f Nat.iter big evalR omega.

Lemma weight : forall v n, below n v ->
    mass (swept false v)<=length v*(n+5).
Proof.
  intros v n V. induction V as [|a t H V IH];[cbn;lia|].
  cbn [swept length]. rewrite Nat.mul_succ_l. destruct (endV false t).
  - rewrite mass_x. lia.
  - rewrite !mass_cat,mass_x. change (mass Vb) with 5. lia.
Qed.
Lemma bound_score : forall h v n, small n h v ->
    preScore h v<=n+11+n*(n+5).
Proof.
  intros h v n [N [H [L U]]]. unfold preScore,finalWord,rightImage.
  rewrite !mass_cat,mass_x. change (mass terminalBits) with 5.
  change (mass Vb) with 5. change (mass Jb) with 1.
  pose proof (weight _ _ U). pose proof (ZCeiling.eighth n). nia.
Qed.
Lemma square : forall n, 8<=n -> 2*n*n<=2^n.
Proof.
  intros n N. induction N;[cbn;lia|]. rewrite Nat.pow_succ_r'. nia.
Qed.
Lemma bound_clock : forall n s, 800<=n -> s<=n+11+n*(n+5) ->
    1373+2^(4*s+7)<=omega n.
Proof.
  intros n s N S0. pose proof (square n ltac:(lia)) as H.
  assert (K:4*s+7<=fin_fgh 2 n) by (rewrite f2_pow;nia).
  assert (J:1374<=fin_fgh 2 n) by (rewrite f2_pow;nia).
  change (omega n) with (fin_fgh n n).
  eapply Nat.le_trans;[|apply (f_index 3 n n);lia]. rewrite f_iter.
  eapply Nat.le_trans;[|apply (ZCeiling.many_steps 2 n 2);lia].
  rewrite !its,it0. rewrite f2_pow at 1.
  pose proof (Nat.pow_le_mono_r 2 (4*s+7) (fin_fgh 2 n) ltac:(lia) K).
  pose proof (Nat.pow_nonzero 2 (fin_fgh 2 n) ltac:(lia)). nia.
Qed.
Lemma finish : forall n h v, BPath.path W h false v -> 0<h -> small n h v ->
    exists time score, G12.GEndpoint.run_Z champion time score /\ time<=omega n.
Proof.
  intros n h v R H V. destruct (final_score _ _ R H) as [t [T [_ M]]].
  exists t,(S (preScore h v)). split;[exact T|].
  eapply Nat.le_trans;[exact M|]. apply bound_clock;[exact (proj1 V)|apply bound_score,V].
Qed.
