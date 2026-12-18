(** Arithmetic certificate for Base1. *)
From Round Require Import Validate Data.
From Tape Require Base1.
Set Default Goal Selector "!".
Open Scope nat_scope.
Theorem ordinary1 : regular_contract m1 Base1.all_plans.
Proof.
  apply (regular_sound m1 Base1.all_plans 235). vm_compute. reflexivity.
Qed.
Print Assumptions ordinary1.
