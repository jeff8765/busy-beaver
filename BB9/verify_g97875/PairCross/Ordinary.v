(** Two recurring programs. The larger input precisions are special cases. *)
From PairRound Require Import Validate Data.
From PairTape Require Base1 Base2.
Set Default Goal Selector "!".
Open Scope nat_scope.

Theorem ordinary1 : regular_contract m1 Base1.all_plans.
Proof.
  apply (regular_sound m1 Base1.all_plans 229). vm_compute. reflexivity.
Qed.
Print Assumptions ordinary1.

Theorem ordinary2 : regular_contract m2 Base2.all_plans.
Proof.
  apply (regular_sound m2 Base2.all_plans 318). vm_compute. reflexivity.
Qed.
Print Assumptions ordinary2.

Theorem ordinary3 : regular_contract m3 Base1.all_plans.
Proof.
  apply (same_regular m1 m3);[reflexivity|intro i;reflexivity|reflexivity|exact ordinary1].
Qed.
Print Assumptions ordinary3.

Theorem ordinary4 : regular_contract m4 Base1.all_plans.
Proof.
  apply (same_regular m1 m4);[reflexivity|intro i;reflexivity|reflexivity|exact ordinary1].
Qed.
Print Assumptions ordinary4.

Theorem ordinary5 : regular_contract m5 Base2.all_plans.
Proof.
  apply (same_regular m2 m5);[reflexivity|intro i;reflexivity|reflexivity|exact ordinary2].
Qed.
Print Assumptions ordinary5.
