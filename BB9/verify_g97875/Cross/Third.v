(** Retain the full derivatives through plan 9999 to recover the joint residue. *)
From Round Require Import Staged Data.
From Tape Require Bridge3.
Set Default Goal Selector "!".
Open Scope nat_scope.

Theorem bridge_three : bridge_contract m3 m4 2723 Bridge3.all_plans.
Proof.
  apply (recovered_sound m3 m4 2723 Bridge3.all_plans
    (Prec 1100 280 550) (Prec 1101 280 589) 10000 4867).
  vm_compute. reflexivity.
Qed.
Print Assumptions bridge_three.
