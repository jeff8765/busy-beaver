(** The three possible endings of a Q9 epoch, with upper bounds.
    The reachability subproofs are adapted from Q9AbsEpoch.v and
    Q9AbsClear.v. Their input modules and semantics are unchanged. *)
From Compare Require Export Round.
From Coq Require Import List.
Import ListNotations.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Local Opaque cap f f_omega iter.
Lemma small_sum : forall m bs, small m bs -> list_sum bs<=length bs*m.
Proof.
  intros m bs H. induction H.
  - reflexivity.
  - change (x+list_sum l<=m+length l*m). lia.
Qed.
Lemma ending0_fit : forall n t l, 8<=n -> length (t+2::l)<=3*n ->
    small (cap n 6) (t+2::l) ->
    3*x1+11+t+list_sum (l++[1]) <= cap n 8.
Proof.
  intros n t l N D U.
  pose proof (cap_ge1 n 6 N ltac:(lia)) as K.
  pose proof (cap_mono n n 3 6 ltac:(lia) ltac:(lia)) as J.
  pose proof (x1_fit n N).
  inversion U as [|? ? X V];subst.
  pose proof (small_sum _ _ V) as R. rewrite list_sum_app.
  change (list_sum [1]) with 1.
  cbn [length] in D. eapply Nat.le_trans;[|exact (cap_mono n n 7 8 ltac:(lia) ltac:(lia))].
  rewrite (capS n 6). pose proof (omega_square (cap n 6) ltac:(lia)).
  assert (length l * cap n 6<=cap n 6 * cap n 6) by (apply Nat.mul_le_mono_r;lia).
  lia.
Qed.
Lemma ending1_fit : forall n, 8<=n -> 3*clr 0 8 [3*x1+4]+2<=cap n 6.
Proof.
  intros n N. pose proof (x1_fit n N).
  pose proof (cap_ge1 n 3 N ltac:(lia)).
  assert (V:clr 0 8 [3*x1+4]<=cap n 4).
  { rewrite (capS n 3). apply once;[lia|cbn [length];lia|lia|].
    constructor;[lia|constructor]. }
  pose proof (cap_gain n 4 N) as W0. change (S 4) with 5 in W0.
  pose proof (cap_mono n n 5 6 ltac:(lia) ltac:(lia)). lia.
Qed.
Lemma ending2_fit : forall n, 8<=n -> 3*Gq 2 (clr 0 8 [3*x1+4;0])-4<=cap n 6.
Proof.
  intros n N. pose proof (x1_fit n N).
  assert (H0:3*Gq 2 (clr 0 8 [3*x1+4;0])+6<=cap n 6).
  { apply lane;[lia|lia|cbn [length];lia|].
    constructor;[lia|constructor;[lia|constructor]]. }
  lia.
Qed.
Lemma small_pre : forall m pre, small m (pre++[2]) -> small m pre.
Proof. intros m pre H. unfold small in *. apply Forall_app in H. tauto. Qed.
Lemma end_fit : forall n x pre, 8<=n -> length pre<=3*n+2 ->
    x<=cap n 6 -> small (cap n 6) pre ->
    Gq (length pre) (clr 0 x pre)<=cap n 8.
Proof.
  intros n x pre N L X T.
  pose proof (cap_ge1 n 6 N ltac:(lia)).
  pose proof (cap_ge1 n 7 N ltac:(lia)).
  rewrite (capS n 7). apply onetime;[lia|lia|].
  rewrite (capS n 6). apply once;assumption || lia.
Qed.

(** The witness for the final input to Gq is the result of clr. *)
Local Transparent iter.
Lemma clear_exact : rule_R0 -> forall x pre rest, Nat.Even x -> Forall Nat.Even pre -> NZ (pre ++ [2]) ->
  (hd 1 (pre ++ [2]) = 0 -> 1 <= x) ->
  let z:=clr 0 x pre in length pre <= z /\
  blk (x :: (pre ++ [2]) ++ rest) -->* blk (Gq (length pre) z :: repeat 0 (S (length pre)) ++ rest).
Proof.
  intros HR0 x pre rest Hx Hev HNZ Hh.
  assert (Hev2 : Forall Nat.Even (pre ++ [2])).
  { apply Forall_app. split; [exact Hev | constructor; [exists 1; reflexivity | constructor]]. }
  destruct (Clear HR0 x (pre ++ [2]) rest Hx Hev2 HNZ Hh) as [Hrun _].
  rewrite clr_app_last, length_app in Hrun. simpl in Hrun.
  assert (Hpre : length pre <= clr 0 x pre).
  { destruct pre as [| b pre'].
    - simpl. lia.
    - apply (okF_NZ (b :: pre') 0 x Hev (NZ_app_l _ _ HNZ) (Nat.le_0_l x)).
      intros E. apply Hh. simpl in *. exact E. }
  split; [exact Hpre |].
  replace (length pre + 1) with (S (length pre)) in Hrun by lia. exact Hrun.
Qed.

Lemma End0_cap : all_rules -> forall T s m, TI T s -> 8<=m -> length T<=3*m -> small (cap m 6) T ->
  exists c n, blk (S_l 0 T) -->* c /\ halted tm c /\ ones c n /\ 2 * s < n /\ n<=cap m 8.
Proof.
  intros Hall T s m HT M Len Sm. destruct Hall as (HR0 & HR1 & HR2 & HK2 & HR3 & HX1 & HT0 & HH & HS).
  destruct HT as (t0 & R' & ET & Hev & HNZ & [u Hu] & Hs).
  exists (halt_cfg x1 t0 (R' ++ [1])), (3 * x1 + 11 + t0 + list_sum (R' ++ [1])).
  split; [| split; [apply halt_cfg_halted | split; [apply ones_halt |]]].
  - unfold S_l. rewrite ET. simpl repeat.
    eapply evstep_trans; [apply (P0 HR0 1) |]. exact (HH x1 t0 (R' ++ [1])).
  - split; [|rewrite ET in Len,Sm;apply ending0_fit;assumption].
    assert (E : list_sum (t0 :: R') = list_sum u + 2 * s) by (rewrite Hu, list_sum_app, list_sum_rep2; reflexivity).
    rewrite list_sum_app. simpl in E. simpl. lia.
Qed.

Lemma End1_cap : all_rules -> forall T s m, TI T s -> 8<=m -> length T<=3*m -> small (cap m 6) T ->
  exists Y', Y'<=cap m 8 /\ blk (S_l 1 T) -->* Term Y' (length T + 2) /\ f_omega (length T) <= Y' /\
  6 * S (length T) + 2 <= Y' /\ exists N, Y' + 3 = 5 * 3 ^ N.
Proof.
  intros Hall T s m HT M Len Sm. destruct Hall as (HR0 & HR1 & HR2 & HK2 & HR3 & HX1 & HT0 & HH & HS).
  destruct HT as (t0 & R' & ET & Hev & HNZ & [u Hu] & Hs).
  set (E := 3 * x1 + 4). assert (HE : Nat.Even E) by apply even3p4, x1_even.
  assert (S1 : blk (S_l 1 T) -->* blk (8 :: E :: 1 :: 0 :: T ++ [1])).
  { unfold S_l. simpl repeat.
    eapply evstep_trans; [apply (P0 HR0 0) |].
    apply progress_evstep. exact (HR1 x1 1 (0 :: T ++ [1])). }
  destruct (Clear HR0 8 [E] (1 :: 0 :: T ++ [1]) ltac:(exists 4; reflexivity)
              ltac:(constructor; [exact HE | constructor]) Logic.I ltac:(simpl; unfold E; lia))
    as [C1 [Z1 Z2]].
  set (Z := clr 0 8 [E]) in *. simpl in Z1.
  pose proof (HR2 Z t0 (R' ++ [1]) Z1) as R2.
  rewrite ET in Hev. inversion Hev as [| ? ? Ht0 Hev']. subst.
  assert (Hs1 : 1 <= s) by lia.
  pose proof (tail_split t0 R' u s Hu Hs1) as Hsp.
  set (pre := 14 :: (3 * Z + 2) :: u ++ repeat 2 (s - 1)).
  assert (Epre : 14 :: (3 * Z + 2) :: t0 :: R' = pre ++ [2]) by (unfold pre; rewrite Hsp; reflexivity).
  assert (HNZp : NZ (pre ++ [2])) by (rewrite <- Epre; apply NZ_cons; [apply NZ_cons; [exact HNZ | lia] | simpl; lia]).
  assert (Hevp : Forall Nat.Even pre).
  { assert (Forall Nat.Even (pre ++ [2])) as Hf.
    { rewrite <- Epre. constructor; [exists 7; reflexivity |]. constructor.
      - destruct Z2 as [a Ha]. exists (3 * a + 1). lia.
      - constructor; [destruct Ht0 as [a Ha]; exists (a - 1); lia | exact Hev']. }
    apply Forall_app in Hf. tauto. }
  assert (Lpre : length pre = S (length (t0 :: R'))).
  { unfold pre. pose proof (f_equal (@length nat) Hsp) as HL. rewrite !length_app, repeat_length in HL.
    simpl in HL |- *. rewrite !length_app, repeat_length. simpl in HL. lia. }
  destruct (clear_exact HR0 2 pre [1] ltac:(exists 1; reflexivity) Hevp HNZp ltac:(rewrite <- Epre; simpl; lia))
    as [Hz C2].
  set (z:=clr 0 2 pre) in *.
  exists (Gq (length pre) z).
  split.
  - unfold z. apply end_fit;[exact M|rewrite Lpre;cbn [length] in Len |- *;lia| |].
    + pose proof (cap_ge1 m 6 M ltac:(lia)). lia.
    + apply small_pre. rewrite <-Epre.
      constructor;[pose proof (cap_ge1 m 6 M ltac:(lia));lia|].
      constructor;[apply ending1_fit,M|].
      eapply lower_front;[|exact Sm]. lia.
  - split; [| rewrite Lpre in *; simpl length in *; apply Yfacts'; lia].
  eapply evstep_trans; [exact S1 |].
  eapply evstep_trans; [exact C1 |].
  eapply evstep_trans; [apply progress_evstep; exact R2 |].
  unfold Term. replace (length (t0 + 2 :: R') + 2) with (S (length pre)) by (rewrite Lpre; simpl; lia).
  replace (2 :: 14 :: (3 * Z + 2) :: t0 :: R' ++ [1]) with (2 :: (pre ++ [2]) ++ [1])
    by (rewrite <- Epre; reflexivity).
  exact C2.
Qed.

Lemma End2_cap : all_rules -> forall T s m, TI T s -> 8<=m -> length T<=3*m -> small (cap m 6) T ->
  exists Y', Y'<=cap m 8 /\ blk (S_l 2 T) -->* Term Y' (length T + 1) /\ f_omega (length T - 1) <= Y' /\
  6 * length T + 2 <= Y' /\ exists N, Y' + 3 = 5 * 3 ^ N.
Proof.
  intros Hall T s m HT M Len Sm. destruct Hall as (HR0 & HR1 & HR2 & HK2 & HR3 & HX1 & HT0 & HH & HS).
  destruct HT as (t0 & R' & ET & Hev & HNZ & [u Hu] & Hs).
  set (E := 3 * x1 + 4). assert (HE : Nat.Even E) by apply even3p4, x1_even.
  assert (S1 : blk (S_l 2 T) -->* blk (8 :: E :: 0 :: 3 :: 0 :: T ++ [1])).
  { unfold S_l. simpl repeat.
    eapply evstep_trans; [apply (P0 HR0 0) |].
    apply progress_evstep. exact (HR1 x1 0 (3 :: 0 :: T ++ [1])). }
  destruct (Clear HR0 8 [E; 0] (3 :: 0 :: T ++ [1]) ltac:(exists 4; reflexivity)
              ltac:(constructor; [exact HE | constructor; [exists 0; reflexivity | constructor]])
              ltac:(simpl; unfold E; lia) ltac:(simpl; unfold E; lia))
    as [C1 [Z1 Z2]].
  set (Z := clr 0 8 [E; 0]) in *. simpl in Z1.
  pose proof (Gok_all HR0 2 Z 1 (0 :: T ++ [1]) Z1 Z2) as G1.
  set (X := Gq 2 Z) in G1.
  assert (HX : 2 <= X) by (pose proof (Gq_ge_k2 2 Z); unfold X; lia).
  assert (HXe : Nat.Even X) by (apply Gq_even; exact Z2).
  rewrite ET in Hev. inversion Hev as [| ? ? Ht0 Hev']. subst.
  pose proof (HK2 X t0 (R' ++ [1]) ltac:(lia)) as K2.
  pose proof (HR1 13 (3 * X) (t0 :: R' ++ [1])) as R1b.
  pose proof (R0_iter HR0 21 8 1 (3 * X :: t0 :: R' ++ [1])) as R0b. fold x2 in R0b.
  pose proof (HX1 x2 (3 * X - 4) (t0 :: R' ++ [1])) as X1.
  replace (3 * X - 4 + 4) with (3 * X) in X1 by lia.
  assert (Hs1 : 1 <= s) by lia.
  pose proof (tail_split t0 R' u s Hu Hs1) as Hsp.
  set (pre := (3 * X - 4) :: u ++ repeat 2 (s - 1)).
  assert (Epre : (3 * X - 4) :: t0 :: R' = pre ++ [2]) by (unfold pre; rewrite Hsp; reflexivity).
  assert (HNZp : NZ (pre ++ [2])) by (rewrite <- Epre; apply NZ_cons; [exact HNZ | simpl; lia]).
  assert (Hevp : Forall Nat.Even pre).
  { assert (Forall Nat.Even (pre ++ [2])) as Hf.
    { rewrite <- Epre. constructor.
      - destruct HXe as [a Ha]. exists (3 * a - 2). lia.
      - constructor; [destruct Ht0 as [a Ha]; exists (a - 1); lia | exact Hev']. }
    apply Forall_app in Hf. tauto. }
  assert (Lpre : length pre = length (t0 :: R')).
  { unfold pre. pose proof (f_equal (@length nat) Hsp) as HL. rewrite !length_app, repeat_length in HL.
    simpl in HL |- *. rewrite !length_app, repeat_length. simpl in HL. lia. }
  assert (H9 : Nat.Even (9 * x2 + 26)) by (destruct x2_even as [a Ha]; exists (9 * a + 13); lia).
  destruct (clear_exact HR0 (9 * x2 + 26) pre [1] H9 Hevp HNZp ltac:(rewrite <- Epre; simpl; lia))
    as [Hz C2].
  set (z:=clr 0 (9 * x2 + 26) pre) in *.
  exists (Gq (length pre) z).
  split.
  - unfold z. apply end_fit;[exact M|rewrite Lpre;cbn [length] in Len |- *;lia| |].
    + pose proof (cap_ge1 m 6 M ltac:(lia)).
      pose proof (x2_fit m M). pose proof (cap_mono m m 3 6 ltac:(lia) ltac:(lia)). lia.
    + apply small_pre. rewrite <-Epre.
      constructor;[apply ending2_fit,M|].
      eapply lower_front;[|exact Sm]. lia.
  - split; [| rewrite Lpre in *; simpl length in *; replace (S (length R') - 1) with (length R') by lia;
            apply Yfacts'; lia].
  eapply evstep_trans; [exact S1 |].
  eapply evstep_trans; [exact C1 |].
  eapply evstep_trans; [apply progress_evstep; exact G1 |].
  eapply evstep_trans; [apply progress_evstep; exact K2 |].
  eapply evstep_trans; [apply progress_evstep; exact R1b |].
  eapply evstep_trans; [exact R0b |].
  eapply evstep_trans; [apply progress_evstep; exact X1 |].
  unfold Term. replace (length (t0 + 2 :: R') + 1) with (S (length pre)) by (rewrite Lpre; simpl; lia).
  replace (9 * x2 + 26 :: 3 * X - 4 :: t0 :: R' ++ [1]) with (9 * x2 + 26 :: (pre ++ [2]) ++ [1])
    by (rewrite <- Epre; reflexivity).
  exact C2.
Qed.

Print Assumptions End2_cap.
