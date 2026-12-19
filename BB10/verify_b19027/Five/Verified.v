(** The tape itinerary. All of the boundary equalities and all of
    the tape probes are checked by the respective transcript lemmas. *)
From Five Require Export Endpoints.
From Tape Require Prefix Base1 Bridge1 Bridge2 Bridge3 Bridge4 Bridge5 Bridge6 Bridge7.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition programs140 := Programs
  Prefix.all_plans Base1.all_plans Bridge1.all_plans Bridge2.all_plans
  Bridge3.all_plans Bridge4.all_plans Bridge5.all_plans Bridge6.all_plans Bridge7.all_plans.

Theorem seven_programs : tape_checks programs140.
Proof.
 exists word_entry,word140,word_end.
 exists 36. exists 6. exists 31. exists 52. exists 28. exists 25. exists 23. exists 27. exists 30.
 split;[exact start_word|]. split;[exact end_word|].
 split;[exact Prefix.all_checked|]. split;[exact Base1.all_checked|].
 split;[exact Bridge1.all_checked|]. split;[exact Bridge2.all_checked|].
 split;[exact Bridge3.all_checked|]. split;[exact Bridge4.all_checked|].
 split;[exact Bridge5.all_checked|]. split;[exact Bridge6.all_checked|]. exact Bridge7.all_checked.
Qed.
Print Assumptions seven_programs.
