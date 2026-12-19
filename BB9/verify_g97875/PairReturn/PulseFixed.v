(** Identify the 5-adic classes that determine the return counts.
    Computation is by pure inductive arithmetic in PowerRoot. *)
From PairReturn Require Export PowerFixed PowerRoot.
From Coq Require Import ZArith Lia Ring.
Set Default Goal Selector "!".
Open Scope Z_scope.
Local Notation I := Z.of_nat.

Lemma root_nonneg : 0<=inRoot.
Proof. apply Z.le_ngt. intro H. vm_compute in H. discriminate. Qed.
Lemma root_fixed : (4*5^1051|pulseZ inRoot-inRoot).
Proof.
  apply (power_step5 _ _ _ resRoot).
  apply (proj1 (Z.mod_divide _ (4*5^1051) ltac:(vm_compute;discriminate))). vm_compute;reflexivity.
Qed.

Local Opaque inRoot Nat.iter Nat.pow Z.pow.
Theorem base5_cert : (4*5^1051|I base5-inRoot).
Proof. apply center_base5;[exact root_nonneg|exact root_fixed]. Qed.
Lemma Q0_cert : (5^1051|I base5+8-Q0).
Proof.
  apply (Q0_lift _ base5_cert).
  apply (proj1 (Z.mod_divide _ (5^1051) ltac:(vm_compute;discriminate))). vm_compute;reflexivity.
Qed.
Theorem small5 k : (5^1051 | c5 k-Q0).
Proof. exact (small_center5 Q0_cert k). Qed.

Lemma K_power5 k : extended (k+2)%nat ->
  exists t:Z, 0<=t /\ I k+10=40*2^(12+20*t).
Proof.
  intros [a [m [A [M E]]]].
  destruct m as [|[|n]];try lia.
  rewrite !Nat.iter_succ in E.
  pose proof (f_equal Z.of_nat E) as H.
  rewrite Nat2Z.inj_add,!pulse_coerce in H.
  set (x:=I (Nat.iter n pulse a)) in *.
  set (t:=2*2^x-1). exists t.
  assert (X:0<=x) by (unfold x;lia).
  assert (P:=Z.pow_pos_nonneg 2 x ltac:(lia) X).
  split;[unfold t;lia|].
  replace (12+20*t) with (pulseZ x) by (unfold t,pulseZ;ring).
  unfold pulseZ at 1 in H. lia.
Qed.
Lemma K_power_res5 k t : 0<=t -> k+10=40*2^(12+20*t) ->
  (32 | k+10) /\ (41|k-35).
Proof.
  intros N E.
  rewrite Z.pow_add_r in E by lia.
  rewrite Z.pow_mul_r in E by lia.
  assert (P:2^12=4096) by (vm_compute;reflexivity).
  assert (C:2^20=1048576) by (vm_compute;reflexivity).
  rewrite P,C in E.
  split.
  - exists (5120*1048576^t). rewrite E. ring.
  - assert (A: (41 | 1048576-1)) by (exists 25575;ring).
    destruct (power_mod_one _ _ _ N A) as [u U].
    exists (3995+163840*u). lia.
Qed.
Theorem K_class j v : (4<=j)%nat -> ginput v ->
 (5^1051 | I (K j v)+10-Q0) /\ (32 | I (K j v)+10) /\ (41 | I (K j v)-35).
Proof.
  intros J V. pose proof (proj1 (stable_long j v J V)) as A.
  split;[exact (K_small5 _ A Q0_cert)|].
  destruct (K_power5 _ A) as [t [T D]]. exact (K_power_res5 _ _ T D).
Qed.
Print Assumptions small5.
Print Assumptions K_class.
