(** The sixth switch reaches the final gate. *)
From UCross Require Import Exit.
From URound Require Import Data.
From UTape Require Bridge6.
Set Default Goal Selector "!".
Open Scope nat_scope.

Theorem bridge_six : exit_contract m6 Bridge6.all_plans.
Proof.
 apply replay_exit_ok. vm_compute. reflexivity.
Qed.
Print Assumptions bridge_six.
