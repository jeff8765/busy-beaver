(** Arithmetic certificate for Base4. *)
From Round Require Import Validate Data.
From Tape Require Base4.
Set Default Goal Selector "!".
Open Scope nat_scope.
Theorem ordinary5 : regular_contract m5 Base4.all_plans.
Proof.
  apply (regular_sound m5 Base4.all_plans 356). vm_compute. reflexivity.
Qed.
Print Assumptions ordinary5.
