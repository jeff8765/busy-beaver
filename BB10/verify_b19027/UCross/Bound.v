(** Compare both time conventions and the score with the same lower bound. *)
From UCross Require Export Conventions.
From UFive Require Export Passage.
From UReturn Require Import Growth.
From UFour Require Import Growth4.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque Nat.iter diagonal.

Lemma from_words ps : tape_checks ps -> arithmetic ps ->
  exists t s,
    run_Z u18 t s /\
    diagonal (diagonal (diagonal (diagonal (diagonal (diagonal (diagonal 362)))))) < s /\
    s+1<t.
Proof.
 intros T A. exact (conditional_seven (arithmetic_middle _ T A)).
Qed.

Lemma busy_bound : (exists t s,run_Z u18 t s /\ D7 < s /\ s+1<t) ->
  forall B, (forall tm n, halts_in tm c0 n -> n<=B) ->
  diagonal (diagonal (diagonal (diagonal (diagonal (diagonal (diagonal 362)))))) < B.
Proof.
 intros (t & s & T & K & S) B H.
 destruct (preceding_halt _ _ _ T) as (n & J & R).
 pose proof (H _ _ R).
 change (D7 < B). lia.
Qed.

Theorem literal_counts : (exists t s,run_Z u18 t s /\ D7 < s /\ s+1<t) ->
  forall t s,run_Z u18 t s ->
  diagonal (diagonal (diagonal (diagonal (diagonal (diagonal (diagonal 362)))))) < s /\
  s<t-1.
Proof.
 intros (u & r & U & K & S) t s T.
 destruct (unique_counts _ _ _ _ _ U T) as [-> ->]. change (D7 < s /\ s<t-1). lia.
Qed.
Print Assumptions from_words.
Print Assumptions busy_bound.
Print Assumptions literal_counts.
