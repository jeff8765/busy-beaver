(** A verified terminal word supplies bounds for both counting
    conventions, with a positive gap between time and ones. *)
From G12 Require GTimes GEndpoint.
From Relay Require Export GNorm.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition third : config := (D,(blank,S0,S0 >> S1 >> blank)).
Lemma first_three : c0 -[championTM]->> 3 / third.
Proof.
  eapply multistep_S; [apply @step_right;reflexivity|].
  eapply multistep_S; [apply @step_left;reflexivity|].
  eapply multistep_S; [apply @step_left;reflexivity|].
  constructor.
Qed.
Lemma third_ones : ones third 1.
Proof.
  exists D,([]:list Sym),[S0;S1],S0. split; reflexivity.
Qed.
Theorem time_gap : forall n c N,
    c0 -[championTM]->> n / c -> halted championTM c ->
    ones c N -> N+2<=n.
Proof.
  intros n c N R0 H W0.
  pose proof (preceeds_halt (tm:=championTM) (k:=n)
                (ex_intro _ c (conj R0 H)) first_three) as T.
  destruct T as [[d [R1 D0]] L].
  destruct (G12.GTimes.steps_ones _ _ _ _ _ R1 third_ones) as [M [WM K]].
  pose proof (score_of _ _ _ (without_counter _ _ _ _ R0) H W0
                _ _ (evstep_trans _ _ _ _ (without_counter _ _ _ _ first_three)
                       (without_counter _ _ _ _ R1)) D0 WM) as J.
  lia.
Qed.

Definition champion_above b :=
  exists n c N, c0 -[G12.GNorm.parse champion]->> n / c /\ halted (G12.GNorm.parse champion) c /\
                ones c N /\ b<N /\ N<n.
(** A run with the 1RZ transition included: time becomes n+1 and a 1
    is written at the scanned zero before the final move to the right.
    The dummy state in [ones] does not enter its definition of the score. *)
Definition with_final_write (time score:nat) :=
  exists n q l r,
    c0 -[G12.GNorm.parse champion]->> n / (q,(l,S0,r)) /\
    G12.GNorm.slot champion q S0 = Some (S1,R,None) /\
    time = S n /\
    ones (q,move_right (l,S1,r)) score.

Lemma append_halt : forall n c N,
    c0 -[championTM]->> n / c -> halted championTM c -> ones c N ->
    with_final_write (S n) (S N).
Proof.
  intros n [q [[l x] r]] N R0 H W0.
  destruct (proj1 (proj2 (proj2 champion_table)) q x H) as [-> ->].
  exists n,stI,l,r. split; [exact R0|]. split; [reflexivity|].
  split; [reflexivity|]. apply G12.GTimes.write_right_ones,W0.
Qed.
Lemma halt_unique_time : forall n m,
    halts_in championTM c0 n -> halts_in championTM c0 m -> n=m.
Proof.
  intros n m N M. destruct N as [c [R0 T]], M as [d [R1 U]].
  apply Nat.le_antisymm.
  - eapply within_halt; [exists d;split; eassumption|exact R0].
  - eapply within_halt; [exists c;split; eassumption|exact R1].
Qed.
Theorem champion_conclusions : forall b, champion_above b ->
  halts (G12.GNorm.parse champion) c0 /\
  (forall n, halts_in (G12.GNorm.parse champion) c0 n -> b<n) /\
  (forall c N, c0 -[G12.GNorm.parse champion]->* c -> halted (G12.GNorm.parse champion) c ->
               ones c N -> b<N) /\
  (exists time score, with_final_write time score /\ b<score /\ score<time).
Proof.
  intros b [n [c [N [R0 [T [W0 [H I]]]]]]].
  assert (J : halts_in championTM c0 n) by (exists c;split;assumption).
  split; [exists n;exact J|]. split.
  - intros m M. pose proof (halt_unique_time _ _ J M). lia.
  - split.
    + intros d K R1 U W1.
      rewrite (score_of _ _ _ (without_counter _ _ _ _ R0) T W0 d K R1 U W1).
      exact H.
    + exists (S n),(S N). split; [eapply append_halt; eassumption|lia].
Qed.
Print Assumptions champion_conclusions.

Lemma count_last : forall n count, with_final_write n count -> G12.GEndpoint.run_Z champion n count.
Proof.
  intros n count [m [q [l [r [H [J [-> V]]]]]]].
  exists (move_right (l,S1,r)). split.
  - rewrite Nat.iter_succ,(G12.GEndpoint.steps_tick _ _ _ _ H).
    cbn [G12.GEndpoint.active G12.GEndpoint.tick fst snd]. rewrite J. reflexivity.
  - exact (G12.GEndpoint.ones_state _ _ _ _ V).
Qed.

(** Both counting conventions refer to the very same computation. *)
Theorem counted_endpoint : forall b, champion_above b ->
    exists n c N, c0 -[G12.GNorm.parse champion]->> n / c /\ halted (G12.GNorm.parse champion) c /\
                  ones c N /\ b<N /\ N+2<=n /\ G12.GEndpoint.run_Z champion (S n) (S N).
Proof.
  intros b [n [c [N [H [J [W [K _]]]]]]].
  exists n,c,N. split; [exact H|]. split; [exact J|]. split; [exact W|].
  split; [exact K|]. split; [exact (time_gap _ _ _ H J W)|].
  apply count_last. exact (append_halt _ _ _ H J W).
Qed.
Theorem counted_conclusions : forall b, champion_above b ->
    exists n score, G12.GEndpoint.run_Z champion n score /\ b<score /\ score+2<=n /\
      (forall m count, G12.GEndpoint.run_Z champion m count -> m=n /\ count=score).
Proof.
  intros b H. destruct (counted_endpoint _ H) as [n [c [N [_ [_ [_ [K [U R0]]]]]]]].
  exists (S n),(S N). split; [exact R0|]. split; [lia|]. split; [lia|].
  intros m count M. exact (G12.GEndpoint.run_Z_unique _ _ _ _ _ M R0).
Qed.
Print Assumptions counted_conclusions.
