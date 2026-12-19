(** The counter certificate of Bridge3. The replay also checks the
    selected rank at which the leading coefficient is read. *)
From URound Require Import Validate Data.
From UTape Require Bridge3.
Set Default Goal Selector "!".
Open Scope nat_scope.

Theorem bridge_three : bridge_contract m3 m4 2213 Bridge3.all_plans.
Proof.
  apply (bridge_sound m3 m4 2213 Bridge3.all_plans 9659).
  vm_compute. reflexivity.
Qed.
Print Assumptions bridge_three.
