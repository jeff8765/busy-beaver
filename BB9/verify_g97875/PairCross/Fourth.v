(** After four precision recoveries the critical exposure is
    1250 plans away. All lengths are relative. *)
From PairRound Require Import Data.
From PairCross Require Import Repeat.
From PairTape Require Bridge4.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition stops4 : stops :=
 [(13200,Prec 615 205 402,Prec 616 205 430);
  (4900,Prec 368 153 251,Prec 369 153 279);
  (2450,Prec 310 135 225,Prec 311 135 253);
  (1300,Prec 310 135 175,Prec 311 135 203)].

Theorem bridge_four : bridge_contract m4 m5 4373 Bridge4.all_plans.
Proof.
  apply (many_bridge_ok m4 m5 4373 Bridge4.all_plans stops4 1250).
  vm_compute. reflexivity.
Qed.
Print Assumptions bridge_four.
