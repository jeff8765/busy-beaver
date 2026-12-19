(** Reduce any sufficiently deep raw power to two small residues. *)
From PairReturn Require Export PulseBase.
From Coq Require Import ZArith Lia Ring.
Set Default Goal Selector "!".
Open Scope Z_scope.
Local Notation I := Z.of_nat.
Local Opaque Nat.iter Nat.pow Z.pow.

Lemma congr_mul5 d a b x y : (d|a-b) -> (d|x-y) -> (d|a*x-b*y).
Proof.
  intros [u U] [v V]. exists (u*x + b*v).
  replace (a*x-b*y) with ((a-b)*x+b*(x-y)) by ring.
  rewrite U,V. ring.
Qed.
Lemma congr_pow5 d a b n : (d|a-b) -> (d|a^(I n)-b^(I n)).
Proof.
  intros H. induction n as [|n N].
  - rewrite Nat2Z.inj_0,!Z.pow_0_r. ring_simplify. apply Z.divide_0_r.
  - rewrite Nat2Z.inj_succ,!Z.pow_succ_r by lia. apply congr_mul5;assumption.
Qed.
Lemma join5 a m d b r u :
 (5^(a+960) | m-d) ->
 d = 5^a*b ->
 (5^960|b-u) -> 0<=a ->
 exists z, m+r = r+5^a*(u+5^960*z).
Proof.
  intros [t T] D [s S] A. exists (s+t).
  rewrite (Z.pow_add_r _ a 960) in T by lia.
  replace m with ((m-d)+d) by ring. rewrite T,D.
  replace b with ((b-u)+u) by ring. rewrite S. ring.
Qed.

Lemma reduce5 n k u r U rate :
 (k=2*n)%nat -> (480<=n)%nat ->
 (5^960 | I (4*u)-U) -> (5^960|I (slope 480)-rate) ->
 (5^960 |
 I (4*((slope 480)^(n-480)*u+5^(2*480+1)*r)) -
 U*rate^(I (n-480))).
Proof.
  intros E N D R.
  rewrite Nat2Z.inj_mul,Nat2Z.inj_add,!Nat2Z.inj_mul,!Nat2Z.inj_pow.
  rewrite Nat2Z.inj_mul in D.
  rewrite Z.mul_add_distr_l.
  rewrite Z.add_sub_swap.
  apply Z.divide_add_r.
  - rewrite (Z.mul_comm _ (I u)),Z.mul_assoc.
    apply congr_mul5;[exact D|apply congr_pow5,R].
  - change (I 5) with 5.
    apply Z.divide_mul_r,Z.divide_mul_l,p5_dvd;lia.
Qed.

Lemma expanded5 n u : (480<=n)%nat -> defect 480 base5 u ->
 exists r, I (Nat.iter (S n) pulse (base5+2)%nat) -
           I (Nat.iter (S n) pulse base5) =
 5^(I (2*n)+1)*I (4*(slope 480 ^ (n-480)*u+5^(2*480+1)*r)).
Proof.
  intros N D. destruct (linear_tail 480 (n-480) base5 u D) as [r R].
  replace (480+(n-480))%nat with n in R by lia.
  exists r. unfold defect in R. rewrite R,Nat2Z.inj_add.
  rewrite !Nat2Z.inj_mul. rewrite Nat2Z.inj_pow, Nat2Z.inj_add.
  rewrite Nat2Z.inj_mul. change (I 5) with 5. change (I 1) with 1. ring.
Qed.

Theorem defect5_lift U rate :
 (forall u, defect 480 base5 u -> (5^960 | I (4*u) - U)) ->
 (5^960 | I (slope 480) - rate) ->
 forall j v, (4<=j)%nat -> ginput v ->
 let k:=K j v in exists m:Z,
 I (GTwo.second (f j v)+2*j+4)=c5 k+
   5^(I k+1)*(U*rate^(I (k/2-480))+5^960*m).
Proof.
  intros C R j v J V. cbv zeta.
  pose proof (canonical5 j v J V) as T;cbv zeta in T.
  pose proof (pulse_lower5 _ (proj1 (stable_long j v J V))) as H.
  destruct (raw_pulse j v ltac:(lia) V) as [_ [E _]].
  apply Nat.even_spec in E. destruct E as [a E].
  pose proof (half (K j v)).
  set (k:=K j v) in *. set (n:=(k/2)%nat) in *.
  assert (Ek:(k=2*n)%nat) by (unfold n;lia).
  assert (N:(480<=n)%nat) by lia.
  destruct pulse_def_base5 as [u D].
  destruct (expanded5 n u N D) as [r B].
  rewrite <-Ek in B.
  destruct (join5 _ _ _ _ (c5 k) _ T B
              (reduce5 n k u r U rate Ek N (C u D) R) ltac:(lia)) as [w W].
  exists w. rewrite Z.sub_add in W. exact W.
Qed.
