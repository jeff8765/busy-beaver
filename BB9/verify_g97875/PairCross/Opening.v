(** The opening contains 538 links to the first pivot. *)
From PairCross Require Import SeedTwice.
From PairRound Require Import Data.
From PairTape Require Prefix.
Set Default Goal Selector "!".
Open Scope nat_scope.
Theorem opening_pass : first_contract m1 Prefix.all_plans.
Proof.
  apply (two_sound m1 Prefix.all_plans 13500 (Prec 725 175 420)
                               4300 (Prec 490 155 290) 1400).
  vm_compute. reflexivity.
Qed.
Print Assumptions opening_pass.
