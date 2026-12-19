(** Congruences for the raw values at 2 and 3. The contraction proof
    adapts the integer argument in PairReturn.Pulses to base three. *)
From PairReturn Require Export Fixed3 Growth PulseFixed.
From Coq Require Import ZArith Lia Ring ArithRing.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque Nat.iter.
Local Notation I := Z.of_nat.

Lemma power4_three k : exists b, 4^(3^k)=1+3*3^k*b.
Proof.
  induction k as [|k [b H]].
  - exists 1. reflexivity.
  - exists (b+3*3^k*b^2+3*(3^k)^2*b^3).
    rewrite (Nat.pow_succ_r' 3 k), (Nat.mul_comm 3 (3^k)), (Nat.pow_mul_r 4 (3^k) 3), H.
    set (t:=3^k). cbn [Nat.pow]. ring.
Qed.
Lemma power_two_scaled3 k b : exists w, 2^(2*3^k*b)=1+3*3^k*w.
Proof.
  destruct (power4_three k) as [z H].
  rewrite !Nat.pow_mul_r. change (2^2) with 4.
  rewrite H. apply scaled_binom.
Qed.
Lemma pulse_contract3 y k b :
    exists d, pulse (y+2*3^k*b)=pulse y+2*3^(S k)*d.
Proof.
  destruct (power_two_scaled3 k b) as [w W].
  exists (20*2^y*w). apply Nat.add_cancel_r with (p:=8).
  rewrite Nat.add_shuffle0,!pulse_identity,Nat.pow_add_r,W,Nat.pow_succ_r'. ring.
Qed.
Lemma pulse_uniform3 n x :
    exists b, Nat.iter (S n) pulse x = Nat.iter (S n) pulse 0 + 2*3^n*b.
Proof.
  induction n as [|n [b B]].
  - exists (20*(2^x-1)). change (pulse x=32+2*1*(20*(2^x-1))).
    pose proof (pulse_identity x). pose proof (Nat.pow_nonzero 2 x ltac:(lia)). lia.
  - rewrite Nat.iter_succ,B. rewrite (Nat.iter_succ (S n) nat pulse 0).
    apply pulse_contract3.
Qed.
Lemma pulse_center3 n m x : S n<=m ->
    exists b, Nat.iter m pulse x = Nat.iter (S n) pulse 0 + 2*3^n*b.
Proof.
  intros H. replace m with (S n+(m-S n)) by lia.
  rewrite Nat.iter_add. apply pulse_uniform3.
Qed.
Definition c3 (k:nat) : Z := I (Nat.iter (S (k/2)) pulse 0 + 8).
Open Scope Z_scope.
Local Opaque Nat.pow Z.pow.

Lemma center_diff3 n m x y p :
    (S p<=m)%nat -> (S p<=n)%nat ->
    (3^I p | I (Nat.iter n pulse x)-I (Nat.iter m pulse y)).
Proof.
  intros M N. destruct (pulse_center3 p m y M) as [a A].
  destruct (pulse_center3 p n x N) as [b B].
  rewrite A,B,!Nat2Z.inj_add,!Nat2Z.inj_mul,Nat2Z.inj_pow.
  change (I 2) with 2. change (I 3) with 3. exists (2*(I b-I a)). ring.
Qed.
Lemma zi_cancel a b d : a+d-(b+d)=a-b.
Proof. ring. Qed.
Theorem stable3 k l : (k<=l)%nat ->
    (3^I (k/2) | c3 l - c3 k).
Proof.
  intro H. unfold c3. rewrite !Nat2Z.inj_add,zi_cancel.
  apply center_diff3; [apply Nat.le_refl|apply le_n_S,Nat.Div0.div_le_mono;lia].
Qed.
Theorem raw3 j v : (4<=j)%nat -> ginput v ->
    (3^I (K j v/2) | I (raw j v) - c3 (K j v)).
Proof.
  intros J V. destruct (raw_pulse j v ltac:(lia) V) as [_ [_ H]].
  unfold raw,c3. rewrite H,<-pulse_identity,!Nat2Z.inj_add,zi_cancel.
  rewrite <- (Nat.iter_succ (K j v / 2) nat pulse (Y j v)).
  apply center_diff3;lia.
Qed.
Theorem raw2 j v : (4<=j)%nat -> ginput v ->
    (2^(50*I (K j v)) | I (raw j v)).
Proof.
  intros J V. destruct (raw_pulse j v ltac:(lia) V) as [_ [_ H]].
  pose proof (pulse_exp j v ltac:(lia) V) as H0.
  unfold raw. rewrite H,Nat2Z.inj_mul,Nat2Z.inj_pow. change (I 2) with 2.
  set (e:=I (Nat.iter (K j v/2) pulse (Y j v))).
  exists (I 40 * 2^(e-50*I (K j v))). unfold e.
  rewrite <-Z.mul_assoc,<-Z.pow_add_r by lia. f_equal. f_equal;lia.
Qed.

Lemma common_extended : extended (commonA+2)%nat.
Proof.
  set (w:=[4;4;4;4]%nat).
  assert (V:ginput w) by (unfold w;repeat constructor).
  pose proof (f2_input _ (f2_input _ V)) as U0.
  pose proof (long_head _ V) as H.
  pose proof (proj1 (f2_extended _ U0 H)) as X.
  change (extended (hd 0 (f 2 (f 2 (f 2 (f 2 w))))+2)%nat).
  rewrite f_head by (rewrite ?f_length;lia).
  rewrite Nat.sub_add by (pose proof (long_second _ U0);lia).
  exact X.
Qed.
(** Lift congruence of exponents to congruence of successive pulses. *)

Local Opaque center3 Z.pow Nat.iter.
Lemma scale3 p b : 0<=p -> 0<=b -> (3^p | 2^(2*3^p*b)-1).
Proof.
  intros P0 B0.
  destruct (power_two_scaled3 (Z.to_nat p) (Z.to_nat b)) as [w W0].
  apply (f_equal Z.of_nat) in W0.
  rewrite Nat2Z.inj_pow,Nat2Z.inj_add,!Nat2Z.inj_mul,!Nat2Z.inj_pow in W0.
  rewrite !Z2Nat.id in W0 by lia.
  change (I 1) with 1 in W0. change (I 2) with 2 in W0.
  change (I 3) with 3 in W0. rewrite W0. exists (3*I w). ring.
Qed.
Lemma pow_diff_pos3 p x y : 0<=p -> 0<=y -> y<=x ->
    (2*3^p|x-y) -> (3^p|2^x-2^y).
Proof.
  intros P0 Y0 L0 [b H].
  assert (B0:0<=b).
  { pose proof (Z.pow_pos_nonneg 3 p ltac:(lia) P0). nia. }
  destruct (scale3 p b P0 B0) as [d D0].
  replace x with (y+2*3^p*b) by (rewrite Z.mul_comm in H;lia).
  rewrite (Z.pow_add_r 2 y (2*3^p*b)) by (pose proof (Z.pow_pos_nonneg 3 p ltac:(lia) P0);nia).
  exists (2^y*d).
  replace (2^y*2^(2*3^p*b)-2^y) with (2^y*(2^(2*3^p*b)-1)) by ring.
  rewrite D0. ring.
Qed.
Lemma pulse_diff3 p x y : 0<=p -> 0<=x -> 0<=y ->
    (2*3^p|x-y) -> (2*3^p|pulseZ x-pulseZ y).
Proof.
  intros P0 X0 Y0 H.
  assert (U0: (3^p|2^x-2^y)).
  { destruct (Z.le_ge_cases x y) as [T|T].
    - apply diff_sym5,pow_diff_pos3;try lia. apply diff_sym5,H.
    - apply pow_diff_pos3;assumption. }
  destruct U0 as [b B0]. exists (20*b). unfold pulseZ.
  replace (40*2^x-8-(40*2^y-8)) with (40*(2^x-2^y)) by ring.
  rewrite B0. ring.
Qed.
Lemma iterate3 n :
  (fp3 | I (Nat.iter n pulse (Z.to_nat center3)) - center3).
Proof.
  pose proof center3_pos as C0. induction n as [|n IH].
  - change (fp3 | I (Z.to_nat center3)-center3). rewrite Z2Nat.id by lia.
    rewrite Z.sub_diag. apply Z.divide_0_r.
  - rewrite Nat.iter_succ,pulse_coerce.
    eapply diff_trans5; [|exact fixed3]. unfold fp3.
    apply pulse_diff3; [lia|lia|exact C0|exact IH].
Qed.
Local Transparent center3.
Lemma Q03 : (fp3 | center3+8-Q0).
Proof.
  unfold center3. rewrite Z.mod_eq by (pose proof fp3_pos;lia).
  exists (- ((Q0-8)/fp3)). ring.
Qed.
Lemma normalized3 n x : (352<=n)%nat ->
    (3^351 | I (Nat.iter n pulse x)+8-Q0).
Proof.
  intro N0. apply (diff_trans5 _ _ (I (Nat.iter 352 pulse (Z.to_nat center3))+8) _).
  - rewrite zi_cancel. exact (center_diff3 n 352 x (Z.to_nat center3) 351 ltac:(lia) N0).
  - eapply Z.divide_trans; [exact (Z.divide_factor_r (3^351) 2)|].
    eapply diff_trans5; [|exact Q03]. rewrite zi_cancel. apply iterate3.
Qed.
Theorem small3 k : (1200<=k)%nat -> (3^351 | c3 k - Q0).
Proof.
  intro H. unfold c3. rewrite Nat2Z.inj_add.
  apply normalized3. pose proof (half k). lia.
Qed.
Theorem common23_three : (3^351 | I (commonA+10)-Q0).
Proof.
  destruct common_extended as (a & n & H & N0 & A0).
  replace (commonA+10)%nat with (commonA+2+8)%nat by lia.
  rewrite A0,Nat2Z.inj_add. apply normalized3. lia.
Qed.

Lemma C2 : (2^1803|Q0).
Proof.
  apply Z.mod_divide; [apply Z.pow_nonzero;lia|]. vm_compute. reflexivity.
Qed.
Theorem common23_two : (2^1803| I (commonA+10)-Q0).
Proof.
  apply Z.divide_sub_r; [|exact C2].
  destruct common_nest as [x [X0 J]].
  replace (commonA+10)%nat with (commonA+2+8)%nat by lia.
  rewrite J,Nat.sub_add by (apply pulse_many_min,X0).
  rewrite pulse_identity,Nat2Z.inj_mul,Nat2Z.inj_pow.
  change (I 2) with 2. set (e:=I (Nat.iter 142 pulse x)).
  exists (I 40 * 2^(e-1803)). unfold e.
  pose proof (pulse_iters 142 x X0). rewrite <-Z.mul_assoc,<-Z.pow_add_r by lia.
  f_equal. f_equal;lia.
Qed.

Lemma combine23 a b n : Z.gcd b a=1 -> (a|n) -> (b|n) -> (a*b|n).
Proof.
  intros G0 [x E0] H. rewrite E0,Z.mul_comm in H.
  destruct (Z.gauss _ _ _ H G0) as [d D0]. exists d. rewrite E0,D0. ring.
Qed.
Lemma coprime23 : Z.gcd (3^351) (2^1803)=1.
Proof. vm_compute. reflexivity. Qed.
Lemma coprime235 : Z.gcd (5^1051) (2^1803 * 3^351)=1.
Proof. vm_compute. reflexivity. Qed.
Theorem common_mod_given : (5^1051 | I base5+8-Q0) ->
  (2^1803 * 3^351 * 5^1051 | I (commonA+10)-Q0).
Proof.
  intro H. apply combine23; [exact coprime235| |].
  - apply combine23; [exact coprime23|exact common23_two|exact common23_three].
  - rewrite Nat2Z.inj_add. exact (K_small5 _ common_extended H).
Qed.
Theorem common_mod : (2^1803 * 3^351 * 5^1051 | I (commonA+10)-Q0).
Proof. exact (common_mod_given Q0_cert). Qed.
Print Assumptions small3.
Print Assumptions common_mod.
