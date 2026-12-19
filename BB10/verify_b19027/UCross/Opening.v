(** The counter certificate of Prefix. The replay also checks the
    selected rank at which the leading coefficient is read. *)
From URound Require Import Validate Data Wide.
From UCross Require Import Joint.
From UTape Require Prefix.
Set Default Goal Selector "!".
Open Scope nat_scope.

Theorem opening_pass : long_root -> first_contract m1 Prefix.all_plans.
Proof.
  intro G. apply (full_open_ok G m1 Prefix.all_plans 11627 1799).
  vm_compute. reflexivity.
Qed.
Print Assumptions opening_pass.
