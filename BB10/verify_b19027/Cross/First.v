(** The counter certificate of Bridge1. The replay also checks the
    selected rank at which the leading coefficient is read. *)
From Round Require Import Validate Data.
From Tape Require Bridge1.
Set Default Goal Selector "!".
Open Scope nat_scope.

Theorem bridge_one : bridge_contract m1 m2 2364 Bridge1.all_plans.
Proof.
  apply (bridge_sound m1 m2 2364 Bridge1.all_plans 10188).
  vm_compute. reflexivity.
Qed.
Print Assumptions bridge_one.
