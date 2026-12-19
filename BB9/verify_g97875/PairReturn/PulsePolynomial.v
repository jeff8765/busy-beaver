(** Normalized iteration of the defect, with no large exponent depending on
    the producer. Step t has scale 4*5^(2t+1). *)
From Coq Require Import ZArith Lia Ring.
From PairReturn Require Export PulseLift PowerExpansion WordPower.
Set Default Goal Selector "!".
Open Scope Z_scope.
Local Arguments Nat.iter n {A} f x.
Local Notation I := Z.of_nat.
Local Opaque Nat.iter Nat.pow Z.pow deriv base5.

Definition D5 (t:nat) := I (deriv (2*t+1)).
Definition F5 (t:nat) := 2*2^(I (Nat.iter (S t) pulse base5)).
Definition Z5 (t:nat) := 5^(2*I t+2)*D5 t.

Lemma D5_pos t : 0<D5 t.
Proof.
  unfold D5. destruct (deriv_one (2*t+1)) as [x X].
  rewrite X,Nat2Z.inj_add,Nat2Z.inj_mul. pose proof (Nat2Z.is_nonneg x). lia.
Qed.
Lemma power_deriv5 k : 16^(5^(I k))=1+5^(I k+1)*I (deriv k).
Proof.
  pose proof (f_equal Z.of_nat (deriv_pow k)) as H.
  rewrite !Nat2Z.inj_pow,Nat2Z.inj_add,!Nat2Z.inj_mul,Nat2Z.inj_pow in H.
  change (I 16) with 16 in H. change (I 5) with 5 in H. change (I 1) with 1 in H.
  rewrite H,Z.pow_add_r,Z.pow_1_r by lia. ring.
Qed.
Lemma power_deriv5_scaled t u :
 2^(4*5^(2*I t+1)*I u) = (1+Z5 t)^(I u).
Proof.
  rewrite !Z.pow_mul_r by (try lia;
    pose proof (Z.pow_pos_nonneg 5 (2*I t+1) ltac:(lia) ltac:(lia));lia).
  change (2^4) with 16.
  replace (2*I t+1) with (I (2*t+1)) by lia.
  rewrite power_deriv5. unfold Z5,D5.
  replace (I (2*t+1)+1) with (2*I t+2) by lia. reflexivity.
Qed.
Lemma defect_Z5 t u : defect t base5 u ->
 I (Nat.iter (S t) pulse (base5+2)%nat)=
 I (Nat.iter (S t) pulse base5)+4*5^(2*I t+1)*I u.
Proof.
  unfold defect. intros H. rewrite H,Nat2Z.inj_add,!Nat2Z.inj_mul,Nat2Z.inj_pow.
  replace (I (2*t+1)) with (2*I t+1) by lia. reflexivity.
Qed.
Lemma defect_exact5 t u v : defect t base5 u -> defect (S t) base5 v ->
 4*5^(2*I t+1+2)*I v =
 40*2^(I (Nat.iter (S t) pulse base5))*((1+Z5 t)^(I u)-1).
Proof.
  intros D E. pose proof (defect_Z5 _ _ E) as H.
  rewrite (Nat.iter_succ (S t)),(Nat.iter_succ (S t)),!pulse_coerce,(defect_Z5 _ _ D) in H.
  replace (2*I (S t)+1) with (2*I t+1+2) in H by lia.
  set (x:=I (Nat.iter (S t) pulse base5)) in *.
  unfold pulseZ in H.
  rewrite (Z.pow_add_r 2 x _),power_deriv5_scaled in H by
     (unfold x;pose proof (Z.pow_pos_nonneg 5 (2*I t+1) ltac:(lia) ltac:(lia));nia).
  rewrite Z.mul_sub_distr_l. lia.
Qed.

Lemma polynomial5 t u v r :
  (960<=(2*t+2)*r)%nat -> defect t base5 u -> defect (S t) base5 v ->
  (precision5|I v - F5 t*D5 t*partial5 u (Z5 t) r).
Proof.
  intros R D E. unfold F5,Z5.
  replace (2*I t+2) with (2*I t+1+1) by ring.
  apply norm_polynomial5.
  - lia.
  - nia.
  - apply Z.pow_pos_nonneg;lia.
  - apply D5_pos.
  - replace (2*I t+1+1) with (2*I t+2) by ring.
    exact (defect_exact5 _ _ _ D E).
Qed.

Definition nextD5 (m d:Z) :=
 let s:=m*d in d+d*s*(10+s*(50+s*(125+s*125))).
Lemma nextD5_ok n : nextD5 (5^I n) (I (deriv n))=I (deriv (S n)).
Proof.
  change (nextD5 (5^I n) (I (deriv n))=I (deriv n+5*lift (5^n) (deriv n))).
  unfold nextD5,lift.
  repeat first [rewrite Nat2Z.inj_add|rewrite Nat2Z.inj_mul|rewrite Nat2Z.inj_pow].
  change (I 2) with 2. change (I 3) with 3. change (I 4) with 4.
  change (I 5) with 5. change (I 10) with 10. change (I 25) with 25.
  ring.
Qed.

Lemma jump_deriv5 t :
 let m:=5^(2*I t+1) in
 nextD5 (5*m) (nextD5 m (D5 t))=D5 (S t).
Proof.
  cbv zeta. unfold D5.
  replace (2*I t+1) with (I (2*t+1)) by lia.
  rewrite nextD5_ok.
  replace (5*5^I (2*t+1)) with (5^I (S (2*t+1))) by
    (rewrite Nat2Z.inj_succ,Z.pow_succ_r by lia;reflexivity).
  rewrite nextD5_ok. replace (S (S (2*t+1))) with (2*S t+1)%nat by lia.
  reflexivity.
Qed.
Lemma slope_diff5 t : (5^I (2*t+1) | I (slope t)-F5 t*D5 t).
Proof.
  destruct (slope_constant t t base5 ltac:(lia)) as [x X].
  apply (f_equal Z.of_nat) in X.
  rewrite Nat2Z.inj_add,!Nat2Z.inj_mul,!Nat2Z.inj_pow in X.
  change (I 2) with 2 in X. change (I 5) with 5 in X.
  exists (- I x). unfold F5,D5. rewrite X. ring.
Qed.
Lemma slope5 : (precision5 | I (slope 480)-F5 480*D5 480).
Proof. apply (p5_lower 960 961);[lia|lia|exact (slope_diff5 480)]. Qed.
