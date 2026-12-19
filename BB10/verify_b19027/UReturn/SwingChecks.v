(** Checked powers used by the exceptional returns. The result of the
    joint computation is projected separately for each arithmetic proof. *)
From Coq Require Import ZArith.
From UReturn Require Export SwingData SwingPower.
Set Default Goal Selector "!".
Local Open Scope Z_scope.
Definition swingNum a z := value 9 (powW a z) mod 5^960.
Lemma checkedSwings :
 (swingNum rate expRate, swingNum baseA expA, swingNum baseB expB) =
 (outRate, outA, outB).
Proof. vm_compute. reflexivity. Qed.

Local Opaque powW value Z.pow.
Lemma evalRate : (5^960 | rate^expRate-outRate).
Proof.
  apply pow_swing_mod.
  - apply Z.le_ngt. intros H. vm_compute in H. discriminate.
  - exact (f_equal (fun t:Z*Z*Z => fst (fst t)) checkedSwings).
Qed.
Print Assumptions evalRate.
Lemma evalA : (5^960 | baseA^expA-outA).
Proof.
  apply pow_swing_mod.
  - apply Z.le_ngt. intros H. vm_compute in H. discriminate.
  - exact (f_equal (fun t:Z*Z*Z => snd (fst t)) checkedSwings).
Qed.
Print Assumptions evalA.
Lemma evalB : (5^960 | baseB^expB-outB).
Proof.
  apply pow_swing_mod.
  - apply Z.le_ngt. intros H. vm_compute in H. discriminate.
  - exact (f_equal (fun t:Z*Z*Z => snd t) checkedSwings).
Qed.
Print Assumptions evalB.
