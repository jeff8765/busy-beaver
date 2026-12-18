(** Assemble the eight checked programs. The two middle rounds
    use the same ordinary program. *)
From FourExtra Require Export Endpoints.
From Tape Require Prefix Base1 Bridge1 Base2 Bridge2 Bridge3 Base4 Exit.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition u166_programs := Programs
  Prefix.all_plans Base1.all_plans Base2.all_plans Base4.all_plans
  Bridge1.all_plans Bridge2.all_plans Bridge3.all_plans Exit.all_plans.

Theorem four_programs : tape_checks u166_programs.
Proof.
  exists word_entry,word_three,word_two,word_three,word_end.
  split; [exact start_word|]. split; [exact end_word|].
  split; [exact Prefix.all_checked|]. split; [exact Base1.all_checked|].
  split; [exact Bridge1.all_checked|]. split; [exact Base2.all_checked|].
  split; [exact Bridge2.all_checked|]. split; [exact Bridge3.all_checked|].
  split; [exact Base4.all_checked|]. exact Exit.all_checked.
Qed.

Theorem run_middle : arithmetic u166_programs -> Four.Finish.middle.
Proof. apply arithmetic_middle,four_programs. Qed.
Print Assumptions four_programs.
Print Assumptions run_middle.
