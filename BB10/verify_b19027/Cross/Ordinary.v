(** The seventh input has the weakest 5-adic precision requirement.
    Check that program once and strengthen the other six hypotheses. *)
From Round Require Import Validate Data.
From Tape Require Base1.
Set Default Goal Selector "!".
Open Scope nat_scope.

Theorem ordinary7 : regular_contract m7 Base1.all_plans.
Proof.
  apply (regular_sound m7 Base1.all_plans 705). vm_compute. reflexivity.
Qed.
Print Assumptions ordinary7.

Theorem ordinary1 : regular_contract m1 Base1.all_plans.
Proof.
  apply (same_regular m7 m1); [reflexivity|intro i;reflexivity|reflexivity|exact ordinary7].
Qed.
Print Assumptions ordinary1.

Theorem ordinary2 : regular_contract m2 Base1.all_plans.
Proof.
  apply (same_regular m7 m2); [reflexivity|intro i;reflexivity|reflexivity|exact ordinary7].
Qed.
Print Assumptions ordinary2.

Theorem ordinary3 : regular_contract m3 Base1.all_plans.
Proof.
  apply (same_regular m7 m3); [reflexivity|intro i;reflexivity|reflexivity|exact ordinary7].
Qed.
Print Assumptions ordinary3.

Theorem ordinary4 : regular_contract m4 Base1.all_plans.
Proof.
  apply (same_regular m7 m4); [reflexivity|intro i;reflexivity|reflexivity|exact ordinary7].
Qed.
Print Assumptions ordinary4.

Theorem ordinary5 : regular_contract m5 Base1.all_plans.
Proof.
  apply (same_regular m7 m5); [reflexivity|intro i;reflexivity|reflexivity|exact ordinary7].
Qed.
Print Assumptions ordinary5.

Theorem ordinary6 : regular_contract m6 Base1.all_plans.
Proof.
  apply (same_regular m7 m6); [reflexivity|intro i;reflexivity|reflexivity|exact ordinary7].
Qed.
Print Assumptions ordinary6.
