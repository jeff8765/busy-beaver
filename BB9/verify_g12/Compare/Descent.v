(** The exact 3-adic descent of Q9, with the score bounded above.
    The arithmetic determining the number of epochs is from
    Q9Abstract.v. Each of its epoch calls now has a cap. *)
From Coq Require Import Lia PeanoNat List ZArith.
From Compare Require Export Epoch.
From Q9 Require Import Q9Abstract.
Import ListNotations.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Local Opaque cap.

Lemma join_cap : forall m x i j k, x<=cap m i -> j+i<=k ->
    cap x j<=cap m k.
Proof.
  intros m x i j k H L. pose proof (cap_mono _ _ j j H ltac:(lia)) as U.
  rewrite cap_add in U. eapply Nat.le_trans;[exact U|apply cap_mono;lia].
Qed.

Lemma descent_cap : all_rules -> forall a y K N (s : Z),
  2 * y + 3 = 5 * 3 ^ N -> a <= N -> 3 <= K -> 3 * K <= 2 * y ->
  (2 * Z.of_nat K + 5 = Z.of_nat (3 ^ a) * (3 * s + 2))%Z ->
  exists c n, Term (2 * y) K -->* c /\ halted tm c /\ ones c n /\ n<=cap (2*y) (8*(a+1)).
Proof.
  intros Hall. induction a as [| a IH]; intros y K N s EY HaN HK HKy Eu.
  - rewrite Nat.pow_0_r in Eu.
    assert (Eq : exists q, K = 3 * q + 3).
    { exists (K / 3 - 1). pose proof (Nat.div_mod K 3 ltac:(lia)). pose proof (Nat.mod_upper_bound K 3 ltac:(lia)).
      lia. }
    destruct Eq as [q Eq].
    destruct (epoch_cap0 Hall y K q Eq HKy) as (c & n & R & Hc & Ho & Hn).
    exists c, n. split; [exact R|]. split;[exact Hc|]. split;[exact Ho|exact Hn].
  - rewrite Nat.pow_succ_r' in Eu.
    assert (Eq : exists q, K = 3 * q + 5).
    { exists (K / 3 - 1). pose proof (Nat.div_mod K 3 ltac:(lia)). pose proof (Nat.mod_upper_bound K 3 ltac:(lia)).
      set (P := Z.of_nat (3 ^ a)) in Eu. rewrite Nat2Z.inj_mul in Eu.
      assert (HKm : (2 * Z.of_nat K + 5 = 3 * (P * (3 * s + 2)))%Z) by (rewrite Eu; lia).
      lia. }
    destruct Eq as [q Eq].
    destruct (epoch_cap2 Hall y K q Eq HKy) as (Y' & U & R1 & B1 & B2 & [N' EN']).
    destruct (half_of_form Y' N' EN') as [y' Ey']. subst Y'.
    assert (Hy : 2 * y <= 3 * y - 2 * q - 5) by lia.
    pose proof (f_omega_mono _ _ Hy) as Hfw. pose proof (f_omega_id (2 * y)).
    assert (HNN : N <= N') by (apply (form_N_mono (2 * y) (2 * y') N N'); [exact EY | exact EN' | lia]).
    (* new residue *)
    assert (E3 : 3 ^ N = 3 ^ a * 3 ^ (N - a - 1) * 3).
    { replace N with (a + (N - a - 1) + 1) at 1 by lia. rewrite !Nat.pow_add_r, Nat.pow_1_r. reflexivity. }
    set (s' := (15 * Z.of_nat (3 ^ (N - a - 1)) - 2 * s - 2)%Z).
    assert (Eu' : (2 * Z.of_nat (3 * y - 2 * q - 3) + 5 = Z.of_nat (3 ^ a) * (3 * s' + 2))%Z).
    { unfold s'. rewrite E3 in EY. rewrite Eq in Eu.
      apply (f_equal Z.of_nat) in EY. rewrite !Nat2Z.inj_add, !Nat2Z.inj_mul in EY.
      rewrite !Nat2Z.inj_add, !Nat2Z.inj_mul in Eu.
      rewrite !Nat2Z.inj_sub by lia. rewrite !Nat2Z.inj_mul.
      set (P := Z.of_nat (3 ^ a)) in *. set (Q := Z.of_nat (3 ^ (N - a - 1))) in *.
      change (Z.of_nat 2) with 2%Z in *. change (Z.of_nat 3) with 3%Z in *. change (Z.of_nat 5) with 5%Z in *.
      assert (X1 : (3 * P * (3 * s + 2) = 9 * (P * s) + 6 * P)%Z) by ring.
      assert (X2 : (5 * (P * Q * 3) = 15 * (P * Q))%Z) by ring.
      assert (X3 : (P * (3 * (15 * Q - 2 * s - 2) + 2) = 45 * (P * Q) - 6 * (P * s) - 4 * P)%Z) by ring.
      rewrite X1 in Eu. rewrite X2 in EY. rewrite X3.
      remember (P * Q)%Z as PQ eqn:EPQ. remember (P * s)%Z as PS eqn:EPS. clear EPQ EPS X1 X2 X3.
      lia. }
    destruct (IH y' (3 * y - 2 * q - 3) N' s' EN' ltac:(lia) ltac:(lia) ltac:(lia) Eu') as (c & n & R2 & Hc & Ho & Hn).
    exists c, n. split; [eapply evstep_trans; eassumption | split; [exact Hc | split; [exact Ho |]]].
    eapply Nat.le_trans;[exact Hn|]. eapply join_cap;[exact U|lia].
Qed.
Print Assumptions descent_cap.
