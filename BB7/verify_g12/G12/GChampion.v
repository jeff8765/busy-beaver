(** A verified terminal word supplies bounds for both counting
    conventions, with a positive gap between time and ones. *)
From G12 Require Export GNorm GTimes.
Set Default Goal Selector "!".
Open Scope nat_scope.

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
  destruct (steps_ones _ _ _ _ _ R1 two_ones) as [M [WM K]].
  pose proof (score_of _ _ _ (without_counter _ _ _ _ R0) H W0
                _ _ (evstep_trans _ _ _ _ (without_counter _ _ _ _ first_four)
                       (without_counter _ _ _ _ R1)) D0 WM) as J.
  lia.
Qed.

Definition champion_above b :=
  exists n c N, c0 -[parse champion]->> n / c /\ halted (parse champion) c /\
                ones c N /\ b<N /\ N<n.
Lemma champion_weaken : forall a b, a<=b -> champion_above b -> champion_above a.
Proof.
  intros a b H [n [c [N [R0 [T [W0 [K J]]]]]]].
  exists n,c,N. repeat split; try assumption; lia.
Qed.
Theorem live_terminal : forall p u v k h t,
    live (terminal p u v k) h false t -> 0<u -> 0<v -> 0<h ->
    champion_above (vlevel false t).
Proof.
  intros p u v k h t L0 U V H.
  destruct (normalized_terminal _ _ _ _ _ _ L0 U V H) as [n [c [R0 [T W0]]]].
  exists n,c,(preScore p u v k h t).
  split; [exact R0|]. split; [exact T|]. split; [exact W0|].
  split; [apply score_large|]. pose proof (time_gap _ _ _ R0 T W0). lia.
Qed.

(** A run with the 1RZ transition included: time becomes n+1 and a 1
    is written at the scanned zero before the final move to the right.
    The dummy state in [ones] does not enter its definition of the score. *)
Definition with_final_write (time score:nat) :=
  exists n q l r,
    c0 -[parse champion]->> n / (q,(l,S0,r)) /\
    slot champion q S0 = Some (S1,R,None) /\
    time = S n /\
    ones (q,move_right (l,S1,r)) score.

Lemma append_halt : forall n c N,
    c0 -[championTM]->> n / c -> halted championTM c -> ones c N ->
    with_final_write (S n) (S N).
Proof.
  intros n [q [[l x] r]] N R0 H W0.
  destruct (proj1 (proj2 (proj2 champion_table)) q x H) as [-> ->].
  exists n,E,l,r. split; [exact R0|]. split; [reflexivity|].
  split; [reflexivity|]. apply write_right_ones,W0.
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
  halts (parse champion) c0 /\
  (forall n, halts_in (parse champion) c0 n -> b<n) /\
  (forall c N, c0 -[parse champion]->* c -> halted (parse champion) c ->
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
Print Assumptions live_terminal.
Print Assumptions champion_conclusions.
