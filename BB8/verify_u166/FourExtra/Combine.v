(** Four rounds, with a common ordinary passage for the two rounds
    having a 46-fold program. Their starting precisions are different. *)
From FourExtra Require Import Passage.
From Round Require Export RoundTrip Profiles Validate.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque Nat.iter f big pulse Nat.pow evalR Z.pow Q0 factorM.

Lemma common_cycle ps :
 regular_contract m3 ps -> regular_contract m4 ps.
Proof.
 apply same_regular;[reflexivity|intro i;reflexivity|reflexivity].
Qed.

Theorem four_returns ps :
 first_contract m1 (entry_ops ps) ->
 regular_contract m1 (Passage.fold55 ps) ->
 bridge_contract m1 m3 2030 (pass1 ps) ->
 regular_contract m3 (Passage.fold46 ps) ->
 bridge_contract m3 m4 2723 (pass2 ps) ->
 bridge_contract m4 m5 480 (pass3 ps) ->
 regular_contract m5 (Passage.fold95 ps) ->
 exit_contract m5 (pass4 ps) ->
 arithmetic ps.
Proof.
 intros H R1 S1 R3 S3 S4 R5 D.
 destruct (first_round _ _ _ correct1 eq_refl H R1)
    as (n & a & r0 & r1 & W1 & L1 & X0 & X1 & T1).
 destruct (next_round _ _ _ _ _ _ _ correct3 S1 R3 _ _ T1)
    as (m & b & r2 & r3 & W2 & L2 & X2 & X3 & T2).
 destruct (next_round _ _ _ _ _ _ _ correct4 S3 (common_cycle _ R3) _ _ T2)
    as (j & c & r4 & r5 & W3 & L3 & X4 & X5 & T3).
 destruct (next_round _ _ _ _ _ _ _ correct5 S4 R5 _ _ T3)
    as (l & d & r6 & r7 & W4 & L4 & X6 & X7 & T4).
 destruct (exit_round _ _ D _ _ T4) as (r8 & X8 & L5 & End).
 exists n,m,j,l. exists a,b,c,d. exists r0,r1,r2,r3,r4. exists r5,r6,r7,r8.
 repeat (split;[assumption|]);assumption.
Qed.
Print Assumptions four_returns.
