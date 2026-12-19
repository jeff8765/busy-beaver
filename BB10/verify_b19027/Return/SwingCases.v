(** One affine multiplier and two classes of exponents. *)
From Return Require Export SwingApply.
From Coq Require Import ZArith Lia Ring.
Set Default Goal Selector "!".
Open Scope Z_scope.
Local Notation I := Z.of_nat.
Local Opaque Z.pow Nat.iter.

Ltac by_remainder :=
  apply Z.mod_divide; [vm_compute;discriminate|vm_compute;reflexivity].

Lemma scaleA : swing_scale (I 109) lam109 baseA.
Proof. unfold swing_scale. by_remainder. Qed.

Lemma class311 : (5^960|baseA^expA-outA) ->
    (5^960|rate^expRate-outRate) -> pulse_defect ->
    swing_inputs 109 311 baseA (U*outRate) outA.
Proof.
  intros P R D. apply (swing_inputs_build _ _ _ expA _).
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

Theorem instance1 : (5^960|baseA^expA-outA) ->
    (5^960|rate^expRate-outRate) -> pulse_defect ->
    swing 109 311 203 lam109 first1 back1.
Proof.
  intros P R D. apply (swing_build _ _ _ _ _ _ 109 lead1 baseA (U*outRate) outA).
  - lia.
  - reflexivity.
  - unfold swing_scale. by_remainder.
  - exact scaleA.
  - by_remainder.
  - exact (class311 P R D).
Qed.

Theorem instance2 : (5^960|baseA^expA-outA) ->
    (5^960|rate^expRate-outRate) -> pulse_defect ->
    swing 109 311 169 lam109 first2 back2.
Proof.
  intros P R D. apply (swing_build _ _ _ _ _ _ 143 lead2 baseA (U*outRate) outA).
  - lia.
  - reflexivity.
  - unfold swing_scale. by_remainder.
  - exact scaleA.
  - by_remainder.
  - exact (class311 P R D).
Qed.

Lemma scaleB : swing_scale (I 109) lam109 baseB.
Proof. unfold swing_scale. by_remainder. Qed.

Lemma class202 : (5^960|baseB^expB-outB) ->
    (5^960|rate^expRate-outRate) -> pulse_defect ->
    swing_inputs 109 202 baseB (U*outRate) outB.
Proof.
  intros P R D. apply (swing_inputs_build _ _ _ expB _).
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

Theorem instance3 : (5^960|baseB^expB-outB) ->
    (5^960|rate^expRate-outRate) -> pulse_defect ->
    swing 109 202 180 lam109 first3 back3.
Proof.
  intros P R D. apply (swing_build _ _ _ _ _ _ 23 lead3 baseB (U*outRate) outB).
  - lia.
  - reflexivity.
  - unfold swing_scale. by_remainder.
  - exact scaleB.
  - by_remainder.
  - exact (class202 P R D).
Qed.

Theorem instance4 : (5^960|baseA^expA-outA) ->
    (5^960|rate^expRate-outRate) -> pulse_defect ->
    swing 109 311 207 lam109 first4 back4.
Proof.
  intros P R D. apply (swing_build _ _ _ _ _ _ 105 lead4 baseA (U*outRate) outA).
  - lia.
  - reflexivity.
  - unfold swing_scale. by_remainder.
  - exact scaleA.
  - by_remainder.
  - exact (class311 P R D).
Qed.

Theorem instance5 : (5^960|baseB^expB-outB) ->
    (5^960|rate^expRate-outRate) -> pulse_defect ->
    swing 109 202 152 lam109 first5 back5.
Proof.
  intros P R D. apply (swing_build _ _ _ _ _ _ 51 lead5 baseB (U*outRate) outB).
  - lia.
  - reflexivity.
  - unfold swing_scale. by_remainder.
  - exact scaleB.
  - by_remainder.
  - exact (class202 P R D).
Qed.

Theorem instance6 : (5^960|baseA^expA-outA) ->
    (5^960|rate^expRate-outRate) -> pulse_defect ->
    swing 109 311 204 lam109 first6 back6.
Proof.
  intros P R D. apply (swing_build _ _ _ _ _ _ 108 lead6 baseA (U*outRate) outA).
  - lia.
  - reflexivity.
  - unfold swing_scale. by_remainder.
  - exact scaleA.
  - by_remainder.
  - exact (class311 P R D).
Qed.

Theorem instance7 : (5^960|baseB^expB-outB) ->
    (5^960|rate^expRate-outRate) -> pulse_defect ->
    swing 109 202 123 lam109 first7 back7.
Proof.
  intros P R D. apply (swing_build _ _ _ _ _ _ 80 lead7 baseB (U*outRate) outB).
  - lia.
  - reflexivity.
  - unfold swing_scale. by_remainder.
  - exact scaleB.
  - by_remainder.
  - exact (class202 P R D).
Qed.
