(** An epoch, including the last, needs at most eight iterations
    of F_omega to bound the next leading block or final score. This
    strengthens the epoch lemmas of Q9Abstract.v. *)
From Compare Require Export Ends.
From Q9 Require Import Q9Abstract.
Import ListNotations.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Local Opaque cap.

Lemma epoch_cap0 : all_rules -> forall y K q, K = 3 * q + 3 -> 3 * K <= 2 * y ->
  exists c n, Term (2 * y) K -->* c /\ halted tm c /\ ones c n /\ n<=cap (2*y) 8.
Proof.
  intros Hall y K q EK HKy.
  destruct (Epoch_start Hall y K ltac:(lia) HKy) as [R1 HT].
  replace (K - 3) with (3 * q + 0) in R1 by lia.
  assert (H8:8<=2*y) by lia.
  destruct (rounds_upper Hall q 0 _ _ (2*y) HT H8 ltac:(lia)
             (start_list _ y K H8)) as [T' [R2 [HT' [LT' Cap]]]].
  rewrite repeat_length in LT'.
  destruct (End0_cap Hall T' _ _ HT' H8 ltac:(lia) Cap) as (c & n & R3 & Hc & Ho & Hn & U).
  exists c, n. split; [| split; [exact Hc | split; [exact Ho | lia]]].
  eapply evstep_trans; [exact R1 |]. eapply evstep_trans; [exact R2 | exact R3].
Qed.

Lemma epoch_cap1 : all_rules -> forall y K q, K = 3 * q + 4 -> 3 * K <= 2 * y ->
  exists Y', Y'<=cap (2*y) 8 /\ Term (2 * y) K -->* Term Y' (3 * y - 2 * q - 1) /\ f_omega (3 * y - 2 * q - 3) <= Y' /\
  6 * (3 * y - 2 * q - 2) + 2 <= Y' /\ exists N, Y' + 3 = 5 * 3 ^ N.
Proof.
  intros Hall y K q EK HKy.
  destruct (Epoch_start Hall y K ltac:(lia) HKy) as [R1 HT].
  replace (K - 3) with (3 * q + 1) in R1 by lia.
  assert (H8:8<=2*y) by lia.
  destruct (rounds_upper Hall q 1 _ _ (2*y) HT H8 ltac:(lia)
             (start_list _ y K H8)) as [T' [R2 [HT' [LT' Cap]]]].
  rewrite repeat_length in LT'.
  destruct (End1_cap Hall T' _ _ HT' H8 ltac:(lia) Cap) as (Y' & U & R3 & B1 & B2 & B3).
  exists Y'. split;[exact U|]. rewrite LT' in R3, B1, B2.
  replace (3 * y + 1 - K + q + 2) with (3 * y - 2 * q - 1) in R3 by lia.
  replace (3 * y + 1 - K + q) with (3 * y - 2 * q - 3) in B1 by lia.
  split; [| split; [exact B1 | split; [lia | exact B3]]].
  eapply evstep_trans; [exact R1 |]. eapply evstep_trans; [exact R2 | exact R3].
Qed.

Lemma epoch_cap2 : all_rules -> forall y K q, K = 3 * q + 5 -> 3 * K <= 2 * y ->
  exists Y', Y'<=cap (2*y) 8 /\ Term (2 * y) K -->* Term Y' (3 * y - 2 * q - 3) /\ f_omega (3 * y - 2 * q - 5) <= Y' /\
  6 * (3 * y - 2 * q - 4) + 2 <= Y' /\ exists N, Y' + 3 = 5 * 3 ^ N.
Proof.
  intros Hall y K q EK HKy.
  destruct (Epoch_start Hall y K ltac:(lia) HKy) as [R1 HT].
  replace (K - 3) with (3 * q + 2) in R1 by lia.
  assert (H8:8<=2*y) by lia.
  destruct (rounds_upper Hall q 2 _ _ (2*y) HT H8 ltac:(lia)
             (start_list _ y K H8)) as [T' [R2 [HT' [LT' Cap]]]].
  rewrite repeat_length in LT'.
  destruct (End2_cap Hall T' _ _ HT' H8 ltac:(lia) Cap) as (Y' & U & R3 & B1 & B2 & B3).
  exists Y'. split;[exact U|]. rewrite LT' in R3, B1, B2.
  replace (3 * y + 1 - K + q + 1) with (3 * y - 2 * q - 3) in R3 by lia.
  replace (3 * y + 1 - K + q - 1) with (3 * y - 2 * q - 5) in B1 by lia.
  split; [| split; [exact B1 | split; [lia | exact B3]]].
  eapply evstep_trans; [exact R1 |]. eapply evstep_trans; [exact R2 | exact R3].
Qed.

Print Assumptions epoch_cap2.
