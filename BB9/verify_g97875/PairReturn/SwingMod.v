(** Reduction of exponents for an arbitrary unit modulo 5.  We certify
    the elementary fourth-power test separately for each unit. *)
From PairReturn Require Export PulseCong.
From Coq Require Import ZArith Lia Ring.
Open Scope Z_scope.
Set Default Goal Selector "!".
Local Notation I := Z.of_nat.
Local Opaque Z.pow Nat.iter.

Lemma lift_fifth t x : (5*t|x-1) -> (5*(5*t)|x^5-1).
Proof.
  intros [a H]. exists (a*(1+2*(5*t*a)+2*(5*t*a)^2+(5*t*a)^3+125*(t*a)^4)).
  replace x with (1+5*t*a) by nia. ring.
Qed.
Lemma swing_fourth b n : (5|b^4-1) -> (5*5^I n | b^(4*5^I n)-1).
Proof.
  intro C0. induction n as [|n IH].
  - rewrite Nat2Z.inj_0,Z.pow_0_r,!Z.mul_1_r. exact C0.
  - rewrite Nat2Z.inj_succ,Z.pow_succ_r by lia.
    replace (4*(5*5^I n)) with ((4*5^I n)*5) by ring.
    rewrite Z.pow_mul_r by (pose proof (Z.pow_pos_nonneg 5 (I n) ltac:(lia) ltac:(lia));lia).
    apply lift_fifth,IH.
Qed.

Lemma swing_copies d u z : (d|u-1) -> 0<=z -> (d|u^z-1).
Proof.
  intros H Z0. rewrite <- (Z2Nat.id _ Z0).
  generalize (Z.to_nat z). intro n. induction n as [|n IH].
  - rewrite Nat2Z.inj_0,Z.pow_0_r,Z.sub_diag. apply Z.divide_0_r.
  - rewrite Nat2Z.inj_succ,Z.pow_succ_r by lia.
    replace (u*u^I n-1) with (u*(u^I n-1)+(u-1)) by ring.
    apply Z.divide_add_r;[apply Z.divide_mul_r|];assumption.
Qed.
Lemma swing_larger d b x y m :
  0<m -> 0<=y -> y<=x -> (d|b^m-1) -> (m|x-y) -> (d|b^x-b^y).
Proof.
  intros M Y E H [c G].
  assert (C0 : 0<=c) by nia.
  replace x with (y+m*c) by nia.
  rewrite Z.pow_add_r,Z.pow_mul_r by nia.
  replace (b^y*(b^m)^c-b^y) with (b^y*((b^m)^c-1)) by ring.
  apply Z.divide_mul_r,swing_copies;assumption.
Qed.
Definition period5 := 4*5^960.
Lemma swing_diff b x y :
    (5|b^4-1) -> 0<=x -> 0<=y -> (period5|x-y) -> (5^960|b^x-b^y).
Proof.
  intros U X Y D0.
  pose proof (swing_fourth b 960 U) as G.
  change (5*5^960|b^period5-1) in G.
  assert (R : (5^960|b^period5-1)).
  { eapply Z.divide_trans;[|exact G]. apply Z.divide_factor_r. }
  assert (M : 0<period5).
  { unfold period5. apply Z.mul_pos_pos;[lia|apply Z.pow_pos_nonneg;lia]. }
  destruct (Z_le_dec y x).
  - exact (swing_larger _ _ _ _ _ M Y l R D0).
  - apply diff_sym5. exact (swing_larger _ _ y x _ M X ltac:(lia) R (diff_sym5 _ _ _ D0)).
Qed.


From PairReturn Require Import PulseFixed.
(** For three or more pulses, the outer exponent is 152 modulo 330.
    Hence a single odd modulus works for both losses, 44 and 67. *)
Lemma third_residue k : extended (k+2)%nat -> (737|I k-293).
Proof.
  intros [a [m [A [M E]]]].
  destruct m as [|[|[|n]]];try lia.
  rewrite !Nat.iter_succ in E.
  pose proof (f_equal Z.of_nat E) as H.
  rewrite Nat2Z.inj_add,!pulse_coerce in H.
  set (x:=I (Nat.iter n pulse a)) in *.
  assert (X:0<=x) by (unfold x;lia).
  pose proof (Z.pow_pos_nonneg 2 x ltac:(lia) X) as T.
  set (y:=4*2^x-1).
  assert (Y:0<=y) by (unfold y;lia).
  assert (E1:pulseZ x=2+10*y) by (unfold pulseZ,y;ring).
  assert (A0:(33|1024-1)) by (exists 31;ring).
  destruct (power_mod_one _ _ _ Y A0) as [u U].
  assert (B:0<=u).
  { pose proof (Z.pow_pos_nonneg 1024 y ltac:(lia) Y). lia. }
  assert (E2:pulseZ (pulseZ x)=152+330*(16*u)).
  { rewrite E1. unfold pulseZ. rewrite Z.pow_add_r,Z.pow_mul_r by lia.
    replace (2^2) with 4 by (vm_compute;reflexivity).
    replace (2^10) with 1024 by (vm_compute;reflexivity). lia. }
  rewrite E2 in H. unfold pulseZ in H.
  rewrite Z.pow_add_r, (Z.pow_mul_r 2 330) in H by lia.
  assert (C:(737|2^330-1)).
  { apply Z.mod_divide;[lia|vm_compute;reflexivity]. }
  assert (U16:0<=16*u) by lia.
  destruct (power_mod_one _ _ _ U16 C) as [p P].
  assert (D:(737|40*2^152-10-293)).
  { apply Z.mod_divide;[lia|vm_compute;reflexivity]. }
  destruct D as [d D]. exists (d+40*2^152*p).
  change (I 2) with 2 in H.
  replace (I k-293) with (40*2^152-10-293+40*2^152*((2^330)^(16*u)-1)) by nia.
  rewrite D,P. ring.
Qed.

(** One representative of all three simultaneous residues of K. *)
Definition repK := Q0-10+540*32*5^1051.
Definition modK := 32*737*5^1051.
Lemma repK_low : (32|repK+10) /\ (737|repK-293).
Proof.
  split;apply Z.mod_divide;try lia;vm_compute;reflexivity.
Qed.
Lemma coprimeK : Z.gcd 737 32=1 /\ Z.gcd (5^1051) (32*737)=1.
Proof. vm_compute. split;reflexivity. Qed.
Local Opaque Q0 period5.
Lemma joinK a b x : Z.gcd b a=1 -> (a|x) -> (b|x) -> (a*b|x).
Proof.
  intros G [z E0] H. rewrite E0,Z.mul_comm in H.
  destruct (Z.gauss _ _ _ H G) as [d D]. exists d. rewrite E0,D. ring.
Qed.
Lemma classK k :
  (5^1051|k+10-Q0) -> (32|k+10) -> (737|k-293) -> (modK|k-repK).
Proof.
  intros F0 A0 B0. destruct repK_low as [RA RB]. destruct coprimeK as [G0 G1].
  apply joinK; [exact G1| |].
  - apply joinK; [exact G0| |].
    + replace (k-repK) with ((k+10)-(repK+10)) by ring. apply Z.divide_sub_r;assumption.
    + replace (k-repK) with ((k-293)-(repK-293)) by ring. apply Z.divide_sub_r;assumption.
  - replace (k-repK) with ((k+10-Q0)-540*32*5^1051) by (unfold repK;ring).
    apply Z.divide_sub_r; [assumption|apply Z.divide_factor_r].
Qed.

(** Apply an exponent reduction under the common class, first for the
    rate exponent and then for each of the three loss factors. *)
Local Opaque repK modK.
Lemma reduceK k a c : (modK|k-repK) -> (a*period5|modK) ->
  (a*period5|repK-c) -> (a*period5|k-c).
Proof.
  intros H M G. eapply diff_trans5;[|exact G]. eapply Z.divide_trans;[exact M|exact H].
Qed.
Lemma small_floor k : (100000<=k)%nat -> (1000<=k)%nat.
Proof.
  intro H. eapply Nat.le_trans;[|exact H]. apply Nat.leb_le. vm_compute. reflexivity.
Qed.
Lemma rateK k z : (1000<=k)%nat -> (modK|I k-repK) ->
  (2*period5|modK) -> (2*period5|repK-2*(z+480)) ->
  (period5|I (k/2-480)%nat-z).
Proof.
  intros H R M J. destruct (reduceK _ _ _ R M J) as [d D].
  exists d. rewrite Nat2Z.inj_sub,Nat2Z.inj_div by (apply Nat.div_le_lower_bound;lia).
  change (I 2) with 2. change (I 480) with 480.
  assert (E : I k=(z+480+d*period5)*2) by nia.
  rewrite E,Z.div_mul by lia. ring.
Qed.
Lemma lengthK k L off z : (1000<=k)%nat ->
   (0<L<=82)%nat -> (off<=322)%nat -> (modK|I k-repK) ->
   (I L*period5|modK) -> (I L*period5|repK-(I L*(z+1)+I off)) ->
   exists n, k=(L*n+off)%nat /\ (2<=n)%nat /\ (period5|I (n-1)%nat-z).
Proof.
  intros H A0 B0 R M J. destruct (reduceK _ _ _ R M J) as [d D].
  set (x:=z+1+d*period5).
  assert (E0 : I k=I L*x+I off) by (unfold x;nia).
  assert (X : 2<=x) by nia. exists (Z.to_nat x).
  split.
  - apply Nat2Z.inj. rewrite Nat2Z.inj_add,Nat2Z.inj_mul,Z2Nat.id by lia. exact E0.
  - split; [lia|]. exists d. rewrite Nat2Z.inj_sub,Z2Nat.id by lia.
    change (I 1) with 1. unfold x. ring.
Qed.
