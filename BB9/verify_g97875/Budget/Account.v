(** Every counter in the itinerary is charged in its source
    state. The ceiling follows the same concrete executions as
    the tape proof. *)
From Budget Require Export Circuit.
From Budget Require Import Itinerary.
From Round Require Import Profiles.
From Cross Require Import Opening Ordinary First Second Third Fourth Last.
From Five Require Export Verified.
From Return Require Import Growth.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque Nat.iter f big pulse Nat.pow evalR Z.pow Q0 factorM diagonal.

Definition sixfold x := diagonal (diagonal (diagonal (diagonal (diagonal (diagonal x))))).
Definition charged ps :=
 exists (n m j l u:nat) (r0 r1 r2 r3 r4 r5 r6 r7 r8 r9 r10:registers),
    affordable n r0 /\ affordable m r2 /\ affordable j r4 /\
    affordable l r6 /\ affordable u r8 /\ 0<remH (counters r10) /\
    executes (entry_ops ps) initial r0 /\
    times (executes (fold55 ps)) n r0 r1 /\
    executes (pass1 ps) r1 r2 /\
    times (executes (fold46 ps)) m r2 r3 /\
    executes (pass2 ps) r3 r4 /\
    times (executes (fold46 ps)) j r4 r5 /\
    executes (pass3 ps) r5 r6 /\
    times (executes (fold46 ps)) l r6 r7 /\
    executes (pass4 ps) r7 r8 /\
    times (executes (fold95 ps)) u r8 r9 /\
    executes (pass5 ps) r9 r10.

Theorem charged_w208 : charged w208_programs.
Proof.
 destruct (opening_paid m1 _ _ correct1 eq_refl opening_pass ordinary1)
    as (n & r0 & r1 & a & W & A & E0 & E1 & F1).
 pose proof (next_paid m1 m2 2131 40 110 _ _ correct2 bridge_one ordinary2) as S1.
 pose proof (next_paid m2 m3 210 40 70 _ _ correct3 bridge_two ordinary3) as S2.
 pose proof (next_paid m3 m4 2723 40 110 _ _ correct4 bridge_three ordinary4) as S3.
 pose proof (next_paid m4 m5 480 82 322 _ _ correct5 bridge_four ordinary5) as S4.
 pose proof (exit_round m5 _ bridge_five) as S5.
 destruct (S1 _ _ F1) as (m & r2 & r3 & b & R1 & B & E2 & E3 & F2).
 destruct (S2 _ _ F2) as (j & r4 & r5 & c & R2 & C & E4 & E5 & F3).
 destruct (S3 _ _ F3) as (l & r6 & r7 & d & R3 & D & E6 & E7 & F4).
 destruct (S4 _ _ F4) as (u & r8 & r9 & e & R4 & L & E8 & E9 & F5).
 destruct (S5 _ _ F5) as (r10 & E10 & U & _).
 exists n. exists m. exists j. exists l. exists u. exists r0. exists r1. exists r2. exists r3. exists r4. exists r5. exists r6. exists r7. exists r8. exists r9. exists r10.
 do 5 (split;[assumption|]). split;[lia|].
 do 10 (split;[assumption|]). exact E10.
Qed.

Definition prices ps :=
 partition_ok Itinerary.groups (entry_ops ps)=true /\
 route_ok (fold55 ps)=true /\ route_ok (fold46 ps)=true /\
 route_ok (fold95 ps)=true /\ route_ok (pass1 ps)=true /\
 route_ok (pass2 ps)=true /\ route_ok (pass3 ps)=true /\
 route_ok (pass4 ps)=true /\ route_ok (pass5 ps)=true.
Theorem prices_w208 : prices w208_programs.
Proof.
 split;[exact verified_prefix|].
 split;[exact verified_Base1|]. split;[exact verified_Base2|].
 split;[exact verified_Base5|]. split;[exact verified_Bridge1|].
 split;[exact verified_Bridge2|]. split;[exact verified_Bridge3|].
 split;[exact verified_Bridge4|]. exact verified_Bridge5.
Qed.
Print Assumptions charged_w208.
Print Assumptions prices_w208.
