(** A cancellation requires a separate interval for the fifth marker at plan 5591. *)
From Repair Require Cancellation.
From Cross Require Import Patched.
From Round Require Import Data.
From Tape Require Bridge1.
Set Default Goal Selector "!".
Open Scope nat_scope.

Theorem bridge_one : bridge_contract m1 m2 2131 Bridge1.all_plans.
Proof.
  apply (patched_bridge_ok Cancellation.repair m1 m2 2131 Bridge1.all_plans 5592 5736);
    [exact repaired_segment|lia|].
  vm_compute. reflexivity.
Qed.
Print Assumptions bridge_one.
