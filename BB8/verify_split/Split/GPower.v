(** A period for powers of two modulo 2^560 * 15^i. We work with a
    slightly larger odd part than required so that each lifting step
    uses the same elementary argument, avoiding any primality oracle. *)
From Split Require Export GMod.
From Coq Require Export Lia PeanoNat.
Set Default Goal Selector "!".
Open Scope Z_scope.

Definition level15 (i:nat) : Z := 15^(Z.of_nat i).
Lemma level15_S : forall i, level15 (S i) = 15*level15 i.
Proof.
  intros i. unfold level15. rewrite Nat2Z.inj_succ,Z.pow_succ_r by lia. reflexivity.
Qed.
Lemma level15_pos : forall i, 0<level15 i.
Proof. intros i. apply Z.pow_pos_nonneg; lia. Qed.
Lemma level15_div : forall i j, (i<=j)%nat -> (level15 i | level15 j).
Proof.
  intros i j H. induction H as [|j H I].
  - apply Z.divide_refl.
  - rewrite level15_S. apply Z.divide_mul_r,I.
Qed.

(** First-order binomial expansion with a divisible remainder. *)
Lemma power_linear : forall x n,
    exists k, (1+x)^Z.of_nat n = 1+Z.of_nat n*x+x*x*k.
Proof.
  intros x n. induction n as [|n [k I]].
  - exists 0. rewrite Nat2Z.inj_0,Z.pow_0_r. ring.
  - exists (Z.of_nat n+k+x*k). rewrite Nat2Z.inj_succ,Z.pow_succ_r,I by lia.
    unfold Z.succ. ring.
Qed.
Lemma power_mod_one : forall a e d, 0<=e -> (d | a-1) -> (d | a^e-1).
Proof.
  intros a e d E [k H]. destruct (power_linear (k*d) (Z.to_nat e)) as [b I].
  rewrite Z2Nat.id in I by exact E. replace a with (1+k*d) by lia.
  rewrite I. exists (e*k+k*k*d*b). ring.
Qed.
Lemma lift15 : forall d a, (15 | d) -> (d | a-1) -> (15*d | a^15-1).
Proof.
  intros d a [u H] [k J]. destruct (power_linear (k*d) 15) as [b I].
  change (Z.of_nat 15) with 15 in I. replace a with (1+k*d) by lia.
  rewrite I. exists (k+k*k*u*b). rewrite H. ring.
Qed.
Lemma level15_period : forall i, (level15 (S i) | 2^(4*level15 i)-1).
Proof.
  induction i as [|i I].
  - exists 1. reflexivity.
  - replace (4*level15 (S i)) with (4*level15 i*15) by (rewrite level15_S;ring).
    rewrite Z.pow_mul_r by (pose proof (level15_pos i);lia).
    rewrite (level15_S (S i)). apply lift15; [|exact I].
    rewrite level15_S. exists (level15 i). ring.
Qed.

Lemma power_lift_ge : forall i x y, 560<=y -> y<=x ->
    (4*level15 i | x-y) ->
    (2^560 * level15 (S i) | 2^x - 2^y).
Proof.
  intros i x y H G [k K]. pose proof (level15_pos i) as P.
  assert (K0:0<=k).
  { apply (proj1 (Z.mul_nonneg_cancel_r k (4*level15 i) ltac:(lia))). lia. }
  pose proof (power_mod_one _ k _ K0 (level15_period i)) as [a T].
  assert (X0 : x=y+4*level15 i*k) by nia.
  assert (Y0 : 2^y=2^560*2^(y-560)).
  { rewrite <-Z.pow_add_r by lia. replace (560+(y-560)) with y by lia. reflexivity. }
  exists (2^(y-560)*a).
  rewrite X0,Z.pow_add_r,Z.pow_mul_r by nia.
  replace ((2^(4*level15 i))^k) with (1+a*level15 (S i)) by lia.
  rewrite Y0. ring.
Qed.
Theorem power_lift : forall i x y, 560<=x -> 560<=y ->
    (4*level15 i | x-y) ->
    (2^560 * level15 (S i) | 2^x - 2^y).
Proof.
  intros i x y H J K. destruct (Z_le_gt_dec y x) as [L|L].
  - apply power_lift_ge;assumption.
  - replace (2^x-2^y) with (-(2^y-2^x)) by ring.
    apply Z.divide_opp_r. apply power_lift_ge; [exact H|lia|].
    replace (y-x) with (-(x-y)) by ring. apply Z.divide_opp_r,K.
Qed.

(** Executable modular exponentiation. Only the fixed point check below
    needs to run it. Each multiplication is reduced modulo m immediately. *)
Fixpoint pow2mod (m:Z) (x:positive) : Z :=
  match x with
  | xH => 2 mod m
  | xO p => let t := pow2mod m p in t*t mod m
  | xI p => let t := pow2mod m p in 2*(t*t mod m) mod m
  end.
Lemma pow2mod_ok : forall m p, m<>0 -> pow2mod m p = 2^(Z.pos p) mod m.
Proof.
  intros m p H. induction p as [p I|p I|].
  - cbn [pow2mod]. rewrite I,<- Z.mul_mod by exact H.
    rewrite Z.mul_mod_idemp_r by exact H.
    replace (Z.pos p~1) with (1+(Z.pos p + Z.pos p)) by lia.
    rewrite Z.pow_add_r, Z.pow_add_r, Z.pow_1_r by lia. reflexivity.
  - cbn [pow2mod]. rewrite I,<- Z.mul_mod by exact H.
    replace (Z.pos p~0) with (Z.pos p + Z.pos p) by lia.
    rewrite Z.pow_add_r by lia. reflexivity.
  - reflexivity.
Qed.
