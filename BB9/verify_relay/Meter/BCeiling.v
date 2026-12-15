(** The one-block time fits below the two-countdown lower bound.
    Six folds preceded the load. The size at that point limits the
    number of blocks, while one more omega bounds the loaded vector. *)
From Meter Require Export BDown.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque f Nat.iter big evalR omega.

Lemma limit_step : forall i, capsize i=Nat.iter i omega (8*650).
Proof.
  induction i;[rewrite it0;reflexivity|]. rewrite its,<-IHi. reflexivity.
Qed.
Lemma enough : omega (capsize 6) <= diagonal 36.
Proof.
  assert (H:8*650<=omega 36).
  { change (omega 36) with (fin_fgh 36 36).
    eapply Nat.le_trans;[|apply (f_index 2);lia]. rewrite f2_pow.
    pose proof (Nat.pow_le_mono_r 2 8 36 ltac:(lia) ltac:(lia)).
    change (2^8) with 256 in *. lia. }
  change (omega (capsize 6)) with (capsize 7). rewrite limit_step.
  unfold diagonal.
  eapply (Nat.le_trans _ (Nat.iter 7 omega (omega 36)) _).
  - apply it_base;[exact omega_steep|exact omega_mono|lia|exact H].
  - rewrite <-itr. pose proof (it_mono _ omega_steep 8 36 36 ltac:(lia) ltac:(lia)). lia.
Qed.
Lemma upper : forall k, 800<=capsize 6 -> 2*k+1<=capsize 6 ->
    Nat.iter (2*k+1) omega (omega (capsize 6)) < diagonal (diagonal 36).
Proof.
  intros k S0 K. pose proof enough as A.
  pose proof (omega_steep (capsize 6) ltac:(lia)).
  pose proof (it_base _ omega_steep omega_mono (2*k+1)
               (omega (capsize 6)) (diagonal 36) ltac:(lia) A) as X.
  pose proof (it_mono _ omega_steep (2*k+1) (diagonal 36) (diagonal 36)
               ltac:(lia) ltac:(lia)) as T.
  change (Nat.iter (2*k+1) omega (omega (capsize 6)) <
          Nat.iter (diagonal 36) omega (diagonal 36)). lia.
Qed.

Theorem bank_time : exists time score,
    G12.GEndpoint.run_Z Bank.GNorm.champion time score /\
    time < diagonal (diagonal 36).
Proof.
  destruct phase6 as (a & b & j & R & J & K & A).
  pose proof ladder as L.
  destruct (down _ _ (load _ _ _ _ R ltac:(lia) A)) as [t [s [T H]]].
  exists t,s. split;[exact T|].
  destruct R as [v [V [_ U]]]. pose proof (small_head _ _ _ _ U).
  pose proof (quarters a). pose proof (proj1 U).
  eapply Nat.le_lt_trans;[exact H|apply upper;lia].
Qed.
Print Assumptions bank_time.
