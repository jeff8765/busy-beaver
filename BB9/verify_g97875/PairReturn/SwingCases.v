(** Two affine multipliers and three possible exponents. The two
    64-fold exponents differ by three, so both are checked explicitly. *)
From PairReturn Require Export SwingApply.
From Coq Require Import ZArith Lia Ring.
Set Default Goal Selector "!".
Open Scope Z_scope.
Local Notation I := Z.of_nat.
Local Opaque Z.pow Nat.iter.

Ltac by_remainder :=
  apply Z.mod_divide; [vm_compute;discriminate|vm_compute;reflexivity].

Lemma scaleA : swing_scale (I 44) lam44 baseA.
Proof. unfold swing_scale. by_remainder. Qed.

Lemma class106 : (5^960|baseA^expA-outA) ->
    (5^960|rate^expRate-outRate) -> pulse_defect ->
    swing_inputs 44 106 baseA (U*outRate) outA.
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
    swing 44 106 60 lam44 first1 back1.
Proof.
  intros P R D. apply (swing_build _ _ _ _ _ _ 47 lead1 baseA (U*outRate) outA).
  - lia.
  - reflexivity.
  - unfold swing_scale. by_remainder.
  - exact scaleA.
  - by_remainder.
  - exact (class106 P R D).
Qed.

Lemma scaleC : swing_scale (I 67) lam67 baseC.
Proof. unfold swing_scale. by_remainder. Qed.

Lemma class159 : (5^960|baseC^expC-outC) ->
    (5^960|rate^expRate-outRate) -> pulse_defect ->
    swing_inputs 67 159 baseC (U*outRate) outC.
Proof.
  intros P R D. apply (swing_inputs_build _ _ _ expC _).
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

Theorem instance2 : (5^960|baseC^expC-outC) ->
    (5^960|rate^expRate-outRate) -> pulse_defect ->
    swing 67 159 94 lam67 first2 back2.
Proof.
  intros P R D. apply (swing_build _ _ _ _ _ _ 66 lead2 baseC (U*outRate) outC).
  - lia.
  - reflexivity.
  - unfold swing_scale. by_remainder.
  - exact scaleC.
  - by_remainder.
  - exact (class159 P R D).
Qed.

Lemma scaleB : swing_scale (I 44) lam44 baseB.
Proof. unfold swing_scale. by_remainder. Qed.

Lemma class238 : (5^960|baseB^expB-outB) ->
    (5^960|rate^expRate-outRate) -> pulse_defect ->
    swing_inputs 44 238 baseB (U*outRate) outB.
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
    swing 44 238 82 lam44 first3 back3.
Proof.
  intros P R D. apply (swing_build _ _ _ _ _ _ 157 lead3 baseB (U*outRate) outB).
  - lia.
  - reflexivity.
  - unfold swing_scale. by_remainder.
  - exact scaleB.
  - by_remainder.
  - exact (class238 P R D).
Qed.

Theorem instance4 : (5^960|baseA^expA-outA) ->
    (5^960|rate^expRate-outRate) -> pulse_defect ->
    swing 44 106 63 lam44 first4 back4.
Proof.
  intros P R D. apply (swing_build _ _ _ _ _ _ 44 lead4 baseA (U*outRate) outA).
  - lia.
  - reflexivity.
  - unfold swing_scale. by_remainder.
  - exact scaleA.
  - by_remainder.
  - exact (class106 P R D).
Qed.

Theorem instance5 : (5^960|baseC^expC-outC) ->
    (5^960|rate^expRate-outRate) -> pulse_defect ->
    swing 67 159 133 lam67 first5 back5.
Proof.
  intros P R D. apply (swing_build _ _ _ _ _ _ 27 lead5 baseC (U*outRate) outC).
  - lia.
  - reflexivity.
  - unfold swing_scale. by_remainder.
  - exact scaleC.
  - by_remainder.
  - exact (class159 P R D).
Qed.
