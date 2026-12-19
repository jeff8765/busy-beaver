(** The counter certificate of Bridge6. The replay also checks the
    selected rank at which the leading coefficient is read. *)
From Round Require Import Validate Data.
From Tape Require Bridge6.
Set Default Goal Selector "!".
Open Scope nat_scope.

Theorem bridge_six : bridge_contract m6 m7 2449 Bridge6.all_plans.
Proof.
  apply (bridge_sound m6 m7 2449 Bridge6.all_plans 11096).
  vm_compute. reflexivity.
Qed.
Print Assumptions bridge_six.
