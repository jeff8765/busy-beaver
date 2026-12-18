(** Arithmetic certificate for Bridge1. *)
From Round Require Import Validate Data.
From Tape Require Bridge1.
Set Default Goal Selector "!".
Open Scope nat_scope.
Theorem switch1 : bridge_contract m1 m3 2030 Bridge1.all_plans.
Proof.
  apply (bridge_sound m1 m3 2030 Bridge1.all_plans 10792). vm_compute. reflexivity.
Qed.
Print Assumptions switch1.
