(** Three distinct recurring programs. The middle three profiles
    differ in the required precision of their input. Checking the
    weakest input hypothesis suffices for all three. *)
From Round Require Import Validate Data.
From Tape Require Base1 Base2 Base5.
Set Default Goal Selector "!".
Open Scope nat_scope.

Theorem ordinary1 : regular_contract m1 Base1.all_plans.
Proof.
  apply (regular_sound m1 Base1.all_plans 235). vm_compute. reflexivity.
Qed.
Theorem ordinary3 : regular_contract m3 Base2.all_plans.
Proof.
  apply (regular_sound m3 Base2.all_plans 145). vm_compute. reflexivity.
Qed.
Theorem ordinary2 : regular_contract m2 Base2.all_plans.
Proof.
  apply (same_regular m3 m2);[reflexivity|intro i;reflexivity|reflexivity|exact ordinary3].
Qed.
Theorem ordinary4 : regular_contract m4 Base2.all_plans.
Proof.
  apply (same_regular m3 m4);[reflexivity|intro i;reflexivity|reflexivity|exact ordinary3].
Qed.
Theorem ordinary5 : regular_contract m5 Base5.all_plans.
Proof.
  apply (regular_sound m5 Base5.all_plans 356). vm_compute. reflexivity.
Qed.
Print Assumptions ordinary1.
Print Assumptions ordinary2.
Print Assumptions ordinary3.
Print Assumptions ordinary4.
Print Assumptions ordinary5.
