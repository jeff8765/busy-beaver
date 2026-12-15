(** R4_1 and Q9 stop in precisely the same configuration. R4_1 has
    its own step bound. The last I1 = 1RZ contributes one extra tick. *)
From R4 Require Import RRun.
From Compare Require Import Scores First Initial.
From G12 Require ZPower ZResult GNorm GEndpoint.
From GCert Require Fgh.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Local Opaque f iter Fgh.fin_fgh ZPower.diagonal.

Lemma pay_run : exists c N ticks,
    multistep boost ticks c0 c /\ (c0 -->* c) /\ halted tm c /\ ones c N /\ ticks<=budget N.
Proof.
  destruct (p_q9_score_from_rules pay_all) as (c & N & [k [R [R0 U]]] & H & W & _).
  destruct (U _ W) as [x [X B]].
  exists c,N,k. split;[exact R|]. split;[exact R0|]. split;[exact H|]. split;[exact W|lia].
Qed.

Lemma pulse_exp : forall m, 16<=m -> m*2000+1<=2^m.
Proof.
  intros m H. induction H as [|m H IH].
  - change (16*2000+1<=2^(8+8)). rewrite Nat.pow_add_r. replace (2^8) with 256 by reflexivity. lia.
  - rewrite Nat.pow_succ_r'. nia.
Qed.
Lemma paid_cap : forall n m, n<=m -> 16<=m -> budget n+1<=f_omega m.
Proof.
  intros n m D M. unfold f_omega. eapply Nat.le_trans;[|apply (raise_f 2);lia].
  rewrite two_power. unfold budget. pose proof (pulse_exp m M).
  pose proof (Nat.mul_le_mono _ _ _ _ D D). nia.
Qed.
Lemma diag_succ : forall x, f_omega (f_omega1 x)<=f_omega1 (S x).
Proof.
  intro x. unfold f_omega1.
  change (f_omega (iter x f_omega x)<=f_omega (iter x f_omega (S x))).
  apply f_omega_mono. apply iter_mono_x;[apply f_omega_mono|lia].
Qed.
Lemma room : 16<=f 6 8 /\ S (f 6 8)<=ZPower.stake.
Proof.
  pose proof (big_f 6 8 ltac:(lia) ltac:(lia)) as B.
  pose proof (f_mono 6 8 100 ltac:(lia)) as D.
  pose proof (raise_f 6 8 100 ltac:(lia) ltac:(lia)) as K.
  pose proof (big_f 8 (f 8 100) ltac:(lia) ltac:(lia)) as T.
  rewrite (same_fgh 8 (f 8 100)), (same_fgh 8 100) in T.
  change (16<=f 6 8 /\ S (f 6 8)<=Fgh.fin_fgh 8 (Fgh.fin_fgh 8 100)).
  rewrite (same_fgh 8 100) in K. lia.
Qed.
Lemma same_stop : forall c, halted tm c -> halted boost c.
Proof.
  intros [q [[l b] r]]. destruct q,b; unfold halted; intro H0; try (discriminate H0); reflexivity.
Qed.

Theorem r4_time_upper : forall c N t, c0 -->* c ->
    halted tm c -> ones c N -> t<=budget N -> t+1<=f_omega1 (S (f 6 8)).
Proof.
  intros c N t R0 H W L. pose proof (q9_upper c N R0 H W) as V.
  pose proof (iter_ge f_omega f_omega_id (f 6 8) (f 6 8)) as K.
  fold (f_omega1 (f 6 8)) in K. pose proof (proj1 room).
  eapply Nat.le_trans;[|apply diag_succ].
  eapply Nat.le_trans;[|exact (paid_cap _ _ V ltac:(lia))]. lia.
Qed.

Theorem r4_records :
  exists c N t time score,
    multistep boost t c0 c /\ halted boost c /\ (c0 -->* c) /\ halted tm c /\ ones c N /\
    GEndpoint.run_Z GNorm.champion time score /\
    N<=f_omega1 (f 6 8) /\ t<=budget N /\ t+1<=f_omega1 (S (f 6 8)) /\
    N<score /\ t+1<score /\ score<time.
Proof.
  destruct pay_run as (c & N & t & R & R0 & H & W & L).
  destruct ZResult.countdown_Z as [time [score [Z [U [K _]]]]].
  pose proof (r4_time_upper c N t R0 H W L) as T.
  pose proof (q9_upper c N R0 H W) as V.
  pose proof (f_omega1_mono _ _ (proj2 room)) as D. rewrite (same_diagonal ZPower.stake) in D.
  pose proof (f_omega1_mono (f 6 8) (S (f 6 8)) ltac:(lia)).
  exists c,N,t,time,score. split;[exact R|]. split;[exact (same_stop _ H)|].
  split;[exact R0|]. split;[exact H|]. split;[exact W|].
  split;[exact Z|]. split;[exact V|]. split;[exact L|]. split;[exact T|lia].
Qed.
Check r4_records.
Print Assumptions pay_run.
Print Assumptions r4_records.
