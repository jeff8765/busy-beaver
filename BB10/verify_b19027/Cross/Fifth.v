(** The counter certificate of Bridge5. The replay also checks the
    selected rank at which the leading coefficient is read. *)
From Round Require Import Validate Data.
From Tape Require Bridge5.
Set Default Goal Selector "!".
Open Scope nat_scope.

Theorem bridge_five : bridge_contract m5 m6 1495 Bridge5.all_plans.
Proof.
  apply (bridge_sound m5 m6 1495 Bridge5.all_plans 6266).
  vm_compute. reflexivity.
Qed.
Print Assumptions bridge_five.
