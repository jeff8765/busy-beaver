(** Two more normalized tables sharing the complete suffix of the
    champion's run. The merge happens after just six or five steps. *)
From G12 Require Export GEndpoint.
From Coq Require Import String.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition tied :=
  "0RB1RC_1RD1RA_1RE0LF_1RG1RB_1RZ0RA_1LC1LG_1RF0LG"%string.
Definition earlier :=
  "1RB1RG_1RC1RA_1RD0LC_1LE1LC_1RF0LD_1RZ0RG_0RA1RE"%string.
Definition to_tied (q:Q) :=
  match q with A=>D | B=>G | C=>F | D=>C | E=>E | F=>A | G=>B end.
Definition to_earlier (q:Q) :=
  match q with A=>B | B=>C | C=>D | D=>E | E=>F | F=>G | G=>A end.
Definition join_tape : tape := (S1 >> blank,S1,S0 >> S1 >> blank).
Definition branch s f k :=
  Perm championTM (parse s) f /\
  slot s (f E) S0=Some (S1,R,None) /\
  c0 -[parse s]->> k / (f C,join_tape).

Lemma join_champion : c0 -[championTM]->> 6 / (C,join_tape).
Proof.
  do 2 (eapply multistep_S; [apply @step_right;reflexivity|]).
  do 3 (eapply multistep_S; [apply @step_left;reflexivity|]).
  eapply multistep_S; [apply @step_right;reflexivity|]. constructor.
Qed.
Lemma join_tied : branch tied to_tied 6.
Proof.
  split.
  - split.
    + intros [] [] H; try discriminate; reflexivity.
    + intros [] [] w d p H; try discriminate; injection H as <- <- <-; reflexivity.
  - split; [reflexivity|].
    do 4 (eapply multistep_S; [apply @step_right;reflexivity|]).
    do 2 (eapply multistep_S; [apply @step_left;reflexivity|]).
    change ((F,(S1 >> S0 >> blank,S1,S0 >> S1 >> blank))
      -[parse tied]->> 0 / (F,join_tape)).
    rewrite blank0. constructor.
Qed.
Lemma join_earlier : branch earlier to_earlier 5.
Proof.
  split.
  - split.
    + intros [] [] H; try discriminate; reflexivity.
    + intros [] [] w d p H; try discriminate; injection H as <- <- <-; reflexivity.
  - split; [reflexivity|].
    do 3 (eapply multistep_S; [apply @step_right;reflexivity|]).
    do 2 (eapply multistep_S; [apply @step_left;reflexivity|]). constructor.
Qed.

Definition counted_pair s n count :=
  (exists c, c0 -[parse s]->> n / c /\ halted (parse s) c /\ ones c count) /\
  run_Z s (S n) (S count).
Lemma count_both : forall s q n l r count,
    c0 -[parse s]->> n / (q,(l,S0,r)) ->
    slot s q S0=Some (S1,R,None) ->
    ones (q,(l,S0,r)) count ->
    counted_pair s n count.
Proof.
  intros s q n l r count H J W. split.
  - exists (q,(l,S0,r)). split; [exact H|]. split; [|exact W].
    unfold halted,parse. rewrite J. reflexivity.
  - exists (move_right (l,S1,r)). split.
    + rewrite Nat.iter_succ,(steps_tick _ _ _ _ H). cbn [active tick fst snd].
      rewrite J. reflexivity.
    + exact (ones_state _ _ _ _ (write_right_ones _ _ _ _ W)).
Qed.
Lemma branch_count : forall s f k m l r count,
    branch s f k ->
    (C,join_tape) -[championTM]->> m / (E,(l,S0,r)) ->
    ones (E,(l,S0,r)) count ->
    counted_pair s (k+m) count.
Proof.
  intros s f k m l r count [P0 [J R0]] R1 W.
  eapply count_both; [|exact J|exact (ones_state _ _ _ _ W)].
  eapply multistep_trans; [exact R0|].
  exact (perm_multistep _ _ _ P0 _ _ _ _ _ R1).
Qed.

Theorem tied_times : forall b, champion_above b ->
    exists n count, b<count /\ count+2<=S n /\
      counted_pair champion (S n) count /\
      counted_pair tied (S n) count /\
      counted_pair earlier n count.
Proof.
  intros b [n [c [N [R0 [T [W [K _]]]]]]].
  destruct (preceeds_halt (tm:=championTM) (k:=n)
    (ex_intro _ c (conj R0 T)) join_champion) as [[d [R1 U]] L0].
  pose proof (multistep_trans _ _ _ _ _ _ join_champion R1) as R2.
  pose proof (halted_unique _ _ _ _ (without_counter _ _ _ _ R0)
                (without_counter _ _ _ _ R2) T U) as D0. subst c.
  destruct d as [q [[l x] r]].
  destruct (proj1 (proj2 (proj2 champion_table)) q x U) as [-> ->].
  exists (5+(n-6)),N. split; [exact K|]. split; [exact (time_gap _ _ _ R2 U W)|].
  split; [exact (count_both _ _ _ _ _ _ R2 (proj2 (proj2 (proj2 champion_table))) W)|].
  split; [exact (branch_count _ _ _ _ _ _ _ join_tied R1 W)|
          exact (branch_count _ _ _ _ _ _ _ join_earlier R1 W)].
Qed.
Print Assumptions tied_times.
