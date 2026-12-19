(** Each of the six bridges carries the computation to a new
    sequence of returns. The final passage ends with a height bound. *)
From Round Require Import Profiles RoundTrip.
From Cross Require Import Assembly Opening OpenRoot Ordinary First Second Third Fourth Fifth Sixth Last.
From Cross Require Export Bound.
From Five Require Export Verified.
Set Default Goal Selector "!".
Open Scope nat_scope.

Theorem checks140 : arithmetic programs140.
Proof.
 apply arithmetic_from_rounds.
 - exact (first_round m1 _ _ correct1 eq_refl (opening_pass exact_root) ordinary1).
 - exact (next_round m1 m2 2364 109 311 _ _ correct2 bridge_one ordinary2).
 - exact (next_round m2 m3 3352 109 202 _ _ correct3 bridge_two ordinary3).
 - exact (next_round m3 m4 1700 109 311 _ _ correct4 bridge_three ordinary4).
 - exact (next_round m4 m5 2213 109 202 _ _ correct5 bridge_four ordinary5).
 - exact (next_round m5 m6 1495 109 311 _ _ correct6 bridge_five ordinary6).
 - exact (next_round m6 m7 2449 109 202 _ _ correct7 bridge_six ordinary7).
 - exact (exit_round m7 _ bridge_seven).
Qed.
Print Assumptions checks140.
