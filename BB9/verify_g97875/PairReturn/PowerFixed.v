(** A fixed residue for all of the long pulses. *)
From PairReturn Require Export PulseCong WordPower.
From Coq Require Import ZArith Lia Ring.
Set Default Goal Selector "!".
Open Scope Z_scope.
Local Notation I := Z.of_nat.
Local Opaque Nat.iter Nat.pow Z.pow.

Lemma wpower5 a x :
 (radix 9 | a - 2^x) -> (5^1051 | a-2^x).
Proof.
  rewrite radix_formula. change (3*2^(I 9)) with 1536.
  apply p5_lower;lia.
Qed.
Lemma power_step5 a x z :
 (radix 9 | a - 2^x) -> (4*5^1051 | 40*a-8-z) ->
 (4*5^1051 | pulseZ x-z).
Proof.
  intros D E. destruct (wpower5 _ _ D) as [r R].
  destruct E as [s S0]. exists (s-10*r).
  unfold pulseZ. replace (40*2^x-8-z) with
    ((40*a-8-z)-40*(a-2^x)) by ring.
  rewrite R,S0. ring.
Qed.
Lemma center_base5 c : 0<=c -> (4*5^1051|pulseZ c - c) ->
  (4*5^1051|I base5 - c).
Proof.
  intros C H. eapply diff_trans5;[|exact (pulse_fp5 1051 c 1200 ltac:(lia) C H)].
  unfold base5. apply (stable_center5 _ _ _ _ 1199);lia.
Qed.
Lemma Q0_lift c :
 (4*5^1051|I base5 - c) -> (5^1051|c+8-Q0) ->
 (5^1051|I base5+8-Q0).
Proof.
  intros A B. eapply diff_trans5;[|exact B].
  replace (I base5+8-(c+8)) with (I base5 - c) by ring.
  eapply Z.divide_trans;[apply Z.divide_factor_r|exact A].
Qed.
Lemma fix_at5 n c : 0<=c -> (4*5^1051|pulseZ c - c) ->
 (4*5^1051|I (Nat.iter n pulse base5) - c).
Proof.
  intros C H. pose proof (center_base5 c C H) as H0.
  revert H0. generalize base5 as b. intros b H0.
  induction n as [|n IH].
  - exact H0.
  - rewrite Nat.iter_succ,pulse_coerce.
    exact (diff_trans5 _ _ _ _ (pulse_diff5 1051 (I (Nat.iter n pulse b)) c
                ltac:(lia) (Nat2Z.is_nonneg _) C IH) H).
Qed.
Lemma factor_at5 n c a f :
 0<=c -> (4*5^1051|pulseZ c - c) -> (radix 9 | a - 2^c) ->
 (5^960|2*a-f) ->
 (5^960|2*2^I (Nat.iter n pulse base5)-f).
Proof.
  intros C H P F.
  pose proof (fix_at5 n c C H) as A.
  pose proof (pow_diff5 1051 (I (Nat.iter n pulse base5)) c ltac:(lia) ltac:(lia) C A) as D.
  eapply diff_trans5;[|exact F].
  replace (2*2^I (Nat.iter n pulse base5)-2*a) with
    (2*(2^I (Nat.iter n pulse base5)-a)) by ring.
  apply Z.divide_mul_r.
  eapply diff_trans5;[|apply diff_sym5;exact (p5_lower 960 1051 _ ltac:(lia) ltac:(lia) (wpower5 _ _ P))].
  exact (p5_lower 960 (1051+1) _ ltac:(lia) ltac:(lia) D).
Qed.

Lemma seed_at5 c a s b z :
 0<=c -> 0<=s -> (4*5^1051|pulseZ c - c) -> (radix 9|a-2^c) ->
 (4*5^1051|40*(4*a)-8-s) -> (radix 9 | b-2^s) ->
 (4*5^963|40*b-8 - c-4*125*z) ->
 forall u, defect 1 base5 u -> (5^960|I u-z).
Proof.
  intros C S0 H A X B Y u U.
  assert (D: (4*5^1051|pulseZ (c+2)-s)).
  { apply (power_step5 (4*a));[|exact X].
    rewrite Z.pow_add_r by lia. change (2^2) with 4.
    replace (4*a-2^c*4) with (4*(a-2^c)) by ring. apply Z.divide_mul_r,A. }
  assert (F: (4*5^1051|I (pulse (base5+2))-s)).
  { rewrite pulse_coerce,Nat2Z.inj_add.
    eapply diff_trans5;[|exact D].
    apply pulse_diff5;try lia.
    change (I 2) with 2. replace (I base5+2-(c+2)) with (I base5 - c) by ring.
    apply center_base5;assumption. }
  assert (G: (4*5^1051|I (Nat.iter 2 pulse (base5+2)%nat)-(40*b-8))).
  { rewrite Nat.iter_succ,pulse_coerce.
    eapply diff_trans5;[|apply (power_step5 b _ _ B);rewrite Z.sub_diag;apply Z.divide_0_r].
    apply pulse_diff5;try lia. exact F. }
  pose proof (fix_at5 2 c C H) as L.
  pose proof (Z.divide_sub_r _ _ _ G L) as J.
  assert (W:(4*5^963|4*125*(I u-z))).
  { pose proof (Z.divide_trans _ (4*5^1051) _ (Z.mul_divide_mono_l _ _ 4
                 (p5_dvd 963 1051 ltac:(lia) ltac:(lia))) J) as M.
    pose proof (Z.divide_add_r _ _ _ M Y) as K0.
    unfold defect in U. change (Nat.iter 2 pulse (base5+2)%nat =
       (Nat.iter 2 pulse base5+4*125*u)%nat) in U.
    rewrite U,Nat2Z.inj_add,Nat2Z.inj_mul in K0. change (I (4*125)) with 500 in K0.
    match type of K0 with (_|?v)=>replace (4*125*(I u-z)) with v by ring end.
    exact K0. }
  destruct W as [t T]. exists t.
  replace (5^963) with (125*5^960) in T by
    (change (125*5^960=5^963);change (5^3*5^960=5^963);rewrite <-Z.pow_add_r by lia;reflexivity).
  lia.
Qed.
