(** Exact time and score comparison and a bound from the blank tape. *)
From PairRound Require Import Profiles RoundTrip.
From PairCross Require Import Conventions Assembly Opening Ordinary First Second Third Fourth Last.
From PairFive Require Export Verified.
From PairReturn Require Import Growth.
From PairFour Require Import Growth4.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque Nat.iter diagonal.

Theorem pair_arithmetic : arithmetic pair_programs.
Proof.
  apply arithmetic_from_rounds.
  - exact (first_round m1 _ _ correct1 eq_refl opening_pass ordinary1).
  - exact (next_round m1 m2 430 67 159 _ _ correct2 bridge_one ordinary2).
  - exact (next_round m2 m3 1443 44 238 _ _ correct3 bridge_two ordinary3).
  - exact (next_round m3 m4 501 44 106 _ _ correct4 bridge_three ordinary4).
  - exact (next_round m4 m5 4373 67 159 _ _ correct5 bridge_four ordinary5).
  - exact (exit_round m5 _ bridge_five).
Qed.

Theorem pair_runs : exists t s k,
  run_Z g97875 (t+2*k) s /\
  run_Z g101474 t (s+1) /\
  diagonal (diagonal (diagonal (diagonal (diagonal 538)))) <= k /\
  diagonal (diagonal (diagonal (diagonal (diagonal (diagonal 538))))) < s /\
  s+1<t.
Proof. exact (six_iterates pair_arithmetic). Qed.

Theorem nine_state_bound : forall v, exists t s,
  run_Z (program v) t s /\
  diagonal (diagonal (diagonal (diagonal (diagonal (diagonal 538))))) < s < t.
Proof.
  intros v. destruct pair_runs as (t & s & k & A & B & _ & L & T).
  destruct v.
  - exists (t+2*k),s. split;[exact A|lia].
  - exists t,(s+1). split;[exact B|lia].
Qed.

Theorem BB9_lower : forall B,
  (forall tm n, halts_in tm c0 n -> n<=B) ->
  diagonal (diagonal (diagonal (diagonal (diagonal (diagonal 538))))) < B.
Proof.
  intros B H. destruct (nine_state_bound Ref) as (t & s & T & K & S).
  destruct (preceding_halt _ _ _ T) as (n & J & R).
  pose proof (H _ _ R). lia.
Qed.

Theorem order_of_runs t s u r :
  run_Z g97875 t s -> run_Z g101474 u r ->
  exists k, D5<=k /\ t=u+2*k /\ r=s+1 /\ u<t /\ s<r.
Proof.
  intros A B. destruct pair_runs as (a & b & k & X & Y & L & _).
  destruct (unique_counts _ _ _ _ _ A X).
  destruct (unique_counts _ _ _ _ _ B Y).
  change (D5<=k) in L.
  assert (M:2<=D2) by (unfold D2;apply diag_min,diag_min;lia).
  pose proof (diag_min D4 (diag_min D3 (diag_min D2 M))) as N.
  change (2<=D5) in N. exists k. lia.
Qed.
Print Assumptions pair_arithmetic.
Print Assumptions pair_runs.
Print Assumptions nine_state_bound.
Print Assumptions BB9_lower.
Print Assumptions order_of_runs.
