(** Feed the pulse defect and the normalized powers of the multiplier
    into the precision argument.  The length is derived from K itself.
    Different choices of exponent lifts give the same residue. *)
From PairReturn Require Export SwingRun SwingMod SwingData PulseFixed.
From Coq Require Import ZArith Lia Ring.
Set Default Goal Selector "!".
Open Scope Z_scope.
Local Notation I := Z.of_nat.
Local Opaque Z.pow Nat.iter.

Definition pulse_defect : Prop :=
  forall j v, (4<=j)%nat -> ginput v ->
    let k := K j v in
    near5 (I k+1) (I (raw j v)-c5 k) (U*rate^I (k/2-480)%nat).

Lemma move_defect k x b : near5 (I k+1) (x-c5 k) b ->
    near5 (I k+1) (x-c5 (k+5000)%nat) b.
Proof.
  intro H. unfold near5.
  apply diff_trans5 with (y:=x-c5 k); [|exact H].
  replace (x-c5 (k+5000)%nat-(x-c5 k)) with (c5 k-c5 (k+5000)%nat) by ring.
  apply diff_sym5. eapply p5_lower; [lia| |apply stable5;lia]. lia.
Qed.

Lemma swing_rate_mod : (2*period5|modK) /\ (2*period5|repK-2*(expRate+480)).
Proof.
  split; apply Z.mod_divide; [vm_compute;discriminate|vm_compute;reflexivity
                           |vm_compute;discriminate|vm_compute;reflexivity].
Qed.
Lemma swing_rate_unit : (5|rate^4-1) /\ 0<=expRate.
Proof.
  split.
  - apply Z.mod_divide; [lia|vm_compute;reflexivity].
  - apply Z.le_ngt. intro H. vm_compute in H. discriminate.
Qed.
Local Opaque rate expRate U outRate period5 repK modK.

Lemma swing_rate k : (1000<=k)%nat -> (modK|I k-repK) ->
  (5^960|rate^expRate-outRate) ->
  (5^960|U*rate^I (k/2-480)%nat-U*outRate).
Proof.
  intros H R P. destruct swing_rate_mod as [A B]. destruct swing_rate_unit as [D0 D1].
  rewrite <-Z.mul_sub_distr_l. apply Z.divide_mul_r.
  eapply diff_trans5; [|exact P].
  exact (swing_diff _ _ _ D0 (Nat2Z.is_nonneg _) D1 (rateK _ _ H R A B)).
Qed.
Lemma swing_inputs_build L off b z out :
  (0<L<=82)%nat -> (off<=322)%nat -> 0<=z -> (5|b^4-1) ->
  (I L*period5|modK) -> (I L*period5|repK-(I L*(z+1)+I off)) ->
  (5^960|b^z-out) -> (5^960|rate^expRate-outRate) ->
  pulse_defect -> swing_inputs L off b (U*outRate) out.
Proof.
  intros A B Z0 D0 Q0' T P R DEF j v J V H. cbn zeta.
  assert (J' : (4<=j)%nat) by lia.
  destruct (K_class j v J' V) as [X [Y W]].
  pose proof (third_residue _ (proj1 (stable_long j v J' V))) as W1.
  pose proof (classK _ X Y W1) as C0.
  pose proof (small_floor _ H) as H0.
  destruct (lengthK _ _ _ _ H0 A B C0 Q0' T) as (n & E & N & Z1).
  exists n. split; [exact E|]. split; [exact N|]. split.
  - apply move_defect. eapply swing_near.
    + lia.
    + exact (DEF j v J' V).
    + exact (swing_rate _ H0 C0 R).
  - eapply diff_trans5; [|exact P]. exact (swing_diff _ _ _ D0 (Nat2Z.is_nonneg _) Z0 Z1).
Qed.
