(** The decisive scalar in the rank-one return.
    The checker supplies integer equations multiplied by swingM.  This
    file proves how their precision changes over an arbitrary number of
    returns, including the last incoming value at the switch. *)
From PairReturn Require Export PulseCong Growth.
From Coq Require Import ZArith Lia Ring.
Open Scope Z_scope.
Set Default Goal Selector "!".
Local Notation I := Z.of_nat.

Definition swingC : Z := 2^1803 * 3^351.
Definition swingM : Z := swingC * 5^1051.
Record swing (L off eta:nat) (Lam F Back:Z) : Prop := Swing {
  swing_run : forall j v, (5<=j)%nat -> ginput v -> (100000<=K j v)%nat ->
    let k := K j v in let H := 5^(I k+4000) in
    exists (n:nat) (P:nat->Z->Prop),
      k = (L*n+off)%nat /\ (2<=n)%nat /\
      (forall Y, (H|swingM*Y-F*(I (raw j v)-c5 (k+5000)%nat)) -> P 0%nat Y) /\
      (forall i Y T, (i<n)%nat -> P i Y -> (H|swingM*T-Lam*Y) -> P (S i) T) /\
      (forall i Y, (S i<n)%nat -> P i Y -> (5^(I eta+2*I L)|Y)) /\
      (forall Y, P (n-1)%nat Y -> (5^(I eta+I L+960)|Y-Back))
}.

Lemma swing_coprime : Z.gcd 5 swingC=1.
Proof. vm_compute. reflexivity. Qed.
Local Opaque swingC Z.pow Nat.iter.

Lemma swing_cancel n x : (5^I n|swingC*x) -> (5^I n|x).
Proof.
  revert x. induction n as [|n IH]; intros x H.
  - rewrite Nat2Z.inj_0,Z.pow_0_r. apply Z.divide_1_l.
  - rewrite Nat2Z.inj_succ,Z.pow_succ_r in H by lia.
    assert (U : (5|swingC*x)) by (eapply Z.divide_trans;[|exact H];apply Z.divide_factor_l).
    destruct (Z.gauss _ _ _ U swing_coprime) as [d E0]. subst x.
    destruct H as [z G]. assert (J : (5^I n|swingC*d)).
    { exists z. apply (proj1 (Z.mul_cancel_l _ _ 5 ltac:(lia))).
      replace (5*(swingC*d)) with (swingC*(d*5)) by ring. rewrite G. ring. }
    destruct (IH d J) as [a E0]. rewrite Nat2Z.inj_succ,Z.pow_succ_r by lia.
    exists a. rewrite E0. ring.
Qed.
Lemma swing_drop h x : 0<=h -> (5^(h+1051)|swingM*x) -> (5^h|x).
Proof.
  intros H [d G]. rewrite Z.pow_add_r in G by lia.
  rewrite <- (Z2Nat.id h H). apply swing_cancel.
  rewrite Z2Nat.id by lia. exists d.
  apply (proj1 (Z.mul_cancel_l _ _ (5^1051) ltac:(apply Z.pow_nonzero;lia))).
  replace (5^1051*(swingC*x)) with (swingM*x) by (unfold swingM;ring).
  rewrite G. ring.
Qed.

Definition swing_scale (loss f a:Z) := (5^(1051+960) | f*5^loss-swingM*a).
Definition near5 (h x b:Z) := (5^(h+960) | x-5^h*b).

Lemma swing_step k h loss f a x b y :
  0<=h -> 0<=loss -> h<=k+1 ->
  swing_scale loss f a ->
  near5 (h+loss) x b ->
  (5^(k+4000)|swingM*y-f*x) ->
  near5 h y (a*b).
Proof.
  intros H L U [c E0] [d E1] E2. unfold near5.
  apply swing_drop; [lia|].
  rewrite (Z.pow_add_r 5 (h+loss) 960), (Z.pow_add_r 5 h loss) in E1 by lia.
  assert (J : x=5^h*5^loss*(b+d*5^960)).
  { replace x with ((x-5^h*5^loss*b)+5^h*5^loss*b) at 1 by ring.
    rewrite E1. ring. }
  replace (swingM*(y-5^h*(a*b))) with
    ((swingM*y-f*x)+5^h*((f*5^loss-swingM*a)*(b+d*5^960)+swingM*a*d*5^960))
    by (rewrite J;ring).
  apply Z.divide_add_r.
  - eapply p5_lower; [lia| |exact E2]. lia.
  - exists (c*(b+d*5^960)+swingC*a*d).
    rewrite E0. rewrite !Z.pow_add_r by lia. unfold swingM. ring.
Qed.

Lemma swing_near h x a b : 0<=h -> near5 h x a -> (5^960|a-b) -> near5 h x b.
Proof.
  intros H [c E0] [d E1]. unfold near5. exists (c+d).
  replace (x-5^h*b) with ((x-5^h*a)+5^h*(a-b)) by ring.
  rewrite E0,E1,Z.pow_add_r by lia. ring.
Qed.
