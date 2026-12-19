(** The fifth passage uses two recoveries, followed by a
    backward check of a marker interval before the last turn. *)
From PairCross Require Import Marker.
From PairRound Require Import Data.
From PairTape Require Bridge5.
Set Default Goal Selector "!".
Open Scope nat_scope.

Theorem bridge_five : exit_contract m5 Bridge5.all_plans.
Proof.
  apply (fifth_sound m5 Bridge5.all_plans
    (Prec 715 189 471) (Prec 716 189 471)
    (Prec 427 166 265) (Prec 428 166 265)
    9200 3900 1367 157).
  vm_compute. reflexivity.
Qed.
Print Assumptions bridge_five.
