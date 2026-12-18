(** The middle word changes back to the three-coordinate word. *)
From Round Require Import Validate Data.
From Tape Require Bridge4.
Set Default Goal Selector "!".
Open Scope nat_scope.

Theorem bridge_four : bridge_contract m4 m5 480 Bridge4.all_plans.
Proof.
  apply (bridge_sound m4 m5 480 Bridge4.all_plans 3023).
  vm_compute. reflexivity.
Qed.
Print Assumptions bridge_four.
