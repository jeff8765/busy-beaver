(** Complete counter check for Bridge1. *)
From PairRound Require Import Validate.
From PairRound Require Import Data.
From PairTape Require Bridge1.
Set Default Goal Selector "!".
Open Scope nat_scope.

Theorem bridge_one : bridge_contract m1 m2 430 Bridge1.all_plans.
Proof.
  apply (bridge_sound m1 m2 430 Bridge1.all_plans 2259).
  vm_compute. reflexivity.
Qed.
Print Assumptions bridge_one.
