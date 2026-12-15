(** A fixed upper bound for both the very first terminal Y1 of Q9
    and eight times its number of epochs. The initial list takes just
    three nontrivial calls: Gq 1, Gq 2, Gq 3. *)
From Compare Require Export Round.
From Q9 Require Import Q9Abstract.
Import ListNotations.
Set Default Goal Selector "!".
Local Open Scope nat_scope.

Local Opaque f Gq.
Lemma reserve_step : forall k t m, k<=3 -> 8<=m -> t<=m ->
    Gq k t<=f 5 (f 5 m).
Proof.
  intros k t m K M T.
  eapply Nat.le_trans;[exact (proj1 (engine_upper k) _ _ M T)|].
  eapply Nat.le_trans;[apply f_mono;apply (raise_f (k+2) 5);lia|].
  apply raise_f;[pose proof (f_id 5 m);lia|lia].
Qed.
Definition reserve := iter 6 (f 5) 8.
Lemma three_calls : Gq 3 (Gq 2 (Gq 1 8))<=reserve.
Proof.
  assert (J:8<=f 5 (f 5 8)) by (pose proof (f_id 5 8);pose proof (f_id 5 (f 5 8));lia).
  pose proof (iter_ge _ (f_id 5) 4 8) as K.
  change (Gq 3 (Gq 2 (Gq 1 8)) <= f 5 (f 5 (f 5 (f 5 (f 5 (f 5 8)))))).
  apply reserve_step; [lia|exact K|]. apply reserve_step;[lia|exact J|].
  apply reserve_step;lia.
Qed.
Lemma reserve_limit : 30*reserve+100<=f 6 8.
Proof.
  pose proof (iter_ge _ (f_id 5) 6 8) as K. fold reserve in K.
  eapply Nat.le_trans;[exact (big_f 5 _ ltac:(lia) K)|].
  rewrite (f_S 5 8).
  exact (iter_mono_n _ (f_id 5) 7 8 8 ltac:(lia)).
Qed.
Lemma n_le : forall x N, x+3=5*3^N -> N<=x.
Proof.
  intros x N E. assert (K:N+1<=3^N).
  { clear E. induction N;[simpl;lia|rewrite Nat.pow_succ_r';lia]. }
  lia.
Qed.
Theorem first_size : all_rules ->
   exists y N, c0 -->* Term (2*y) 4 /\ 2*y+3=5*3^N /\ 1<=N /\ 6<=y /\
       2*y<=f 6 8 /\ 8*(N+3)<=f 6 8.
Proof.
  intros Hall. pose proof Hall as (HR0 & HR1 & HR2 & HK2 & HR3 & HX1 & HT0 & HH & HS).
  destruct (Clear HR0 8 [0;2;2;2] [1] ltac:(exists 4;reflexivity)
              ltac:(repeat constructor; [exists 0|exists 1|exists 1|exists 1]; reflexivity)
              ltac:(simpl;lia) ltac:(intros;lia)) as [Cu _].
  set (z:=Gq 2 (Gq 1 8)).
  assert (Z0:6<=z) by (pose proof (Gq_ge6 2 (Gq 1 8));unfold z;lia).
  destruct (G_form 3 z ltac:(lia) ltac:(lia)) as [N [E V]].
  destruct (half_of_form _ _ E) as [y D].
  pose proof (Gq_ge6 3 z) as W0.
  pose proof three_calls as H0. fold z in H0.
  pose proof (n_le _ _ E) as H1. pose proof reserve_limit as K.
  exists y,N. split.
  - eapply evstep_trans;[exact HS|]. unfold Term. rewrite <-D. exact Cu.
  - split; [rewrite <-D;exact E|]. split; [lia|]. split; [lia|]. split; lia.
Qed.
Print Assumptions first_size.
