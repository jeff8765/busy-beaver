(** The counter certificate of Bridge2. The replay also checks the
    selected rank at which the leading coefficient is read. *)
From URound Require Import Validate Data.
From UTape Require Bridge2.
Set Default Goal Selector "!".
Open Scope nat_scope.

Theorem bridge_two : bridge_contract m2 m3 1700 Bridge2.all_plans.
Proof.
  apply (bridge_sound m2 m3 1700 Bridge2.all_plans 8754).
  vm_compute. reflexivity.
Qed.
Print Assumptions bridge_two.
