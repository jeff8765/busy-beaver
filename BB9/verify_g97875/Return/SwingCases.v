(** Instantiate the three affine multipliers and the five projected
    initial values. All congruence tests use the exact integers in
    SwingData. The lift of the 40-fold exponent for offset 70 is one
    greater than the lift for offset 110. *)
From Return Require Export SwingApply.
From Coq Require Import ZArith Lia Ring.
Set Default Goal Selector "!".
Open Scope Z_scope.
Local Notation I := Z.of_nat.
Local Opaque Z.pow Nat.iter.

Ltac by_remainder :=
  apply Z.mod_divide; [vm_compute;discriminate|vm_compute;reflexivity].

Lemma eval40_next : (5^960|base40^exp40-out40) ->
    (5^960|base40^(exp40+1)-base40*out40).
Proof.
  intro H. rewrite Z.pow_add_r,Z.pow_1_r by
    (apply Z.le_ngt; intro J; vm_compute in J; discriminate).
  rewrite Z.mul_comm,<-Z.mul_sub_distr_l. apply Z.divide_mul_r,H.
Qed.

Lemma scale41 : swing_scale (I 41) lam41 base41.
Proof. unfold swing_scale. by_remainder. Qed.

Lemma scale40 : swing_scale (I 40) lam40 base40.
Proof. unfold swing_scale. by_remainder. Qed.

Lemma scale82 : swing_scale (I 82) lam82 base82.
Proof. unfold swing_scale. by_remainder. Qed.

Lemma class117 : (5^960|base41^exp41-out41) ->
    (5^960|rate^expRate-outRate) -> pulse_defect ->
    swing_inputs 41 117 base41 (U*outRate) out41.
Proof.
  intros P R D. apply (swing_inputs_build _ _ _ exp41 _).
  - lia.
  - lia.
  - apply Z.le_ngt. intro J. vm_compute in J. discriminate.
  - by_remainder.
  - by_remainder.
  - by_remainder.
  - exact P.
  - exact R.
  - exact D.
Qed.

Lemma class110 : (5^960|base40^exp40-out40) ->
    (5^960|rate^expRate-outRate) -> pulse_defect ->
    swing_inputs 40 110 base40 (U*outRate) out40.
Proof.
  intros P R D. apply (swing_inputs_build _ _ _ exp40 _).
  - lia.
  - lia.
  - apply Z.le_ngt. intro J. vm_compute in J. discriminate.
  - by_remainder.
  - by_remainder.
  - by_remainder.
  - exact P.
  - exact R.
  - exact D.
Qed.

Lemma class70 : (5^960|base40^exp40-out40) ->
    (5^960|rate^expRate-outRate) -> pulse_defect ->
    swing_inputs 40 70 base40 (U*outRate) (base40*out40).
Proof.
  intros P R D. apply (swing_inputs_build _ _ _ (exp40+1) _).
  - lia.
  - lia.
  - apply Z.le_ngt. intro J. vm_compute in J. discriminate.
  - by_remainder.
  - by_remainder.
  - by_remainder.
  - apply eval40_next,P.
  - exact R.
  - exact D.
Qed.

Lemma class322 : (5^960|base82^exp82-out82) ->
    (5^960|rate^expRate-outRate) -> pulse_defect ->
    swing_inputs 82 322 base82 (U*outRate) out82.
Proof.
  intros P R D. apply (swing_inputs_build _ _ _ exp82 _).
  - lia.
  - lia.
  - apply Z.le_ngt. intro J. vm_compute in J. discriminate.
  - by_remainder.
  - by_remainder.
  - by_remainder.
  - exact P.
  - exact R.
  - exact D.
Qed.

Theorem instance1 : (5^960|base41^exp41-out41) ->
    (5^960|rate^expRate-outRate) -> pulse_defect ->
    swing 41 117 52 lam41 first1 back1.
Proof.
  intros P R D. apply (swing_build _ _ _ _ _ _ 66 lead1 base41 (U*outRate) out41).
  - lia.
  - reflexivity.
  - unfold swing_scale. by_remainder.
  - exact scale41.
  - by_remainder.
  - exact (class117 P R D).
Qed.

Theorem instance2 : (5^960|base40^exp40-out40) ->
    (5^960|rate^expRate-outRate) -> pulse_defect ->
    swing 40 110 58 lam40 first2 back2.
Proof.
  intros P R D. apply (swing_build _ _ _ _ _ _ 53 lead2 base40 (U*outRate) out40).
  - lia.
  - reflexivity.
  - unfold swing_scale. by_remainder.
  - exact scale40.
  - by_remainder.
  - exact (class110 P R D).
Qed.

Theorem instance3 : (5^960|base40^exp40-out40) ->
    (5^960|rate^expRate-outRate) -> pulse_defect ->
    swing 40 70 52 lam40 first3 back3.
Proof.
  intros P R D. apply (swing_build _ _ _ _ _ _ 19 lead3 base40 (U*outRate) (base40*out40)).
  - lia.
  - reflexivity.
  - unfold swing_scale. by_remainder.
  - exact scale40.
  - by_remainder.
  - exact (class70 P R D).
Qed.

Theorem instance4 : (5^960|base40^exp40-out40) ->
    (5^960|rate^expRate-outRate) -> pulse_defect ->
    swing 40 110 78 lam40 first4 back4.
Proof.
  intros P R D. apply (swing_build _ _ _ _ _ _ 33 lead4 base40 (U*outRate) out40).
  - lia.
  - reflexivity.
  - unfold swing_scale. by_remainder.
  - exact scale40.
  - by_remainder.
  - exact (class110 P R D).
Qed.

Theorem instance5 : (5^960|base82^exp82-out82) ->
    (5^960|rate^expRate-outRate) -> pulse_defect ->
    swing 82 322 160 lam82 first5 back5.
Proof.
  intros P R D. apply (swing_build _ _ _ _ _ _ 163 lead5 base82 (U*outRate) out82).
  - lia.
  - reflexivity.
  - unfold swing_scale. by_remainder.
  - exact scale82.
  - by_remainder.
  - exact (class322 P R D).
Qed.
