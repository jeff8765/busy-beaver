(** Checked powers used by the exceptional returns. The result of the
    joint computation is projected separately for each arithmetic proof. *)
From Coq Require Import ZArith.
From Return Require Export SwingData SwingPower.
Set Default Goal Selector "!".
Local Open Scope Z_scope.
Definition swingNum a z := value 9 (powW a z) mod 5^960.
Lemma checkedSwings :
 (swingNum rate expRate, swingNum base41 exp41,
  swingNum base40 exp40, swingNum base82 exp82) =
 (outRate, out41, out40, out82).
Proof. vm_compute. reflexivity. Qed.

Local Opaque powW value Z.pow.
Lemma evalRate : (5^960 | rate^expRate-outRate).
Proof.
  apply pow_swing_mod.
  - apply Z.le_ngt. intros H. vm_compute in H. discriminate.
  - exact (f_equal (fun t:Z*Z*Z*Z => fst (fst (fst t))) checkedSwings).
Qed.
Lemma eval41 : (5^960 | base41^exp41-out41).
Proof.
  apply pow_swing_mod.
  - apply Z.le_ngt. intros H. vm_compute in H. discriminate.
  - exact (f_equal (fun t:Z*Z*Z*Z => snd (fst (fst t))) checkedSwings).
Qed.
Lemma eval40 : (5^960 | base40^exp40-out40).
Proof.
  apply pow_swing_mod.
  - apply Z.le_ngt. intros H. vm_compute in H. discriminate.
  - exact (f_equal (fun t:Z*Z*Z*Z => snd (fst t)) checkedSwings).
Qed.
Lemma eval82 : (5^960 | base82^exp82-out82).
Proof.
  apply pow_swing_mod.
  - apply Z.le_ngt. intros H. vm_compute in H. discriminate.
  - exact (f_equal (fun t:Z*Z*Z*Z => snd t) checkedSwings).
Qed.
Print Assumptions evalRate.
Print Assumptions eval41.
Print Assumptions eval40.
Print Assumptions eval82.
