(** Complete counter check for Bridge2. *)
From PairRound Require Import Validate.
From PairRound Require Import Data.
From PairTape Require Bridge2.
Set Default Goal Selector "!".
Open Scope nat_scope.

Theorem bridge_two : bridge_contract m2 m3 1443 Bridge2.all_plans.
Proof.
  apply (bridge_sound m2 m3 1443 Bridge2.all_plans 7816).
  vm_compute. reflexivity.
Qed.
Print Assumptions bridge_two.
