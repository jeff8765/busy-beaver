From Split Require Export GNorm.
Set Default Goal Selector "!".
Local Open Scope nat_scope.

Definition fourth : config := (C,(blank,S1,S0 >> S1 >> blank)).
Lemma first_four : c0 -[championTM]->> 4 / fourth.
Proof.
  eapply multistep_S; [apply @step_right;reflexivity|].
  eapply multistep_S; [apply @step_right;reflexivity|].
  eapply multistep_S; [apply @step_left;reflexivity|].
  eapply multistep_S; [apply @step_left;reflexivity|].
  constructor.
Qed.
Lemma two_ones : ones fourth 2.
Proof.
  exists C,([]:list Sym),[S0;S1],S1. split; reflexivity.
Qed.
Theorem time_gap : forall n c N,
    c0 -[championTM]->> n / c -> halted championTM c ->
    ones c N -> N+2<=n.
Proof.
  intros n c N R0 H W0.
  pose proof (preceeds_halt (tm:=championTM) (k:=n)
                (ex_intro _ c (conj R0 H)) first_four) as T.
  destruct T as [[d [R1 D0]] L].
  destruct (G12.GTimes.steps_ones _ _ _ _ _ R1 two_ones) as [M [WM K]].
  pose proof (score_of _ _ _ (without_counter _ _ _ _ R0) H W0
                _ _ (evstep_trans _ _ _ _ (without_counter _ _ _ _ first_four)
                       (without_counter _ _ _ _ R1)) D0 WM) as J.
  lia.
Qed.

Lemma literal_end : forall n c N,
    c0 -[championTM]->> n / c -> halted championTM c -> ones c N ->
    run_Z champion (S n) N /\ N<S n.
Proof.
  intros n [q [[l x] r]] N R0 H W0.
  split; [|pose proof (time_gap _ _ _ R0 H W0);lia].
  destruct (proj1 (proj2 (proj2 champion_table)) q x H) as [-> ->].
  exists (move_right (l,S1,r)). split.
  - rewrite Nat.iter_succ,(G12.GEndpoint.steps_tick _ _ _ _ R0).
    reflexivity.
  - apply (G12.GEndpoint.ones_state stH),G12.GTimes.write_right_ones,W0.
Qed.
