(** The last pass ends with its height above the level entering from round five. *)
From Repair Require Cancellation.
From Cross Require Import Patched.
From Round Require Import Data.
From Tape Require Bridge5.
Set Default Goal Selector "!".
Open Scope nat_scope.

Theorem bridge_five : exit_contract m5 Bridge5.all_plans.
Proof.
  apply (patched_exit_ok (replay dormant) m5 Bridge5.all_plans 0 ordinary_segment).
  vm_compute. reflexivity.
Qed.
Print Assumptions bridge_five.
