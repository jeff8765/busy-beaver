(** This short switch inserts the additional round with the 46-fold program. *)
From Repair Require Cancellation.
From Cross Require Import Patched.
From Round Require Import Data.
From Tape Require Bridge2.
Set Default Goal Selector "!".
Open Scope nat_scope.

Theorem bridge_two : bridge_contract m2 m3 210 Bridge2.all_plans.
Proof.
  apply (patched_bridge_ok (replay dormant) m2 m3 210 Bridge2.all_plans 0 1387);
    [exact ordinary_segment|lia|].
  vm_compute. reflexivity.
Qed.
Print Assumptions bridge_two.
