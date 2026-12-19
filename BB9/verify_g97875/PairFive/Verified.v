(** One entry, two reusable ordinary maps and five exceptional paths.
    None of the tape equalities, including those at the joins, are
    premises of the bound theorem. *)
From PairFive Require Export Endpoints.
From PairReturn Require Import Growth.
From PairTape Require Prefix Base1 Bridge1 Base2 Bridge2 Bridge3 Bridge4 Bridge5.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque Nat.iter diagonal.

Definition pair_programs := Programs
  Prefix.all_plans Base1.all_plans Base2.all_plans
  Bridge1.all_plans Bridge2.all_plans Bridge3.all_plans Bridge4.all_plans
  Bridge5.all_plans.

Theorem five_programs : tape_checks pair_programs.
Proof.
  exists word_entry,word64,word75,word_end.
  split; [exact start_word|]. split; [exact end_word|].
  split; [exact Prefix.all_checked|]. split; [exact Base1.all_checked|].
  split; [exact Bridge1.all_checked|]. split; [exact Base2.all_checked|].
  split; [exact Bridge2.all_checked|]. split; [exact Bridge3.all_checked|].
  split; [exact Bridge4.all_checked|].
  exact Bridge5.all_checked.
Qed.

Theorem six_iterates : arithmetic pair_programs -> exists t s k,
  run_Z g97875 (t+2*k) s /\
  run_Z g101474 t (s+1) /\
  diagonal (diagonal (diagonal (diagonal (diagonal 538)))) <= k /\
  diagonal (diagonal (diagonal (diagonal (diagonal (diagonal 538))))) < s /\
  s+1<t.
Proof.
  intro H. apply five_rounds. exact (arithmetic_middle _ five_programs H).
Qed.
