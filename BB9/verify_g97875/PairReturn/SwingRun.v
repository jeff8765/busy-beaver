(** Application of the scalar precision rule to a block of returns.
    The same affine coefficient is used at every ordinary return. *)
From PairReturn Require Export Swing.
From Coq Require Import ZArith Lia Ring.
Open Scope Z_scope.
Set Default Goal Selector "!".
Local Notation I := Z.of_nat.
Local Opaque Z.pow Nat.iter swingM.

Definition swing_inputs (L off:nat) (b r out:Z) :=
  forall j v, (5<=j)%nat -> ginput v -> (100000<=K j v)%nat ->
    let k := K j v in exists n, k=(L*n+off)%nat /\ (2<=n)%nat /\
      near5 (I k+1) (I(raw j v)-c5 (k+5000)%nat) r /\
      (5^960|b^I (n-1)%nat-out).

Definition budget5 (L eta n i:nat) := I eta+I L*(I n-I i).
Lemma budget5_ok L off eta k n d i :
    k=(L*n+off)%nat -> I off+1=I eta+d -> 0<=d ->
    (i<=n)%nat -> 0<=budget5 L eta n i<=I k+1.
Proof.
  intros E J H U. unfold budget5. subst k.
  rewrite Nat2Z.inj_add,Nat2Z.inj_mul. nia.
Qed.
Lemma budget5_next L eta n i :
    budget5 L eta n i = budget5 L eta n (S i)+I L.
Proof. unfold budget5. rewrite Nat2Z.inj_succ. ring. Qed.
Lemma budget5_before L eta n i :
    (S i<n)%nat -> I eta+2*I L<=budget5 L eta n i.
Proof. intro H. unfold budget5. nia. Qed.
Lemma budget5_last L eta n :
    (2<=n)%nat -> budget5 L eta n (n-1) = I eta+I L.
Proof.
  intro H. unfold budget5. rewrite Nat2Z.inj_sub by lia.
  change (I 1) with 1. ring.
Qed.
Lemma near5_high h x a p :
    0<=p -> p<=h -> near5 h x a -> (5^p | x).
Proof.
  intros P0 H W. eapply p5_lower; [exact P0|exact H|].
  replace x with ((x-5^h*a)+5^h*a) by ring.
  apply Z.divide_add_r; [eapply p5_lower;[lia| |exact W];lia|apply Z.divide_factor_l].
Qed.

Theorem swing_build L off eta Lam F Back d a b r out :
    0<=d -> I off+1=I eta+d ->
    swing_scale d F a -> swing_scale (I L) Lam b ->
    (5^(I eta+I L+960) | 5^(I eta+I L)*(out*(a*r))-Back) ->
    swing_inputs L off b r out ->
    swing L off eta Lam F Back.
Proof.
  intros D0 O0 F0 B0 LAST U0. constructor.
  intros j v J V G. cbn zeta.
  destruct (U0 j v J V G) as (n & E & N0 & W & B1).
  set (k:=K j v) in *.
  exists n, (fun i y=>near5 (budget5 L eta n i) y (b^I i*(a*r))).
  split; [exact E|]. split; [exact N0|].
  assert (H : forall i, (i<=n)%nat -> 0<=budget5 L eta n i<=I k+1).
  { intros i LE. exact (budget5_ok L off eta k n d i E O0 D0 LE). }
  split.
  - intros Y R0. rewrite Nat2Z.inj_0,Z.pow_0_r,Z.mul_1_l.
    destruct (H 0%nat ltac:(lia)) as [H0 H1].
    eapply swing_step; [exact H0|exact D0|exact H1|exact F0| |exact R0].
    assert (A : budget5 L eta n 0+d=I k+1).
    { unfold budget5. rewrite E,Nat2Z.inj_0,Nat2Z.inj_add,Nat2Z.inj_mul. lia. }
    rewrite A. exact W.
  - split.
    + intros i Y T I0 P0 R0. rewrite Nat2Z.inj_succ,Z.pow_succ_r by lia.
      rewrite <-Z.mul_assoc.
      destruct (H (S i) ltac:(lia)) as [H0 H1].
      eapply swing_step; [exact H0| |exact H1|exact B0| |exact R0].
      * lia.
      * rewrite <-budget5_next. exact P0.
    + split.
      * intros i Y I0 P0.
        eapply near5_high; [lia|exact (budget5_before _ _ _ _ I0)|exact P0].
      * intros Y P0. rewrite budget5_last in P0 by exact N0.
        pose proof (swing_near (I eta+I L) Y _ (out*(a*r))
          ltac:(lia) P0 ltac:(rewrite <-Z.mul_sub_distr_r;apply Z.divide_mul_l,B1)) as V0.
        replace (Y-Back) with
           ((Y-5^(I eta+I L)*(out*(a*r)))+(5^(I eta+I L)*(out*(a*r))-Back)) by ring.
        apply Z.divide_add_r; [exact V0|exact LAST].
Qed.
