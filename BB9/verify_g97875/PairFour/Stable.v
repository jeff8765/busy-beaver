(* Adapted from maxilism, g12-return/Pulses.v. CC BY 4.0.
   Require 1,200 pulse iterations to support the 960-digit calculation. *)
From G12 Require Import GResidue.
From GCert Require Import Frame.
From PairReturn Require Import Pulses.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition extended x :=
  exists a n, 2<=a /\ 1200<=n /\ x=Nat.iter n pulse a.

Lemma long_second v : ginput v -> 3072<=GTwo.second (f 2 v).
Proof.
  intros V. pose proof (ginput_tl _ (ginput_tl _ V)) as [[_ Y0] _].
  destruct V as [[E H] _]. apply Nat.even_spec in E. destruct E as [k E].
  rewrite f_positive by lia. rewrite (evalR_two v k E).
  unfold GTwo.second. cbn [tl hd]. rewrite Nat.iter_succ.
  pose proof (pulse_iters k _ Y0).
  pose proof (Nat.pow_gt_lin_r 2 (Nat.iter k pulse (hd 4 (tl (tl v)))) ltac:(lia)).
  unfold pulse at 1. lia.
Qed.

Lemma long_head v : ginput v -> 3070<=hd 4 (f 2 (f 2 v)).
Proof.
  intros V. pose proof (long_second v V) as H.
  rewrite head4_same by (rewrite f_length;lia).
  rewrite f_head by (rewrite ?f_length;lia). lia.
Qed.

Lemma f2_extended v : ginput v -> 3070<=hd 4 v ->
  extended (GTwo.second (f 2 v)) /\ extended (third (f 2 v)-2).
Proof.
  intros V H. pose proof (ginput_tl _ (ginput_tl _ V)) as [[_ Y0] T].
  pose proof (good_hd _ T) as [_ F].
  destruct V as [[E _] _]. apply Nat.even_spec in E. destruct E as [k E].
  rewrite f_positive by lia. rewrite (evalR_two v k E).
  unfold GTwo.second,third. cbn [tl hd].
  split.
  - exists (hd 4 (tl (tl v))), (S k). repeat split;lia.
  - exists (hd 4 (tl (tl (tl v)))-2), (S k). repeat split;lia.
Qed.

Lemma prior2_extended w : ginput w -> 6<=hd 4 w ->
  extended (hd 4 (prior 2 w)+2) /\ extended (third (prior 2 w)-2).
Proof.
  intros W H. unfold prior.
  replace (hd 4 w-1) with (S (S (S (S (hd 4 w-5))))) by lia.
  rewrite !Nat.iter_succ.
  set (v:=Nat.iter (hd 4 w-5) (f 2) (evalR 2 (tl (tl w)) 12)).
  assert (V:ginput v).
  { apply valid_input,iter_f_valid,evalR_ready,ginput_tl,ginput_tl,W. }
  pose proof (f2_input v V) as V1.
  pose proof (f2_input _ V1) as V2.
  pose proof (f2_input _ V2) as V3.
  pose proof (f2_extended _ V2 (long_head v V)) as [A _].
  pose proof (f2_extended _ V3 (long_head _ V1)) as [_ B].
  split;[|exact B].
  rewrite head4_same by (rewrite f_length;lia).
  rewrite f_head by (rewrite ?f_length;lia).
  rewrite Nat.sub_add by (pose proof (long_second _ V2);lia).
  exact A.
Qed.

Theorem stable_long j v : 4<=j -> ginput v ->
  extended (K j v+2) /\ extended (Y j v-2).
Proof.
  intros J V. unfold K,Y.
  replace (j-2) with (j-4+2) by lia.
  destruct (descend_two (j-4) v V) as [w [W T]]. rewrite T.
  apply prior2_extended.
  - apply valid_input,prior_valid,W.
  - pose proof (prior_floor 3 w ltac:(lia) W).
    pose proof (top_lb 3 (hd 4 w/2-1) ltac:(lia)). lia.
Qed.


Print Assumptions stable_long.
