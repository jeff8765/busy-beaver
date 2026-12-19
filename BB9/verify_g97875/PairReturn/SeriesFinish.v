(** Connect the two finite outputs to the arbitrary long returns.
    Keep the transfer independent of the size of the actual computation. *)
From Coq Require Import ZArith Lia Ring.
From PairReturn Require Export SeriesRunner PulseFixed.
Set Default Goal Selector "!".
Local Open Scope Z_scope.
Local Notation I := Z.of_nat.
Local Transparent precision5.
Local Opaque value Z.pow Nat.pow Nat.iter base5 pulseFactor outRoot inRoot.
Lemma pulseFactor_mod : (5^960 | 2*outRoot-pulseFactor).
Proof.
  apply (proj1 (Z.mod_divide _ (5^960) ltac:(vm_compute;discriminate))).
  vm_compute. reflexivity.
Qed.
Lemma power_factor t : (precision5 | pulseFactor-F5 t).
Proof.
  exact (diff_sym5 (5^960) (F5 t) pulseFactor
     (factor_at5 (S t) inRoot outRoot pulseFactor
        root_nonneg root_fixed resRoot pulseFactor_mod)).
Qed.
Lemma from_holds5 a x y :
  holds5 a x -> value 9 a mod precision5=y -> (precision5 | x-y).
Proof.
  intros H <-.
  eapply diff_trans5;[apply diff_sym5; exact H|].
  assert (P:precision5<>0).
  { unfold precision5. apply Z.neq_sym,Z.lt_neq,Z.pow_pos_nonneg;lia. }
  rewrite Z.mod_eq by exact P. exists (value 9 a / precision5). ring.
Qed.
Lemma series_lift5 (p:word*word) (u0 r:Z) :
 ((forall u, defect 480 base5 u -> holds5 (fst p) (I (4*u))) /\
    holds5 (snd p) (I (slope 480))) ->
 (value 9 (fst p) mod precision5, value 9 (snd p) mod precision5) = (u0,r) ->
 forall j v, (4<=j)%nat -> ginput v ->
 let k:=K j v in exists m:Z,
 I (GTwo.second (f j v)+2*j+4)=c5 k+
  5^(I k+1)*(u0*r^(I (k/2-480))+5^960*m).
Proof.
  intros [A B] T. apply defect5_lift.
  - intros u D. exact (from_holds5 _ _ u0 (A u D) (f_equal (@fst Z Z) T)).
  - exact (from_holds5 _ _ r B (f_equal (@snd Z Z) T)).
Qed.
Print Assumptions power_factor.
Print Assumptions series_lift5.
