(** Assemble the five families of counter executions. Every boundary
    produced on the left is used as the input to the next pass. *)
From PairRound Require Export Interface Data.
From PairFive Require Export Passage.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque Nat.iter f big pulse Nat.pow evalR Z.pow Q0 factorM.

Theorem arithmetic_from_rounds ps :
  first_result m1 (entry_ops ps) (run64 ps) ->
  next_result m1 m2 67 159 (pass1 ps) (run75 ps) ->
  next_result m2 m3 44 238 (pass2 ps) (run64 ps) ->
  next_result m3 m4 44 106 (pass3 ps) (run64 ps) ->
  next_result m4 m5 67 159 (pass4 ps) (run75 ps) ->
  exit_result m5 (pass5 ps) ->
  arithmetic ps.
Proof.
  intros (n & a & r0 & r1 & W & A & E0 & E1 & F1) S1 S2 S3 S4 S5.
  destruct (S1 _ _ F1) as (m & b & r2 & r3 & R1 & B & E2 & E3 & F2).
  destruct (S2 _ _ F2) as (j & c & r4 & r5 & R2 & C & E4 & E5 & F3).
  destruct (S3 _ _ F3) as (l & d & r6 & r7 & R3 & D & E6 & E7 & F4).
  destruct (S4 _ _ F4) as (u & e & r8 & r9 & R4 & _ & E8 & E9 & F5).
  destruct (S5 _ _ F5) as (r10 & E10 & L & _).
  exists n. exists m. exists j. exists l. exists u.
  exists a. exists b. exists c. exists d. exists e.
  exists r0. exists r1. exists r2. exists r3. exists r4. exists r5.
  exists r6. exists r7. exists r8. exists r9. exists r10.
  do 20 (split;[assumption|]). exact E10.
Qed.
Print Assumptions arithmetic_from_rounds.
