(** The opening contains the 273 links and the first pivot. *)
From Round Require Import Validate Data.
From Tape Require Prefix.
Set Default Goal Selector "!".
Open Scope nat_scope.

Theorem opening_pass : first_contract m1 Prefix.all_plans.
Proof.
  apply (first_sound m1 Prefix.all_plans 9667).
  vm_compute. reflexivity.
Qed.
Print Assumptions opening_pass.
