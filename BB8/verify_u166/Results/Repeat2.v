(** Arithmetic certificate for Base2. *)
From Round Require Import Validate Data.
From Tape Require Base2.
Set Default Goal Selector "!".
Open Scope nat_scope.
Theorem ordinary3 : regular_contract m3 Base2.all_plans.
Proof.
  apply (regular_sound m3 Base2.all_plans 145). vm_compute. reflexivity.
Qed.
Print Assumptions ordinary3.
