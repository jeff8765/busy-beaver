(** The fixed point used in the 5-adic projector. *)
From PairReturn Require Export PulseBase PulseConstants.
From Coq Require Import ZArith Lia Ring.
Set Default Goal Selector "!".
Open Scope Z_scope.
Local Notation I := Z.of_nat.
Local Opaque Nat.iter Nat.pow Z.pow.

Lemma diff_trans5 d x y z : (d|x-y) -> (d|y-z) -> (d|x-z).
Proof.
  intros A B. replace (x-z) with ((x-y)+(y-z)) by ring.
  apply Z.divide_add_r;assumption.
Qed.
Lemma diff_sym5 d x y : (d|x-y) -> (d|y-x).
Proof. intros H. replace (y-x) with (-(x-y)) by ring. apply Z.divide_opp_r,H. Qed.

Lemma power4_scaleZ5 p b :
  0<=p -> 0<=b -> (5^(p+1) | 2^(4*5^p*b)-1).
Proof.
  intros P B. destruct (power4_scaled (Z.to_nat p) (Z.to_nat b)) as [w W].
  apply (f_equal Z.of_nat) in W.
  rewrite Nat2Z.inj_pow,Nat2Z.inj_add,!Nat2Z.inj_mul,!Nat2Z.inj_pow in W.
  rewrite !Z2Nat.id in W by lia.
  change (I 1) with 1 in W. change (I 2) with 2 in W.
  change (I 4) with 4 in W. change (I 5) with 5 in W.
  rewrite W,Z.pow_add_r,Z.pow_1_r by lia. exists (I w). ring.
Qed.

Lemma pow_diff_pos5 p x y : 0<=p -> 0<=y -> y<=x ->
 (4*5^p|x-y) -> (5^(p+1)|2^x-2^y).
Proof.
  intros P Y L [b H].
  assert (B:0<=b).
  { pose proof (Z.pow_pos_nonneg 5 p ltac:(lia) P). nia. }
  destruct (power4_scaleZ5 p b P B) as [d D].
  replace x with (y+4*5^p*b) by (rewrite Z.mul_comm in H;lia).
  rewrite (Z.pow_add_r 2 y (4*5^p*b)) by (pose proof (Z.pow_pos_nonneg 5 p ltac:(lia) P);nia).
  exists (2^y*d).
  replace (2^y*2^(4*5^p*b)-2^y) with (2^y*(2^(4*5^p*b)-1)) by ring.
  rewrite D. ring.
Qed.

Lemma pow_diff5 p x y : 0<=p -> 0<=x -> 0<=y ->
 (4*5^p | x-y) -> (5^(p+1)|2^x-2^y).
Proof.
  intros P X Y H. destruct (Z_le_dec y x).
  - exact (pow_diff_pos5 p x y P Y l H).
  - apply diff_sym5,pow_diff_pos5;try lia. apply diff_sym5,H.
Qed.

Lemma pulse_diff5 p x y : 0<=p -> 0<=x -> 0<=y ->
 (4*5^p | x-y) -> (4*5^p|pulseZ x-pulseZ y).
Proof.
  intros P X Y H.
  destruct (p5_lower p (p+1) _ P ltac:(lia) (pow_diff5 p x y P X Y H)) as [b B].
  exists (10*b). unfold pulseZ.
  replace (40*2^x-8-(40*2^y-8)) with (40*(2^x-2^y)) by ring.
  rewrite B. ring.
Qed.

Lemma pulse_iter5 p n x y : 0<=p -> (4*5^p|I x-I y) ->
 (4*5^p|I (Nat.iter n pulse x)-I (Nat.iter n pulse y)).
Proof.
  intros P C. induction n as [|n N].
  - exact C.
  - rewrite !Nat.iter_succ,!pulse_coerce. apply pulse_diff5;lia || assumption.
Qed.
Lemma pulse_fp5 p c n : 0<=p -> 0<=c -> (4*5^p|pulseZ c-c) ->
 (4*5^p|I (Nat.iter n pulse (Z.to_nat c))-c).
Proof.
  intros P C H. induction n as [|n N].
  - change (4*5^p | I (Z.to_nat c)-c). rewrite Z2Nat.id by lia. rewrite Z.sub_diag. apply Z.divide_0_r.
  - rewrite Nat.iter_succ,pulse_coerce.
    eapply diff_trans5;[|exact H]. apply pulse_diff5;lia || assumption.
Qed.

Lemma base_fp5 c : 0<=c -> (4*5^1925|pulseZ c-c) ->
  (4*5^1925|I base5-c).
Proof.
  intros C H. eapply diff_trans5;[|exact (pulse_fp5 1925 c 1200 ltac:(lia) C H)].
  unfold base5. apply (stable_center5 _ _ _ _ 1199);lia.
Qed.

Lemma small_lift5 c :
 (4*5^1925|I base5-c) -> (5^1051|c+8-Q0) ->
 (5^1051|I base5+8-Q0).
Proof.
  intros A B. eapply diff_trans5;[|exact B].
  replace (I base5+8-(c+8)) with (I base5-c) by ring.
  eapply p5_lower;[lia| |eapply Z.divide_trans;[apply Z.divide_factor_r|exact A]].
  lia.
Qed.
Lemma small_center5 (B:(5^1051|I base5+8-Q0)) k : (5^1051 | c5 k-Q0).
Proof.
  eapply diff_trans5;[|exact B].
  change (5^1051 | c5 k - (I (Nat.iter 1200 pulse 0%nat)+8)).
  replace (I (Nat.iter 1200 pulse 0%nat)+8) with (c5 0)
    by (unfold c5;rewrite Nat2Z.inj_add;reflexivity).
  exact (p5_lower 1051 1200 _ ltac:(lia) ltac:(lia) (stable5 0 k ltac:(lia))).
Qed.

Lemma K_small5 k : extended (k+2)%nat -> (5^1051|I base5+8-Q0) ->
 (5^1051 | I k+10-Q0).
Proof.
  intros A B. eapply diff_trans5;[|exact B].
  replace (I k+10-(I base5+8)) with (I (k+2)-I base5)
    by (rewrite Nat2Z.inj_add;change (I 2) with 2;ring).
  eapply p5_lower;[lia| |eapply Z.divide_trans;[apply Z.divide_factor_r|exact (pulse_stable_ext5 _ A)]].
  lia.
Qed.
