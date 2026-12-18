(** One entry, three reusable ordinary maps and five exceptional paths.
    None of the tape equalities, including those at the joins, are
    premises of the bound theorem. *)
From Five Require Export Endpoints.
From Return Require Import Growth.
From Tape Require Prefix Base1 Bridge1 Base2 Bridge2 Bridge3 Bridge4 Base5 Bridge5.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque Nat.iter diagonal.

Definition w208_programs := Programs
  Prefix.all_plans Base1.all_plans Base2.all_plans Base5.all_plans
  Bridge1.all_plans Bridge2.all_plans Bridge3.all_plans Bridge4.all_plans
  Bridge5.all_plans.

Theorem five_programs : tape_checks w208_programs.
Proof.
  exists word_entry,word_three,word_two,word_three,word_end.
  split; [exact start_word|]. split; [exact end_word|].
  split; [exact Prefix.all_checked|]. split; [exact Base1.all_checked|].
  split; [exact Bridge1.all_checked|]. split; [exact Base2.all_checked|].
  split; [exact Bridge2.all_checked|]. split; [exact Bridge3.all_checked|].
  split; [exact Bridge4.all_checked|]. split; [exact Base5.all_checked|].
  exact Bridge5.all_checked.
Qed.

Theorem six_iterates : arithmetic w208_programs -> exists t s k,
  run_Z w208i t s /\
  run_Z more_ones (t+4) (s+1) /\
  run_Z equal_ones (t+2*k+8) s /\
  run_Z more_time (t+4*k+10) (s-1) /\
  diagonal (diagonal (diagonal (diagonal (diagonal 273)))) <= k /\
  diagonal (diagonal (diagonal (diagonal (diagonal (diagonal 273))))) < s-1 /\
  s<t.
Proof.
  intro H. apply five_rounds. exact (arithmetic_middle _ five_programs H).
Qed.
