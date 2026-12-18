(** Join the checked programs to the recurrence, then apply the exact
    machine comparison. All times and scores include the final step. *)
From Round Require Import Profiles RoundTrip.
From Cross Require Import Conventions Assembly Opening Ordinary First Second Third Fourth Last.
From Five Require Export Verified.
From Return Require Import Growth.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque Nat.iter diagonal.

Theorem w208_arithmetic : arithmetic w208_programs.
Proof.
  apply arithmetic_from_rounds.
  - exact (first_round m1 _ _ correct1 eq_refl opening_pass ordinary1).
  - exact (next_round m1 m2 2131 40 110 _ _ correct2 bridge_one ordinary2).
  - exact (next_round m2 m3 210 40 70 _ _ correct3 bridge_two ordinary3).
  - exact (next_round m3 m4 2723 40 110 _ _ correct4 bridge_three ordinary4).
  - exact (next_round m4 m5 480 82 322 _ _ correct5 bridge_four ordinary5).
  - exact (exit_round m5 _ bridge_five).
Qed.

Theorem w208_and_relatives : exists t s k,
  run_Z w208i t s /\
  run_Z more_ones (t+4) (s+1) /\
  run_Z equal_ones (t+2*k+8) s /\
  run_Z more_time (t+4*k+10) (s-1) /\
  diagonal (diagonal (diagonal (diagonal (diagonal 273)))) <= k /\
  diagonal (diagonal (diagonal (diagonal (diagonal (diagonal 273))))) < s-1 /\
  s<t.
Proof. exact (six_iterates w208_arithmetic). Qed.

Theorem nine_state_bound : forall v, exists t s,
  run_Z (program v) t s /\
  diagonal (diagonal (diagonal (diagonal (diagonal (diagonal 273))))) < s < t.
Proof.
  intros v.
  destruct w208_and_relatives as (t & s & k & A & B & C & D & _ & S & T).
  destruct v.
  - exists t,s. split;[exact A|lia].
  - exists (t+4),(s+1). split;[exact B|lia].
  - exists (t+2*k+8),s. split;[exact C|lia].
  - exists (t+4*k+10),(s-1). split;[exact D|lia].
Qed.
Print Assumptions w208_arithmetic.
Print Assumptions w208_and_relatives.
Print Assumptions nine_state_bound.

(** A bound in BusyCoq's convention, even without the final step. *)
Theorem BB9_lower : forall B,
  (forall tm n, halts_in tm c0 n -> n<=B) ->
  diagonal (diagonal (diagonal (diagonal (diagonal (diagonal 273))))) < B.
Proof.
  intros B H. destruct (nine_state_bound Time) as (t & s & T & K & S).
  destruct (preceding_halt _ _ _ T) as (n & J & R).
  pose proof (H _ _ R). lia.
Qed.

Theorem order_of_runs t s to' so te se tt st :
  run_Z w208i t s -> run_Z more_ones to' so ->
  run_Z equal_ones te se -> run_Z more_time tt st ->
  t<to' /\ to'<te /\ te<tt /\ st<s /\ s=se /\ se<so.
Proof.
  intros R O E M.
  destruct w208_and_relatives as (a & b & k & X & Y & Z & W & _ & B & _).
  destruct (unique_counts _ _ _ _ _ R X).
  destruct (unique_counts _ _ _ _ _ O Y).
  destruct (unique_counts _ _ _ _ _ E Z).
  destruct (unique_counts _ _ _ _ _ M W).
  lia.
Qed.
Print Assumptions BB9_lower.
Print Assumptions order_of_runs.

(** Compare the two published bounds. This says nothing about the
    actual time or score of G12-9B beyond its own lower bound. *)
From GCert Require Import Fgh.
Local Opaque omega fin_fgh.
Local Transparent diagonal.
Theorem stronger_than_bank_target :
  diagonal (omega (omega (omega 36))) <
  diagonal (diagonal (diagonal (diagonal (diagonal (diagonal 273))))).
Proof.
  assert (A:2<=Nat.iter 3 omega 36).
  { pose proof (it_up _ omega_steep 3 36 ltac:(lia)). lia. }
  assert (B:Nat.iter 3 omega 36<=diagonal 273).
  { unfold diagonal.
    pose proof (it_base _ omega_steep omega_mono 3 36 273 ltac:(lia) ltac:(lia)).
    pose proof (it_mono _ omega_steep 3 273 273 ltac:(lia) ltac:(lia)). lia. }
  assert (D:steep diagonal).
  { intros x X. unfold diagonal. pose proof (it_up _ omega_steep x x X). lia. }
  assert (C:Nat.iter 2 diagonal 273 < Nat.iter 6 diagonal 273).
  { pose proof (it_mono _ D 2 6 273 ltac:(lia) ltac:(lia)). lia. }
  rewrite !its, it0 in A, B.
  rewrite !its, !it0 in C.
  exact (Nat.le_lt_trans _ _ _ (diagonal_up _ _ A B) C).
Qed.
Print Assumptions stronger_than_bank_target.
