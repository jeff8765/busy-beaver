(** Integral binomial expansion. The order r can be tiny when s carries
    many factors of five. No division by a non-unit is used at run time. *)
From Coq Require Import ZArith Ring Lia.
Set Default Goal Selector "!".
Open Scope Z_scope.
Local Notation I := Z.of_nat.

Fixpoint choose5 (n k:nat) : Z :=
 match k with
 | O => 1
 | S j =>
   match n with
   | O => 0
   | S m => choose5 m (S j)+choose5 m j
   end
 end.
Lemma choose0_5 n : choose5 n 0=1.
Proof. destruct n;reflexivity. Qed.
Lemma choose1_5 n : choose5 n 1=I n.
Proof.
  induction n as [|n H];[reflexivity|].
  change (choose5 n 1+choose5 n 0=I (S n)).
  rewrite H,choose0_5,Nat2Z.inj_succ. lia.
Qed.
Lemma choose5_step n k :
 I (S k)*choose5 n (S k)=(I n-I k)*choose5 n k.
Proof.
  revert k. induction n as [|n IH];intros [|k].
  - reflexivity.
  - change (I (S (S k))*0=(I 0-I (S k))*0). ring.
  - rewrite choose0_5,choose1_5. change (I 1) with 1. change (I 0) with 0. ring.
  - change (I (S (S k))*(choose5 n (S (S k))+choose5 n (S k)) =
             (I (S n)-I (S k))*(choose5 n (S k)+choose5 n k)).
    pose proof (IH k) as A. pose proof (IH (S k)) as B.
    rewrite !Nat2Z.inj_succ in *. unfold Z.succ in *. nia.
Qed.

Definition powerTerm (n:nat) (s:Z) (j:nat) := choose5 n (S j)*s^(I j).
Fixpoint partial5 (n:nat) (s:Z) (r:nat) : Z :=
 match r with O => 0 | S j=>partial5 n s j + powerTerm n s j end.
Lemma partial_succ n s r :
 partial5 (S n) s r=1+partial5 n s r + s*partial5 n s r - choose5 n r*s^(I r).
Proof.
  induction r as [|r H].
  - cbn [partial5]. rewrite choose0_5,Nat2Z.inj_0,Z.pow_0_r. ring.
  - cbn [partial5]. rewrite H. unfold powerTerm.
    change (choose5 (S n) (S r)) with (choose5 n (S r)+choose5 n r).
    rewrite Nat2Z.inj_succ,Z.pow_succ_r by lia. ring.
Qed.
Lemma truncated5 n s r :
 exists z, (1+s)^(I n) = 1+s*(partial5 n s r+s^(I r)*z).
Proof.
  induction n as [|n [z Z0]].
  - exists 0. rewrite Nat2Z.inj_0,Z.pow_0_r.
    assert (A:partial5 0 s r=0).
    { induction r as [|r H];[reflexivity|].
      cbn [partial5]. rewrite H. unfold powerTerm.
      change (choose5 0 (S r)) with 0. ring. }
    rewrite A;ring.
  - exists (choose5 n r+(1+s)*z).
    rewrite Nat2Z.inj_succ,Z.pow_succ_r,Z0,partial_succ by lia. ring.
Qed.
Lemma step_term5 n s j :
 I (S (S j))*powerTerm n s (S j) =
 (I n-I (S j))*s*powerTerm n s j.
Proof.
  unfold powerTerm. rewrite Z.mul_assoc,choose5_step.
  rewrite (Nat2Z.inj_succ j),Z.pow_succ_r by lia. ring.
Qed.
Lemma term0_5 n s : powerTerm n s 0=I n.
Proof. unfold powerTerm. rewrite choose1_5,Nat2Z.inj_0,Z.pow_0_r;ring. Qed.

Definition precision5 : Z := 5^960.
Local Opaque Z.pow.
Lemma norm_polynomial5 n k d t r u :
 0<=k -> 960 <= (k+1)*I r ->
 0<t -> 0<d ->
 4*5^(k+2)*u=40*t*((1+5^(k+1)*d)^(I n)-1) ->
 (precision5|u-2*t*d*partial5 n (5^(k+1)*d) r).
Proof.
  intros K P T D U.
  set (s:=5^(k+1)*d) in *.
  destruct (truncated5 n s r) as [z Z0].
  rewrite Z0 in U.
  assert (V:u=2*t*d*(partial5 n s r+s^(I r)*z)).
  { apply Z.mul_reg_l with (p:=4*5^(k+2)).
    - pose proof (Z.pow_pos_nonneg 5 (k+2) ltac:(lia) ltac:(lia));lia.
    - rewrite U. unfold s.
      replace (5^(k+2)) with (5^(k+1)*5) by
        (rewrite Z.mul_comm,<-Z.pow_succ_r by lia;f_equal;lia).
      ring. }
  rewrite V.
  exists (2*t*d*5^((k+1)*I r-960)*d^(I r)*z).
  assert (H:s^(I r)=5^((k+1)*I r-960)*5^960*d^(I r)).
  { unfold s. rewrite Z.pow_mul_l,<-Z.pow_mul_r,<-Z.pow_add_r by lia.
    replace ((k+1)*I r-960+960) with ((k+1)*I r) by lia. reflexivity. }
  rewrite H. unfold precision5. ring.
Qed.

(** Each denominator j+2 is at most 240. The supplied coefficients a
    satisfy (j+2)a = 125 (1 + c 5^960). *)
Lemma next_term5 n q j a :
 (precision5*125 | I (S (S j))*a-125) ->
 (precision5|powerTerm n (125*q) (S j)-
    (I n-I (S j))*q*a*powerTerm n (125*q) j).
Proof.
  intros [c C].
  pose proof (step_term5 n (125*q) j) as H.
  exists (- c*powerTerm n (125*q) (S j)).
  apply Z.mul_reg_l with (p:=125);[lia|].
  replace (125*(powerTerm n (125*q) (S j)-
       (I n-I (S j))*q*a*powerTerm n (125*q) j)) with
    (125*powerTerm n (125*q) (S j)-
       a*((I n-I (S j))*(125*q)*powerTerm n (125*q) j)) by ring.
  rewrite <-H.
  replace (125*powerTerm n (125*q) (S j)-a*(I (S (S j))*powerTerm n (125*q) (S j)))
    with (- (I (S (S j))*a-125)*powerTerm n (125*q) (S j)) by ring.
  rewrite C;ring.
Qed.
