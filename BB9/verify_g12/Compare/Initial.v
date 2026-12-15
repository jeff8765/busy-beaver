(** The first three epochs and first terminal in Q9Abstract.v,
    retaining upper as well as lower information. *)
From Coq Require Import Lia PeanoNat List ZArith.
From Compare Require Export Descent.
From Q9 Require Import Q9Abstract.
Import ListNotations.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Local Opaque cap f f_omega.

Lemma first_cap : all_rules -> forall y1 N1, 2 * y1 + 3 = 5 * 3 ^ N1 -> 1 <= N1 -> 6 <= y1 ->
  exists c n, Term (2 * y1) 4 -->* c /\ halted tm c /\ ones c n /\ n<=cap (2*y1) (8*(N1+3)).
Proof.
  intros Hall y1 N1 EY1 HN1 Hy1.
  (* y1 = 3 w *)
  assert (E1 : 3 ^ N1 = 3 * 3 ^ (N1 - 1)) by (rewrite <- Nat.pow_succ_r'; f_equal; lia).
  set (A := 3 ^ (N1 - 1)) in E1.
  assert (Hw : exists w, y1 = 3 * w) by (exists (y1 / 3); pose proof (Nat.div_mod y1 3 ltac:(lia));
                                          pose proof (Nat.mod_upper_bound y1 3 ltac:(lia)); lia).
  destruct Hw as [w Ew].
  (* epoch 1: K = 4 *)
  destruct (epoch_cap1 Hall y1 4 0 eq_refl ltac:(lia)) as (Y2 & U1 & R1 & B1 & B2 & [N2 EN2]).
  destruct (half_of_form Y2 N2 EN2) as [y2 Ey2]. subst Y2.
  replace (3 * y1 - 2 * 0 - 1) with (3 * (3 * w - 2) + 5) in R1 by lia.
  (* epoch 2 *)
  destruct (epoch_cap2 Hall y2 (3 * (3 * w - 2) + 5) (3 * w - 2) eq_refl ltac:(lia)) as (Y3 & U2 & R2 & C1 & C2 & [N3 EN3]).
  destruct (half_of_form Y3 N3 EN3) as [y3 Ey3]. subst Y3.
  replace (3 * y2 - 2 * (3 * w - 2) - 3) with (3 * (y2 - 2 * w - 1) + 4) in R2 by lia.
  (* epoch 3 *)
  destruct (epoch_cap1 Hall y3 (3 * (y2 - 2 * w - 1) + 4) (y2 - 2 * w - 1) eq_refl ltac:(lia))
    as (Y4 & U3 & R3 & D1 & D2 & [N4 EN4]).
  destruct (half_of_form Y4 N4 EN4) as [y4 Ey4]. subst Y4.
  set (K4 := 3 * y3 - 2 * (y2 - 2 * w - 1) - 1) in *.
  (* growth *)
  pose proof (f_omega_mono (2 * y1) (3 * y1 - 2 * 0 - 3) ltac:(lia)) as G1.
  pose proof (f_omega_mono (2 * y2) (3 * y2 - 2 * (3 * w - 2) - 5) ltac:(lia)) as G2.
  pose proof (f_omega_mono (2 * y3) (3 * y3 - 2 * (y2 - 2 * w - 1) - 3) ltac:(lia)) as G3.
  pose proof (f_omega_id (2 * y1)). pose proof (f_omega_id (2 * y2)). pose proof (f_omega_id (2 * y3)).
  assert (HN2 : N1 <= N2) by (apply (form_N_mono (2 * y1) (2 * y2)); [exact EY1 | exact EN2 | lia]).
  assert (HN3 : N2 <= N3) by (apply (form_N_mono (2 * y2) (2 * y3)); [exact EN2 | exact EN3 | lia]).
  assert (HN4 : N3 <= N4) by (apply (form_N_mono (2 * y3) (2 * y4)); [exact EN3 | exact EN4 | lia]).
  (* residue of u4 *)
  assert (E2 : 3 ^ N2 = 3 * A * 3 ^ (N2 - N1)).
  { unfold A. rewrite <- Nat.mul_assoc, <- Nat.pow_add_r, <- Nat.pow_succ_r'. f_equal. lia. }
  assert (E3 : 3 ^ N3 = 3 * A * 3 ^ (N3 - N1)).
  { unfold A. rewrite <- Nat.mul_assoc, <- Nat.pow_add_r, <- Nat.pow_succ_r'. f_equal. lia. }
  set (B := 3 ^ (N2 - N1)) in E2. set (C := 3 ^ (N3 - N1)) in E3.
  set (s := (15 * Z.of_nat C - 10 * Z.of_nat B + 6)%Z).
  assert (Eu : (2 * Z.of_nat K4 + 5 = Z.of_nat A * (3 * s + 2))%Z).
  { unfold K4, s. rewrite E1 in EY1. rewrite E2 in EN2. rewrite E3 in EN3. subst y1.
    apply (f_equal Z.of_nat) in EY1, EN2, EN3. rewrite ?Nat2Z.inj_add, ?Nat2Z.inj_mul in EY1, EN2, EN3.
    rewrite ?Nat2Z.inj_sub by lia. rewrite ?Nat2Z.inj_add, ?Nat2Z.inj_mul.
    rewrite ?Nat2Z.inj_sub by lia. rewrite ?Nat2Z.inj_add, ?Nat2Z.inj_mul.
    set (Az := Z.of_nat A) in *. set (Bz := Z.of_nat B) in *. set (Cz := Z.of_nat C) in *.
    change (Z.of_nat 1) with 1%Z in *. change (Z.of_nat 2) with 2%Z in *. change (Z.of_nat 3) with 3%Z in *.
    change (Z.of_nat 5) with 5%Z in *.
    assert (X1 : (5 * (3 * Az * Bz) = 15 * (Az * Bz))%Z) by ring.
    assert (X2 : (5 * (3 * Az * Cz) = 15 * (Az * Cz))%Z) by ring.
    assert (X3 : (Az * (3 * (15 * Cz - 10 * Bz + 6) + 2) = 45 * (Az * Cz) - 30 * (Az * Bz) + 20 * Az)%Z) by ring.
    rewrite X1 in EN2. rewrite X2 in EN3. rewrite X3.
    remember (Az * Bz)%Z as AB eqn:EAB. remember (Az * Cz)%Z as AC eqn:EAC. clear EAB EAC X1 X2 X3.
    lia. }
  destruct (descent_cap Hall (N1 - 1) y4 K4 N4 s EN4 ltac:(lia) ltac:(lia) ltac:(lia) Eu)
    as (c & n & R4 & Hc & Ho & Hn).
  exists c, n. split; [| split; [exact Hc | split; [exact Ho |]]].
  - eapply evstep_trans; [exact R1 |]. eapply evstep_trans; [exact R2 |].
    eapply evstep_trans; [exact R3 | exact R4].
  - assert (V:2*y3<=cap (2*y1) 16).
    { eapply Nat.le_trans;[exact U2|]. eapply join_cap;[exact U1|lia]. }
    assert (W:2*y4<=cap (2*y1) 24).
    { eapply Nat.le_trans;[exact U3|]. eapply join_cap;[exact V|lia]. }
    eapply Nat.le_trans;[exact Hn|]. eapply join_cap;[exact W|lia].
Qed.

Print Assumptions first_cap.
