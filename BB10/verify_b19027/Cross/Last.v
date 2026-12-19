(** The seventh switch reaches the final gate. *)
From Cross Require Import Exit.
From Round Require Import Data.
From Tape Require Bridge7.
Set Default Goal Selector "!".
Open Scope nat_scope.

Theorem bridge_seven : exit_contract m7 Bridge7.all_plans.
Proof.
 apply replay_exit_ok. vm_compute. reflexivity.
Qed.
Print Assumptions bridge_seven.
