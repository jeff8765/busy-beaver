(** The two thresholds use the same finite hierarchy. *)
From Size Require Export Score.
From Return Require Import Growth.
From GCert Require Import Fgh.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque Nat.iter omega.

Lemma delta_strict x y : 2<=x -> x<y -> diagonal x<diagonal y.
Proof.
 intros X L. unfold diagonal.
 pose proof (it_mono _ omega_steep x y x X ltac:(lia)).
 pose proof (it_base _ omega_steep omega_mono y x y X ltac:(lia)). lia.
Qed.
Lemma delta_keeps x : 2<=x -> 2<=diagonal x.
Proof.
 intro X. unfold diagonal. pose proof (it_up _ omega_steep x x X). lia.
Qed.
Local Opaque diagonal.
Lemma six_strict x y : 2<=x -> x<y -> sixfold x<sixfold y.
Proof.
 intros X L. unfold sixfold.
 do 6 (apply delta_strict;[repeat apply delta_keeps;assumption|]). exact L.
Qed.
Lemma six_gap : sixfold 450<sixfold 538.
Proof. apply six_strict;lia. Qed.

Theorem score_separation w n s b :
 run_Z (program w) n s -> sixfold 538<b -> s<b.
Proof.
 intros A B.
 exact (Nat.le_lt_trans _ _ _ (W208_score_upper _ _ _ A)
  (Nat.lt_trans _ _ _ six_gap B)).
Qed.
Print Assumptions score_separation.
