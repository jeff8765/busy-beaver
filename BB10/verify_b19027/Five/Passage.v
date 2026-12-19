(** One entry, one recurring program and seven switches.
    The tape certificates check all probe counts and all joins. *)
From Five Require Export Finish.
From Return Require Export Join Transcript.
From Four Require Import Growth4.
From Return Require Import Growth.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque Nat.iter diagonal.

Record programs := Programs {
  entry_ops : list plan;
  run140 : list plan;
  pass1 : list plan;
  pass2 : list plan;
  pass3 : list plan;
  pass4 : list plan;
  pass5 : list plan;
  pass6 : list plan;
  pass7 : list plan
}.
Definition initial := Reg (State commonA false commonV) [].

Definition arithmetic (ps:programs) : Prop :=
  exists (n m j l u z0 w0:nat) (a b c d e g f0:nat->nat)
         (r0 r1 r2 r3 r4 r5 r6 r7 r8 r9 r10 r11 r12 r13 r14:registers),
    witness 361 109 311 n a /\
    161<a n /\ restart 109 311 (a n) m b /\
    161<b m /\ restart 109 202 (b m) j c /\
    161<c j /\ restart 109 311 (c j) l d /\
    161<d l /\ restart 109 202 (d l) u e /\
    161<e u /\ restart 109 311 (e u) z0 g /\
    161<g z0 /\ restart 109 202 (g z0) w0 f0 /\
    f0 w0<remH (counters r14) /\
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
    executes (pass6 ps) r11 r12 /\
    times (executes (run140 ps)) w0 r12 r13 /\
    executes (pass7 ps) r13 r14.

Definition tape_checks (ps:programs) : Prop :=
  exists p q t k0 k1 k2 k3 k4 k5 k6 k7 k8,
    view p [] = commonLeft /\
    (forall ns, exists w n, view t ns = last_word w n) /\
    checked mode140 k0 p (entry_ops ps) q /\
    checked mode140 k1 q (run140 ps) q /\
    checked mode140 k2 q (pass1 ps) q /\
    checked mode140 k3 q (pass2 ps) q /\
    checked mode140 k4 q (pass3 ps) q /\
    checked mode140 k5 q (pass4 ps) q /\
    checked mode140 k6 q (pass5 ps) q /\
    checked mode140 k7 q (pass6 ps) q /\
    checked mode140 k8 q (pass7 ps) t.

Lemma initial_ok : register_ok initial.
Proof. exact (proj1 common_path). Qed.

Theorem arithmetic_middle : forall ps,
    tape_checks ps -> arithmetic ps -> middle.
Proof.
  intros ps (p & q & t & k0 & k1 & k2 & k3 & k4 & k5 & k6 & k7 & k8 & IN & OUT & H0 & H1 & H2 & H4 & H6 & H8 & H10 & H12 & H14)
    (n & m & j & l & u & z0 & w0 & a & b & c & d & e & g & f0 &
     r0 & r1 & r2 & r3 & r4 & r5 & r6 & r7 & r8 & r9 & r10 & r11 & r12 & r13 & r14 &
     W0 & M1 & R1 & M2 & R2 & M3 & R3 & M4 & R4 & M5 & R5 & M6 & R6 & Low &
     E0 & E1 & E2 & E3 & E4 & E5 & E6 & E7 & E8 & E9 & E10 & E11 & E12 & E13 & E14).
  destruct (checked_run _ _ _ _ _ _ _ H0 E0 initial_ok) as [V0 T0].
  destruct (checked_many _ _ _ _ _ _ _ H1 E1 V0) as [V1 T1].
  destruct (checked_run _ _ _ _ _ _ _ H2 E2 V1) as [V2 T2].
  destruct (checked_many _ _ _ _ _ _ _ H1 E3 V2) as [V3 T3].
  destruct (checked_run _ _ _ _ _ _ _ H4 E4 V3) as [V4 T4].
  destruct (checked_many _ _ _ _ _ _ _ H1 E5 V4) as [V5 T5].
  destruct (checked_run _ _ _ _ _ _ _ H6 E6 V5) as [V6 T6].
  destruct (checked_many _ _ _ _ _ _ _ H1 E7 V6) as [V7 T7].
  destruct (checked_run _ _ _ _ _ _ _ H8 E8 V7) as [V8 T8].
  destruct (checked_many _ _ _ _ _ _ _ H1 E9 V8) as [V9 T9].
  destruct (checked_run _ _ _ _ _ _ _ H10 E10 V9) as [V10 T10].
  destruct (checked_many _ _ _ _ _ _ _ H1 E11 V10) as [V11 T11].
  destruct (checked_run _ _ _ _ _ _ _ H12 E12 V11) as [V12 T12].
  destruct (checked_many _ _ _ _ _ _ _ H1 E13 V12) as [V13 T13].
  destruct (checked_run _ _ _ _ _ _ _ H14 E14 V13) as [V14 T14].
  destruct (OUT (amounts r14)) as (v & v0 & LAST).
  exists n. exists m. exists j. exists l. exists u. exists z0. exists w0.
  exists a. exists b. exists c. exists d. exists e. exists g. exists f0.
  exists v. exists v0. exists (remH (counters r14)).
  exists (flag (counters r14)). exists (vec (counters r14)).
  exists (k0+(n*k1+(k2+(m*k1+(k3+(j*k1+(k4+(l*k1+(k5+(u*k1+(k6+(z0*k1+(k7+(w0*k1+k8)))))))))))))).
  do 15 (split; [assumption|]).
  assert (S0' : instantiate p initial = checkpoint).
  { unfold instantiate,initial. cbn [amounts counters]. rewrite IN. reflexivity. }
  rewrite <- S0',<-LAST.
  do 14 (eapply rt_cat; [eassumption|]). exact T14.
Qed.

Print Assumptions arithmetic_middle.
