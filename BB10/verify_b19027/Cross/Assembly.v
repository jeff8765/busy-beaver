(** Assemble the seven families of counter executions. Every boundary
    produced on the left is used as the input to the next pass. *)
From Round Require Export Interface Data.
From Five Require Export Passage.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque Nat.iter f big pulse Nat.pow evalR Z.pow Q0 factorM.

Theorem arithmetic_from_rounds ps :
  first_result m1 (entry_ops ps) (run140 ps) ->
  next_result m1 m2 109 311 (pass1 ps) (run140 ps) ->
  next_result m2 m3 109 202 (pass2 ps) (run140 ps) ->
  next_result m3 m4 109 311 (pass3 ps) (run140 ps) ->
  next_result m4 m5 109 202 (pass4 ps) (run140 ps) ->
  next_result m5 m6 109 311 (pass5 ps) (run140 ps) ->
  next_result m6 m7 109 202 (pass6 ps) (run140 ps) ->
  exit_result m7 (pass7 ps) ->
  arithmetic ps.
Proof.
  intros (n & a & r0 & r1 & W0 & M1 & E0 & E1 & F1) S1 S2 S3 S4 S5 S6 S7.
  destruct (S1 _ _ F1) as (m & b & r2 & r3 & R1 & M2 & E2 & E3 & F2).
  destruct (S2 _ _ F2) as (j & c & r4 & r5 & R2 & M3 & E4 & E5 & F3).
  destruct (S3 _ _ F3) as (l & d & r6 & r7 & R3 & M4 & E6 & E7 & F4).
  destruct (S4 _ _ F4) as (u & e & r8 & r9 & R4 & M5 & E8 & E9 & F5).
  destruct (S5 _ _ F5) as (z0 & g & r10 & r11 & R5 & M6 & E10 & E11 & F6).
  destruct (S6 _ _ F6) as (w0 & f0 & r12 & r13 & R6 & _ & E12 & E13 & F7).
  destruct (S7 _ _ F7) as (r14 & E14 & L).
  exists n. exists m. exists j. exists l. exists u. exists z0. exists w0.
  exists a. exists b. exists c. exists d. exists e. exists g. exists f0.
  exists r0. exists r1. exists r2. exists r3. exists r4. exists r5. exists r6.
  exists r7. exists r8. exists r9. exists r10. exists r11. exists r12. exists r13. exists r14.
  do 28 (split;[assumption|]). exact E14.
Qed.
Print Assumptions arithmetic_from_rounds.
