(** Complete counter check for Bridge3. *)
From PairRound Require Import Validate.
From PairRound Require Import Data.
From PairTape Require Bridge3.
Set Default Goal Selector "!".
Open Scope nat_scope.

Theorem bridge_three : bridge_contract m3 m4 501 Bridge3.all_plans.
Proof.
  apply (bridge_sound m3 m4 501 Bridge3.all_plans 2664).
  vm_compute. reflexivity.
Qed.
Print Assumptions bridge_three.
