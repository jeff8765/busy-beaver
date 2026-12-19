(** The width allowance for the exact blank-tape itinerary. *)
From UMeter Require Export Rounds Entry.
From UReturn Require Import Growth.
From Coq Require Import List.
Import ListNotations.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque diagonal f big pulse Nat.iter evalR fin_fgh omega Nat.pow action_fee plan_fee.
Local Opaque phase_fee opening_fee fee.

Lemma grows_paid x c : paid x c -> x<=diagonal x.
Proof.
 intro H. destruct (paid_whole _ _ H). pose proof batchMin. apply grows_delta;lia.
Qed.
Definition budget := sevenfold 600.
Definition journey_fee M :=
 fee 7+(opening_fee M+(phase_fee M+(phase_fee M+(phase_fee M+(phase_fee M+(phase_fee M+phase_fee M)))))).
Definition bounded_path :=
 exists c, paid budget c /\ 2<=remH (counters c) /\ valid (vec (counters c)) /\
 way (journey_fee budget) Eblank (last_state c).
Theorem metered_end ps :
 shaped ps -> prices ps -> charged ps -> bounded_path.
Proof.
  intros (p & q & t & IN & OUT & H0 & H1 & H2 & H4 & H6 & H8 & H10 & H12)
    (P & A & D & F & G & Q & R & S0x)
    (n & m & j & l & u & z0 & r0 & r1 & r2 & r3 & r4 & r5 & r6 & r7 & r8 & r9 & r10 & r11 & r12 &
     W0 & W1 & W2 & W3 & W4 & W5 & Low &
     E0 & E1 & E2 & E3 & E4 & E5 & E6 & E7 & E8 & E9 & E10 & E11 & E12).
  pose proof (opening_cost _ _ P E0) as K0.
  pose proof (round_budget _ _ _ _ _ _ _ A D W0 E1 E2 K0) as K1.
  pose proof (round_budget _ _ _ _ _ _ _ A F W1 E3 E4 K1) as K2.
  pose proof (round_budget _ _ _ _ _ _ _ A G W2 E5 E6 K2) as K3.
  pose proof (round_budget _ _ _ _ _ _ _ A Q W3 E7 E8 K3) as K4.
  pose proof (round_budget _ _ _ _ _ _ _ A R W4 E9 E10 K4) as K5.
  pose proof (round_budget _ _ _ _ _ _ _ A S0x W5 E11 E12 K5) as K6.
  assert (B0:diagonal 600<=budget /\
    diagonal (diagonal 600)<=budget /\
    diagonal (diagonal (diagonal 600))<=budget /\
    diagonal (diagonal (diagonal (diagonal 600)))<=budget /\
    diagonal (diagonal (diagonal (diagonal (diagonal 600))))<=budget /\
    diagonal (diagonal (diagonal (diagonal (diagonal (diagonal 600)))))<=budget).
  { unfold budget,sevenfold.
    pose proof (grows_paid _ _ K0). pose proof (grows_paid _ _ K1).
    pose proof (grows_paid _ _ K2). pose proof (grows_paid _ _ K3).
    pose proof (grows_paid _ _ K4). pose proof (grows_paid _ _ K5). lia. }
  destruct B0 as (U0 & U1 & U2 & U3 & U4 & U5).
  assert (U6 : sevenfold 600<=budget) by apply Nat.le_refl.
  unfold sevenfold in U6.
  destruct (first_bill _ _ _ _ _ _ U0 P H0 E0) as [V0 T0].
  destruct (phase_bill _ _ _ _ _ _ _ _ _ _ _ _ U1 A D W0 E1 E2 K0
            H1 H2 V0) as [V1 T1].
  destruct (phase_bill _ _ _ _ _ _ _ _ _ _ _ _ U2 A F W1 E3 E4 K1
            H1 H4 V1) as [V2 T2].
  destruct (phase_bill _ _ _ _ _ _ _ _ _ _ _ _ U3 A G W2 E5 E6 K2
            H1 H6 V2) as [V3 T3].
  destruct (phase_bill _ _ _ _ _ _ _ _ _ _ _ _ U4 A Q W3 E7 E8 K3
            H1 H8 V3) as [V4 T4].
  destruct (phase_bill _ _ _ _ _ _ _ _ _ _ _ _ U5 A R W4 E9 E10 K4
            H1 H10 V4) as [V5 T5].
  destruct (phase_bill _ _ _ _ _ _ _ _ _ _ _ _ U6 A S0x W5 E11 E12 K5
            H1 H12 V5) as [V6 T6].
  exists r12. split;[exact K6|]. split;[exact Low|]. split;[exact V6|].
  assert (I0 : instantiate p Passage.initial=checkpoint).
  { unfold instantiate,Passage.initial. cbn [amounts counters]. rewrite IN. reflexivity. }
  assert (I1 : instantiate t r12=last_state r12).
  { unfold instantiate,last_state,dd. rewrite OUT. reflexivity. }
  unfold journey_fee.
  eapply join;[exact through_start|]. rewrite <-I0,<-I1.
  eapply join;[exact T0|]. eapply join;[exact T1|]. eapply join;[exact T2|].
  eapply join;[exact T3|]. eapply join;[exact T4|]. eapply join;[exact T5|exact T6].
Qed.
Theorem metered_run : bounded_path.
Proof. exact (metered_end _ shaped_run all_prices charged_run). Qed.
Print Assumptions metered_run.
