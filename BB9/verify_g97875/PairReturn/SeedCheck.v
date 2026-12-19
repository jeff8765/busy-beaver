(** Initial normalized defect. Both powers are checked separately. *)
From Coq Require Import ZArith.
From PairReturn Require Export SeriesFinish PowerSeed.
Set Default Goal Selector "!".
Local Open Scope Z_scope.
Local Notation I := Z.of_nat.
Lemma seed_nonneg : 0<=inSeed.
Proof. apply Z.le_ngt. intro H. vm_compute in H. discriminate. Qed.
Local Opaque inSeed inRoot outSeed outRoot pulseStart Nat.iter Nat.pow Z.pow.
Lemma pulse_seed : forall u, defect 1 base5 u -> (precision5|I u-pulseStart).
Proof.
  apply (seed_at5 inRoot outRoot inSeed outSeed pulseStart
           root_nonneg seed_nonneg root_fixed resRoot).
  - apply (proj1 (Z.mod_divide _ (4*5^1051) ltac:(vm_compute;discriminate))).
    vm_compute. reflexivity.
  - exact resSeed.
  - apply (proj1 (Z.mod_divide _ (4*5^963) ltac:(vm_compute;discriminate))).
    vm_compute. reflexivity.
Qed.
Print Assumptions pulse_seed.
