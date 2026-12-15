(** Recombine the two projections of a ledger operation. The word and
    numerical proofs must supply exactly the same script. *)
From SplitCert Require Export Engine.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition held (w:bits) (r:regs) := live w (remH r) (flag r) (vec r).

Lemma sync_one : forall i a b r s,
    strip_step i a b -> pulse_step i r s -> held a r -> held b s.
Proof.
  intros i a b r s P K J. destruct P; inversion K; subst;
    unfold held in J |- *; cbn [remH flag vec] in J |- *.
  - eapply live_even; eassumption.
  - eapply live_pos; eassumption.
  - eapply live_zero; eassumption.
  - eapply live_fold; eassumption.
Qed.

Lemma sync_script : forall p a b r s,
    plays p a b -> follows p r s -> held a r -> held b s.
Proof.
  intros p a b r s P. revert r s.
  induction P as [a|i t a b c R U I]; intros r s K H; inversion K; subst.
  - exact H.
  - eapply I; [eassumption|]. eapply sync_one; eassumption.
Qed.

Lemma sync_times : forall p q a b r s,
    times (plays p) q a b -> times (follows p) q r s ->
    held a r -> held b s.
Proof.
  intros p q a b r s P. revert r s.
  induction P as [a|q a b c R U I]; intros r s K H; inversion K; subst.
  - exact H.
  - eapply I; [eassumption|]. eapply sync_script; eassumption.
Qed.
