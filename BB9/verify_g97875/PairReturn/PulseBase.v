(** Five-adic calculation for the long G12 returns.
    No table-specific facts are needed below the stable-input theorem. *)
From G12 Require Export GResidue.
From GCert Require Export Frame.
From PairReturn Require Export Pulses.
From PairFour Require Export Stable.
From Coq Require Import ZArith Lia Ring.
Set Default Goal Selector "!".
Open Scope Z_scope.
Local Notation I := Z.of_nat.

Definition c5 (k:nat) := I (Nat.iter (k+1200) pulse 0%nat + 8).
Definition base5 := Nat.iter 1200 pulse 0%nat.
Definition pulseZ (x:Z) := 40 * 2^x - 8.

Lemma pulse_coerce x : I (pulse x) = pulseZ (I x).
Proof.
  pose proof (f_equal Z.of_nat (pulse_identity x)) as H.
  rewrite Nat2Z.inj_add,Nat2Z.inj_mul,Nat2Z.inj_pow in H.
  unfold pulseZ. lia.
Qed.

Lemma p5_dvd i j : 0<=i -> i<=j -> (5^i|5^j).
Proof.
  intros A B. exists (5^(j-i)). rewrite <-Z.pow_add_r by lia. f_equal;lia.
Qed.
Lemma p5_lower i j x : 0<=i -> i<=j -> (5^j|x) -> (5^i|x).
Proof. intros A B H. exact (Z.divide_trans _ _ _ (p5_dvd i j A B) H). Qed.

Lemma stable_center5 n m x y a p :
 (S a<=n)%nat -> (S a<=m)%nat -> 0<=p -> p<=2*I a ->
 (4*5^p| I (Nat.iter n pulse x)-I (Nat.iter m pulse y)).
Proof.
  intros N M P L.
  destruct (pulse_center a n x N) as [b B].
  destruct (pulse_center a m y M) as [c C].
  rewrite B,C,!Nat2Z.inj_add,!Nat2Z.inj_mul,Nat2Z.inj_pow,Nat2Z.inj_mul.
  change (I 2) with 2. change (I 5) with 5. change (I 4) with 4.
  destruct (p5_dvd p (2*I a) P L) as [d D].
  rewrite D. exists (d*(I b-I c)). ring.
Qed.

Theorem stable5 k l : (k<=l)%nat -> (5^(I k+1200) | c5 l-c5 k).
Proof.
  intros L. unfold c5. rewrite !Nat2Z.inj_add.
  replace (I (Nat.iter (l+1200) pulse 0%nat)+I 8 -
           (I (Nat.iter (k+1200) pulse 0%nat)+I 8))
    with (I (Nat.iter (l+1200) pulse 0%nat)-I (Nat.iter (k+1200) pulse 0%nat)) by ring.
  eapply Z.divide_trans;[apply Z.divide_factor_r|].
  apply (stable_center5 _ _ _ _ (k+1199)%nat);lia.
Qed.

Lemma pulse_stable_ext5 x :
  extended x -> (4*5^1925 | I x-I base5).
Proof.
  intros [a [m [A [M E]]]]. rewrite E. unfold base5.
  apply (stable_center5 _ _ _ _ 1199); lia.
Qed.
Lemma pulse_lower5 x : extended x -> (960<=x-2)%nat.
Proof.
  intros [a [m [A [M E]]]]. pose proof (pulse_iters m a A);lia.
Qed.

Lemma lifted_contract5 n a p b :
 exists c, (Nat.iter n pulse (a+4*5^p*b)%nat =
             Nat.iter n pulse a + 4*5^(p+2*n)*c)%nat.
Proof.
  induction n as [|n [z Zz]].
  - exists b. rewrite Nat.add_0_r. reflexivity.
  - rewrite !Nat.iter_succ,Zz.
    replace (p+2*S n)%nat with (p+2*n+2)%nat by lia.
    apply pulse_contract.
Qed.

Lemma pulse_def_base5 :
 exists u, defect 480 base5 u.
Proof.
  destruct (pulse_defect 480 base5) as [b B].
  - unfold base5. rewrite Nat.iter_succ. apply pulse_four.
  - exists (5*b+1)%nat;exact B.
Qed.

(** In a producer the exact power and the canonical 1200-pulse input
    agree even after division by 5^(K+1). *)
Local Opaque Nat.iter Nat.pow.
Lemma canonical5 j v :
 (4<=j)%nat -> ginput v ->
 let k:=K j v in
 (5^(I k+1+960) |
   I (GTwo.second (f j v)+2*j+4)-c5 k -
   (I (Nat.iter (S (k/2)) pulse (base5+2)%nat) -
    I (Nat.iter (S (k/2)) pulse base5))).
Proof.
  intros J V. cbv zeta.
  destruct (raw_pulse j v ltac:(lia) V) as [Y0 [E H]].
  destruct (stable_long j v J V) as [_ [x [m [_ [M F]]]]].
  apply Nat.even_spec in E. destruct E as [k E].
  pose proof (half (K j v)).
  rewrite H, <-pulse_identity, <-Nat.iter_succ.
  destruct (pulse_center 1199 m x M) as [b B].
  fold base5 in B.
  replace (2*1199)%nat with 2398%nat in B by reflexivity.
  assert (YY: (Y j v=base5+2+4*5^2398*b)%nat).
  { pose proof (Nat.sub_add 2 (Y j v) Y0) as YS. rewrite <-YS at 1.
    rewrite F,B. apply Nat.add_shuffle0. }
  rewrite YY.
  destruct (lifted_contract5 (S (K j v/2)) (base5+2)%nat 2398 b) as [d D].
  rewrite D. unfold c5.
  rewrite !Nat2Z.inj_add.
  set (p:=(2398+2*S (K j v/2))%nat).
  set (a:=I (Nat.iter (S (K j v / 2)) pulse (base5+2)%nat)).
  set (w:=I (Nat.iter (S (K j v / 2)) pulse base5)).
  set (z:=I (Nat.iter (K j v+1200) pulse 0%nat)).
  replace (a+I (4*5^p*d)+I 8-(z+I 8)-(a-w)) with (I (4*5^p*d)+(w-z)) by ring.
  apply Z.divide_add_r.
  - rewrite !Nat2Z.inj_mul,Nat2Z.inj_pow. change (I 5) with 5.
    apply Z.divide_mul_l,Z.divide_mul_r,p5_dvd. all:unfold p;lia.
  - unfold w,z. unfold base5. rewrite <-Nat.iter_add.
    eapply Z.divide_trans;[apply Z.divide_factor_r|].
    apply (stable_center5 _ _ _ _ (K j v/2+1199)%nat);lia.
Qed.
