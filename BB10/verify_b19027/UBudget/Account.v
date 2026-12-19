(** Every counter in the itinerary is charged in its source
    state. The ceiling follows the same concrete executions as
    the tape proof. *)
From UBudget Require Export Circuit.
From UBudget Require Import Itinerary.
From URound Require Import Profiles.
From UCross Require Import OpenRoot.
From UCross Require Import Opening Ordinary First Second Third Fourth Fifth Last.
From UFive Require Export Verified.
From UReturn Require Import Growth.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque Nat.iter f big pulse Nat.pow evalR Z.pow Q0 factorM diagonal.

Definition sevenfold x := diagonal (diagonal (diagonal (diagonal (diagonal (diagonal (diagonal x)))))).
Definition charged ps :=
 exists (n m j l u z0:nat) (r0 r1 r2 r3 r4 r5 r6 r7 r8 r9 r10 r11 r12:registers),
    affordable n r0 /\ affordable m r2 /\ affordable j r4 /\
    affordable l r6 /\ affordable u r8 /\ affordable z0 r10 /\ 2<=remH (counters r12) /\
    executes (entry_ops ps) initial r0 /\
    times (executes (run140 ps)) n r0 r1 /\
    executes (pass1 ps) r1 r2 /\
    times (executes (run140 ps)) m r2 r3 /\
    executes (pass2 ps) r3 r4 /\
    times (executes (run140 ps)) j r4 r5 /\
    executes (pass3 ps) r5 r6 /\
    times (executes (run140 ps)) l r6 r7 /\
    executes (pass4 ps) r7 r8 /\
    times (executes (run140 ps)) u r8 r9 /\
    executes (pass5 ps) r9 r10 /\
    times (executes (run140 ps)) z0 r10 r11 /\
    executes (pass6 ps) r11 r12.

Theorem charged_run : charged programs140.
Proof.
 destruct (opening_paid m1 _ _ correct1 eq_refl (opening_pass exact_root) ordinary1)
    as (n & r0 & r1 & a & W & A & E0 & E1 & F1).
 pose proof (next_paid m1 m2 1845 109 202 _ _ correct2 bridge_one ordinary2) as S1.
 pose proof (next_paid m2 m3 1700 109 311 _ _ correct3 bridge_two ordinary3) as S2.
 pose proof (next_paid m3 m4 2213 109 202 _ _ correct4 bridge_three ordinary4) as S3.
 pose proof (next_paid m4 m5 1495 109 311 _ _ correct5 bridge_four ordinary5) as S4.
 pose proof (next_paid m5 m6 2449 109 202 _ _ correct6 bridge_five ordinary6) as S5.
 pose proof (exit_round m6 _ bridge_six) as S6.
 destruct (S1 _ _ F1) as (m & r2 & r3 & b & R1 & B & E2 & E3 & F2).
 destruct (S2 _ _ F2) as (j & r4 & r5 & c & R2 & C & E4 & E5 & F3).
 destruct (S3 _ _ F3) as (l & r6 & r7 & d & R3 & D & E6 & E7 & F4).
 destruct (S4 _ _ F4) as (u & r8 & r9 & e & R4 & L & E8 & E9 & F5).
 destruct (S5 _ _ F5) as (z0 & r10 & r11 & g & R5 & M & E10 & E11 & F6).
 destruct (S6 _ _ F6) as (r12 & E12 & U).
 exists n. exists m. exists j. exists l. exists u. exists z0. exists r0. exists r1. exists r2. exists r3. exists r4. exists r5. exists r6. exists r7. exists r8. exists r9. exists r10. exists r11. exists r12.
 do 6 (split;[assumption|]). split;[lia|].
 do 12 (split;[assumption|]). exact E12.
Qed.

Definition prices ps :=
 partition_ok Itinerary.groups (entry_ops ps)=true /\
 route_ok (run140 ps)=true /\
 route_ok (pass1 ps)=true /\
 route_ok (pass2 ps)=true /\
 route_ok (pass3 ps)=true /\
 route_ok (pass4 ps)=true /\
 route_ok (pass5 ps)=true /\
 route_ok (pass6 ps)=true.
Theorem all_prices : prices programs140.
Proof.
 split;[exact verified_prefix|].
 split;[exact verified_Base1|].
 split;[exact verified_Bridge1|].
 split;[exact verified_Bridge2|].
 split;[exact verified_Bridge3|].
 split;[exact verified_Bridge4|].
 split;[exact verified_Bridge5|].
 exact verified_Bridge6.
Qed.
Print Assumptions charged_run.
Print Assumptions all_prices.
