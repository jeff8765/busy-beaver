(** The block sequence of Q9Abstract, now coupling the two runs
    at every block boundary and bounding the R4_1 time. All counter definitions are shared with Q9. *)
From Coq Require Import ZArith Wf_nat.
From R4 Require Export RPaid.
From Q9 Require Import Q9AbsMath Q9AbsClear Q9Abstract.
Import ListNotations.
Set Default Goal Selector "!".
Local Open Scope nat_scope.

Definition paid_R0 : Prop := forall i x d R, i <= x ->
  blk (x :: repeat 0 i ++ (d + 2) :: R) ==p> blk (repeat 2 i ++ (3 * x + 6 - 2 * i) :: d :: R).
Lemma pay_R0 : paid_R0.
Proof. unfold paid_R0. intros. pose proof Q9Rules.R0_ok as QRun. unfold rule_R0 in QRun. pay time_R0 QRun. Qed.

Definition paid_R1 : Prop := forall x d R,
  blk (x :: 1 :: 0 :: (d + 2) :: R) ==p> blk (8 :: (3 * x + 4) :: d :: R).
Lemma pay_R1 : paid_R1.
Proof. unfold paid_R1. intros. pose proof Q9Rules.R1_ok as QRun. unfold rule_R1 in QRun. pay time_R1 QRun. Qed.

Definition paid_R2 : Prop := forall x d R, 1 <= x ->
  blk (x :: 0 :: 1 :: 0 :: (d + 2) :: R) ==p> blk (2 :: 14 :: (3 * x + 2) :: d :: R).
Lemma pay_R2 : paid_R2.
Proof. unfold paid_R2. intros. pose proof Q9Rules.R2_ok as QRun. unfold rule_R2 in QRun. pay time_R2 QRun. Qed.

Definition paid_K2 : Prop := forall x d R, 1 <= x ->
  blk (x :: 0 :: 0 :: 1 :: 0 :: (d + 2) :: R) ==p> blk (13 :: 1 :: 0 :: (3 * x + 2) :: d :: R).
Lemma pay_K2 : paid_K2.
Proof. unfold paid_K2. intros. pose proof Q9Rules.K2_ok as QRun. unfold rule_K2 in QRun. pay time_K2 QRun. Qed.

Definition paid_R3 : Prop := forall k x d R, 3 <= k -> k <= x ->
  blk (x :: repeat 0 k ++ 1 :: 0 :: (d + 2) :: R) ==p>
  blk (13 :: 0 :: repeat 2 (k - 3) ++ 3 :: 0 :: (3 * x + 6 - 2 * k) :: d :: R).
Lemma pay_R3 : paid_R3.
Proof. unfold paid_R3. intros. pose proof Q9Rules.R3_ok as QRun. unfold rule_R3 in QRun. pay time_R3 QRun. Qed.

Definition paid_X1 : Prop := forall x d R,
  blk (x :: 1 :: (d + 4) :: R) ==p> blk ((9 * x + 26) :: d :: R).
Lemma pay_X1 : paid_X1.
Proof. unfold paid_X1. intros. pose proof Q9Rules.X1_ok as QRun. unfold rule_X1 in QRun. pay time_X1 QRun. Qed.

Definition paid_T : Prop := forall k y, 3 <= k -> k <= 3 * y ->
  blk ((2 * y) :: repeat 0 k ++ [1]) ==p>
  blk (13 :: 0 :: repeat 2 (k - 3) ++ 3 :: 0 :: repeat 2 (3 * y + 1 - k) ++ [1]).
Lemma pay_T : paid_T.
Proof. unfold paid_T. intros. pose proof Q9Rules.T_ok as QRun. unfold rule_T in QRun. pay time_T QRun. Qed.

Definition paid_H : Prop := forall x d R,
  blk (x :: 1 :: 1 :: 0 :: (d + 2) :: R) ==p> halt_cfg x d R.
Lemma pay_H : paid_H.
Proof. unfold paid_H. intros. pose proof Q9Rules.H_ok as QRun. unfold rule_H in QRun. pay time_H QRun. Qed.

Definition paid_start : Prop := c0 ==p> blk [8; 0; 2; 2; 2; 1].
Lemma pay_start : paid_start.
Proof. unfold paid_start. intros. pose proof Q9Start.start_ok as QRun. unfold rule_start in QRun. pay time_start QRun. Qed.

Definition paid_rules := paid_R0 /\ paid_R1 /\ paid_R2 /\ paid_K2 /\ paid_R3 /\ paid_X1 /\ paid_T /\ paid_H /\ paid_start.
Theorem pay_all : paid_rules.
Proof. unfold paid_rules. exact ((conj pay_R0 (conj pay_R1 (conj pay_R2 (conj pay_K2 (conj pay_R3 (conj pay_X1 (conj pay_T (conj pay_H pay_start))))))))). Qed.

Definition p_Gok_prop (n : nat) : Prop := forall X d rest, n <= X -> Nat.Even X ->
  blk (X :: repeat 0 n ++ (d + 2) :: rest) ==p> blk (Gq n X :: repeat 0 n ++ d :: rest).

Lemma p_iterG : forall n, p_Gok_prop n -> forall k X rest, n <= X -> Nat.Even X ->
  blk (X :: repeat 0 n ++ (2 * k) :: rest) ==p> blk (iter k (Gq n) X :: repeat 0 n ++ 0 :: rest).
Proof.
  intros n Hn. induction k as [| k IH]; intros X rest HX HE.
  - rewrite Nat.mul_0_r. apply paid_refl.
  - replace (2 * S k) with (2 * k + 2) by lia.
    eapply paid_trans; [apply Hn; assumption |].
    rewrite iter_S'. apply IH.
    + pose proof (Gq_id n X). lia.
    + apply Gq_even. exact HE.
Qed.

Lemma p_Clear_gen : forall n, (forall k, k < n -> p_Gok_prop k) ->
  forall bs p acc rest, p + length bs <= n -> Forall Nat.Even bs -> Nat.Even acc -> okF p acc bs ->
  blk (acc :: repeat 0 p ++ bs ++ rest) ==p> blk (clr p acc bs :: repeat 0 (p + length bs) ++ rest).
Proof.
  intros n Hn. induction bs as [| b bs IH]; intros p acc rest Hlen Hev Ha Hok.
  - rewrite app_nil_l, Nat.add_0_r. apply paid_refl.
  - inversion Hev as [| ? ? [k Hk] Hev']. subst b.
    destruct Hok as [Hside Hok]. rewrite clr_cons, half2. rewrite half2 in Hok.
    replace (p + length (2 * k :: bs)) with (S p + length bs) by (simpl; lia).
    simpl in Hlen. rewrite <- app_comm_cons.
    destruct k as [| k'].
    + simpl iter. rewrite Nat.mul_0_r, repeat_S_app. apply IH; auto. lia.
    + eapply paid_trans.
      { apply p_iterG; [apply Hn; lia | apply Hside; lia | exact Ha]. }
      rewrite repeat_S_app. apply IH; auto.
      * lia.
      * apply iter_pres; [apply Gq_even | exact Ha].
Qed.

Lemma p_Gok_all : paid_R0 -> forall n, p_Gok_prop n.
Proof.
  intros HR0. induction n as [n IHn] using lt_wf_ind.
  destruct n as [| n'].
  - intros X d rest HX HE. pose proof (HR0 0 X d rest (Nat.le_0_l X)) as R.
    rewrite Gq_0. replace (3 * X + 6 - 2 * 0) with (3 * X + 6) in R by lia. exact R.
  - intros X d rest HX HE. pose proof (HR0 (S n') X d rest HX) as R.
    set (V := 3 * X + 6 - 2 * S n') in R.
    eapply paid_trans; [exact R |].
    assert (Hc := p_Clear_gen (S n') IHn (repeat 2 n' ++ [V]) 0 2 (d :: rest)).
    rewrite <- app_assoc in Hc. simpl app in Hc.
    rewrite length_app, repeat_length in Hc. simpl length in Hc.
    rewrite clr_app_last, clr_rep2, repeat_length in Hc. simpl in Hc.
    rewrite Gq_S. replace (S (n' + 1)) with (S (S n')) in Hc by lia.
    replace (n' + 1) with (S n') in Hc by lia.
    apply Hc.
    + lia.
    + apply Forall_app. split.
      * apply Forall_forall. intros y Hy. apply repeat_spec in Hy. subst y. exists 1. reflexivity.
      * constructor; [| constructor]. destruct HE as [a Ha]. exists (3 * a + 3 - S n'). unfold V. lia.
    + exists 1. reflexivity.
    + apply okF_app_last; [apply okF_rep2 |]. intros _.
      rewrite clr_rep2, repeat_length. pose proof (Hq_ge n'). simpl. lia.
Qed.

Theorem p_Clear : paid_R0 -> forall x bs rest, Nat.Even x -> Forall Nat.Even bs -> NZ bs ->
  (hd 1 bs = 0 -> 1 <= x) ->
  blk (x :: bs ++ rest) ==p> blk (clr 0 x bs :: repeat 0 (length bs) ++ rest) /\
  length bs <= clr 0 x bs /\ Nat.Even (clr 0 x bs).
Proof.
  intros HR0 x bs rest Hx Hev HNZ Hh.
  destruct (okF_NZ bs 0 x Hev HNZ (Nat.le_0_l x) Hh) as [Hok Hlen].
  split; [| split; [exact Hlen | apply clr_even; exact Hx]].
  apply (p_Clear_gen (length bs) (fun k _ => p_Gok_all HR0 k) bs 0 x rest (le_n _) Hev Hx Hok).
Qed.

Theorem p_Clear_top : paid_R0 -> forall x pre rest, Nat.Even x -> Forall Nat.Even pre -> NZ (pre ++ [2]) ->
  (hd 1 (pre ++ [2]) = 0 -> 1 <= x) ->
  exists z, length pre <= z /\
  blk (x :: (pre ++ [2]) ++ rest) ==p> blk (Gq (length pre) z :: repeat 0 (S (length pre)) ++ rest).
Proof.
  intros HR0 x pre rest Hx Hev HNZ Hh.
  assert (Hev2 : Forall Nat.Even (pre ++ [2])).
  { apply Forall_app. split; [exact Hev | constructor; [exists 1; reflexivity | constructor]]. }
  destruct (p_Clear HR0 x (pre ++ [2]) rest Hx Hev2 HNZ Hh) as [Hrun _].
  rewrite clr_app_last, length_app in Hrun. simpl in Hrun.
  assert (Hpre : length pre <= clr 0 x pre).
  { destruct pre as [| b pre'].
    - simpl. lia.
    - apply (okF_NZ (b :: pre') 0 x Hev (NZ_app_l _ _ HNZ) (Nat.le_0_l x)).
      intros E. apply Hh. simpl in *. exact E. }
  exists (clr 0 x pre). split; [exact Hpre |].
  replace (length pre + 1) with (S (length pre)) in Hrun by lia. exact Hrun.
Qed.

Lemma p_R0_iter : paid_R0 -> forall k x c rest,
  blk (x :: (c + 2 * k) :: rest) ==p> blk (iter k (Gq 0) x :: c :: rest).
Proof.
  intros HR0. induction k as [| k IH]; intros x c rest.
  - rewrite Nat.mul_0_r, Nat.add_0_r. apply paid_refl.
  - replace (c + 2 * S k) with ((c + 2 * k) + 2) by lia.
    pose proof (HR0 0 x (c + 2 * k) rest (Nat.le_0_l x)) as R.
    replace (3 * x + 6 - 2 * 0) with (Gq 0 x) in R by (rewrite Gq_0; lia).
    eapply paid_trans; [apply R |].
    rewrite iter_S'. apply IH.
Qed.

Lemma p_P0 : paid_R0 -> forall d rest, blk (13 :: 0 :: (d + 2) :: rest) ==p> blk (x1 :: 1 :: d :: rest).
Proof.
  intros HR0 d rest. pose proof (HR0 1 13 d rest ltac:(lia)) as R.
  eapply paid_trans; [apply R |].
  exact (p_R0_iter HR0 21 2 1 (d :: rest)).
Qed.

Lemma p_S_round : paid_rules -> forall j T s, TI T s ->
  exists T', blk (S_l (j + 3) T) ==p> blk (S_l j T') /\ TI T' s /\ length T' = S (length T).
Proof.
  intros Hall j T s HT. destruct Hall as (HR0 & HR1 & HR2 & HK2 & HR3 & HX1 & HT0 & HH & HS).
  destruct HT as (t0 & R' & ET & Hev & HNZ & [u Hu] & Hs).
  set (E := 3 * x1 + 4). assert (HE : Nat.Even E) by apply even3p4, x1_even.
  set (L := T ++ [1]).
  assert (S1 : blk (S_l (j + 3) T) ==p> blk (8 :: E :: 0 :: 2 :: repeat 2 j ++ 3 :: 0 :: L)).
  { unfold S_l. fold L. replace (j + 3) with (S (S (S j))) by lia.
    eapply paid_trans; [apply (p_P0 HR0 0) |].
    exact (HR1 x1 0 (2 :: repeat 2 j ++ 3 :: 0 :: L)). }
  set (bs := E :: 0 :: repeat 2 (S j)).
  assert (Hbs : Forall Nat.Even bs).
  { unfold bs. constructor; [exact HE |]. constructor; [exists 0; reflexivity |].
    apply Forall_forall. intros y Hy. apply repeat_spec in Hy. subst y. exists 1. reflexivity. }
  assert (HNZb : NZ bs).
  { unfold bs. apply NZ_cons; [apply NZ_cons; [apply NZ_rep2 | simpl; lia] | unfold E; lia]. }
  destruct (p_Clear HR0 8 bs (3 :: 0 :: L) ltac:(exists 4; reflexivity) Hbs HNZb ltac:(unfold bs, E; simpl; lia))
    as [C1 [Z1 Z2]].
  set (Z := clr 0 8 bs) in *.
  assert (Lbs : length bs = j + 3) by (unfold bs; simpl; rewrite repeat_length; lia).
  rewrite Lbs in C1, Z1.
  pose proof (p_Gok_all HR0 (j + 3) Z 1 (0 :: L) Z1 Z2) as G1.
  set (Z' := Gq (j + 3) Z) in G1.
  assert (HZ' : j + 5 <= Z') by (pose proof (Gq_ge_k2 (j + 3) Z); unfold Z'; lia).
  assert (HZ'e : Nat.Even Z') by (apply Gq_even; exact Z2).
  pose proof (HR3 (j + 3) Z' t0 (R' ++ [1]) ltac:(lia) ltac:(lia)) as R3.
  replace (j + 3 - 3) with j in R3 by lia.
  set (W := 3 * Z' + 6 - 2 * (j + 3)) in R3.
  exists (W :: t0 :: R'). split; [| split].
  - eapply paid_trans; [exact S1 |].
    eapply paid_trans; [exact C1 |].
    eapply paid_trans; [exact G1 |].
    unfold L. rewrite ET. exact R3.
  - exists (W - 2), (t0 :: R'). split; [unfold W; f_equal; lia |].
    split; [| split; [| split; [exists ((W - 2) :: u); rewrite Hu; reflexivity | exact Hs]]].
    + constructor; [| rewrite ET in Hev; inversion Hev as [| ? ? [a Ha] Hev']; constructor; auto].
      * destruct HZ'e as [a Ha]. exists (3 * a + 3 - (j + 3)). unfold W. lia.
      * exists (a - 1). lia.
    + apply NZ_cons; [exact HNZ | unfold W; lia].
  - rewrite ET. reflexivity.
Qed.

Lemma p_S_rounds : paid_rules -> forall r j0 T s, TI T s ->
  exists T', blk (S_l (3 * r + j0) T) ==p> blk (S_l j0 T') /\ TI T' s /\ length T' = length T + r.
Proof.
  intros Hall. induction r as [| r IH]; intros j0 T s HT.
  - exists T. split; [apply paid_refl | split; [exact HT | lia]].
  - replace (3 * S r + j0) with ((3 * r + j0) + 3) by lia.
    destruct (p_S_round Hall (3 * r + j0) T s HT) as [T1 [R1 [HT1 L1]]].
    destruct (IH j0 T1 s HT1) as [T2 [R2 [HT2 L2]]].
    exists T2. split; [eapply paid_trans; eassumption | split; [exact HT2 | lia]].
Qed.

Lemma p_End0 : paid_rules -> forall T s, TI T s ->
  exists c n, blk (S_l 0 T) ==p> c /\ halted tm c /\ ones c n /\ 2 * s < n.
Proof.
  intros Hall T s HT. destruct Hall as (HR0 & HR1 & HR2 & HK2 & HR3 & HX1 & HT0 & HH & HS).
  destruct HT as (t0 & R' & ET & Hev & HNZ & [u Hu] & Hs).
  exists (halt_cfg x1 t0 (R' ++ [1])), (3 * x1 + 11 + t0 + list_sum (R' ++ [1])).
  split; [| split; [apply halt_cfg_halted | split; [apply ones_halt |]]].
  - unfold S_l. rewrite ET. simpl repeat.
    eapply paid_trans; [apply (p_P0 HR0 1) |]. exact (HH x1 t0 (R' ++ [1])).
  - assert (E : list_sum (t0 :: R') = list_sum u + 2 * s) by (rewrite Hu, list_sum_app, list_sum_rep2; reflexivity).
    rewrite list_sum_app. simpl in E. simpl. lia.
Qed.

Lemma p_End1 : paid_rules -> forall T s, TI T s ->
  exists Y', blk (S_l 1 T) ==p> Term Y' (length T + 2) /\ f_omega (length T) <= Y' /\
  6 * S (length T) + 2 <= Y' /\ exists N, Y' + 3 = 5 * 3 ^ N.
Proof.
  intros Hall T s HT. destruct Hall as (HR0 & HR1 & HR2 & HK2 & HR3 & HX1 & HT0 & HH & HS).
  destruct HT as (t0 & R' & ET & Hev & HNZ & [u Hu] & Hs).
  set (E := 3 * x1 + 4). assert (HE : Nat.Even E) by apply even3p4, x1_even.
  assert (S1 : blk (S_l 1 T) ==p> blk (8 :: E :: 1 :: 0 :: T ++ [1])).
  { unfold S_l. simpl repeat.
    eapply paid_trans; [apply (p_P0 HR0 0) |].
    exact (HR1 x1 1 (0 :: T ++ [1])). }
  destruct (p_Clear HR0 8 [E] (1 :: 0 :: T ++ [1]) ltac:(exists 4; reflexivity)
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
  destruct (p_Clear_top HR0 2 pre [1] ltac:(exists 1; reflexivity) Hevp HNZp ltac:(rewrite <- Epre; simpl; lia))
    as [z [Hz C2]].
  exists (Gq (length pre) z). split; [| rewrite Lpre in *; simpl length in *; apply Yfacts'; lia].
  eapply paid_trans; [exact S1 |].
  eapply paid_trans; [exact C1 |].
  eapply paid_trans; [exact R2 |].
  unfold Term. replace (length (t0 + 2 :: R') + 2) with (S (length pre)) by (rewrite Lpre; simpl; lia).
  replace (2 :: 14 :: (3 * Z + 2) :: t0 :: R' ++ [1]) with (2 :: (pre ++ [2]) ++ [1])
    by (rewrite <- Epre; reflexivity).
  exact C2.
Qed.

Lemma p_End2 : paid_rules -> forall T s, TI T s ->
  exists Y', blk (S_l 2 T) ==p> Term Y' (length T + 1) /\ f_omega (length T - 1) <= Y' /\
  6 * length T + 2 <= Y' /\ exists N, Y' + 3 = 5 * 3 ^ N.
Proof.
  intros Hall T s HT. destruct Hall as (HR0 & HR1 & HR2 & HK2 & HR3 & HX1 & HT0 & HH & HS).
  destruct HT as (t0 & R' & ET & Hev & HNZ & [u Hu] & Hs).
  set (E := 3 * x1 + 4). assert (HE : Nat.Even E) by apply even3p4, x1_even.
  assert (S1 : blk (S_l 2 T) ==p> blk (8 :: E :: 0 :: 3 :: 0 :: T ++ [1])).
  { unfold S_l. simpl repeat.
    eapply paid_trans; [apply (p_P0 HR0 0) |].
    exact (HR1 x1 0 (3 :: 0 :: T ++ [1])). }
  destruct (p_Clear HR0 8 [E; 0] (3 :: 0 :: T ++ [1]) ltac:(exists 4; reflexivity)
              ltac:(constructor; [exact HE | constructor; [exists 0; reflexivity | constructor]])
              ltac:(simpl; unfold E; lia) ltac:(simpl; unfold E; lia))
    as [C1 [Z1 Z2]].
  set (Z := clr 0 8 [E; 0]) in *. simpl in Z1.
  pose proof (p_Gok_all HR0 2 Z 1 (0 :: T ++ [1]) Z1 Z2) as G1.
  set (X := Gq 2 Z) in G1.
  assert (HX : 2 <= X) by (pose proof (Gq_ge_k2 2 Z); unfold X; lia).
  assert (HXe : Nat.Even X) by (apply Gq_even; exact Z2).
  rewrite ET in Hev. inversion Hev as [| ? ? Ht0 Hev']. subst.
  pose proof (HK2 X t0 (R' ++ [1]) ltac:(lia)) as K2.
  pose proof (HR1 13 (3 * X) (t0 :: R' ++ [1])) as R1b.
  pose proof (p_R0_iter HR0 21 8 1 (3 * X :: t0 :: R' ++ [1])) as R0b. fold x2 in R0b.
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
  destruct (p_Clear_top HR0 (9 * x2 + 26) pre [1] H9 Hevp HNZp ltac:(rewrite <- Epre; simpl; lia))
    as [z [Hz C2]].
  exists (Gq (length pre) z).
  split; [| rewrite Lpre in *; simpl length in *; replace (S (length R') - 1) with (length R') by lia;
            apply Yfacts'; lia].
  eapply paid_trans; [exact S1 |].
  eapply paid_trans; [exact C1 |].
  eapply paid_trans; [exact G1 |].
  eapply paid_trans; [exact K2 |].
  eapply paid_trans; [exact R1b |].
  eapply paid_trans; [exact R0b |].
  eapply paid_trans; [exact X1 |].
  unfold Term. replace (length (t0 + 2 :: R') + 1) with (S (length pre)) by (rewrite Lpre; simpl; lia).
  replace (9 * x2 + 26 :: 3 * X - 4 :: t0 :: R' ++ [1]) with (9 * x2 + 26 :: (pre ++ [2]) ++ [1])
    by (rewrite <- Epre; reflexivity).
  exact C2.
Qed.

Lemma p_Epoch_start : paid_rules -> forall y K, 3 <= K -> 3 * K <= 2 * y ->
  Term (2 * y) K ==p> blk (S_l (K - 3) (repeat 2 (3 * y + 1 - K))) /\ TI (repeat 2 (3 * y + 1 - K)) (3 * y - K).
Proof.
  intros Hall y K HK HKy. pose proof Hall as (HR0 & HR1 & HR2 & HK2 & HR3 & HX1 & HT0 & HH & HS).
  split.
  - exact (HT0 K y HK ltac:(lia)).
  - replace (3 * y - K) with (3 * y + 1 - K - 1) by lia. apply TI_init. lia.
Qed.

Lemma p_Epoch_0 : paid_rules -> forall y K q, K = 3 * q + 3 -> 3 * K <= 2 * y ->
  exists c n, Term (2 * y) K ==p> c /\ halted tm c /\ ones c n /\ 2 * y < n.
Proof.
  intros Hall y K q EK HKy.
  destruct (p_Epoch_start Hall y K ltac:(lia) HKy) as [R1 HT].
  replace (K - 3) with (3 * q + 0) in R1 by lia.
  destruct (p_S_rounds Hall q 0 _ _ HT) as [T' [R2 [HT' _]]].
  destruct (p_End0 Hall T' _ HT') as (c & n & R3 & Hc & Ho & Hn).
  exists c, n. split; [| split; [exact Hc | split; [exact Ho | lia]]].
  eapply paid_trans; [exact R1 |]. eapply paid_trans; [exact R2 | exact R3].
Qed.

Lemma p_Epoch_1 : paid_rules -> forall y K q, K = 3 * q + 4 -> 3 * K <= 2 * y ->
  exists Y', Term (2 * y) K ==p> Term Y' (3 * y - 2 * q - 1) /\ f_omega (3 * y - 2 * q - 3) <= Y' /\
  6 * (3 * y - 2 * q - 2) + 2 <= Y' /\ exists N, Y' + 3 = 5 * 3 ^ N.
Proof.
  intros Hall y K q EK HKy.
  destruct (p_Epoch_start Hall y K ltac:(lia) HKy) as [R1 HT].
  replace (K - 3) with (3 * q + 1) in R1 by lia.
  destruct (p_S_rounds Hall q 1 _ _ HT) as [T' [R2 [HT' LT']]].
  rewrite repeat_length in LT'.
  destruct (p_End1 Hall T' _ HT') as (Y' & R3 & B1 & B2 & B3).
  exists Y'. rewrite LT' in R3, B1, B2.
  replace (3 * y + 1 - K + q + 2) with (3 * y - 2 * q - 1) in R3 by lia.
  replace (3 * y + 1 - K + q) with (3 * y - 2 * q - 3) in B1 by lia.
  split; [| split; [exact B1 | split; [lia | exact B3]]].
  eapply paid_trans; [exact R1 |]. eapply paid_trans; [exact R2 | exact R3].
Qed.

Lemma p_Epoch_2 : paid_rules -> forall y K q, K = 3 * q + 5 -> 3 * K <= 2 * y ->
  exists Y', Term (2 * y) K ==p> Term Y' (3 * y - 2 * q - 3) /\ f_omega (3 * y - 2 * q - 5) <= Y' /\
  6 * (3 * y - 2 * q - 4) + 2 <= Y' /\ exists N, Y' + 3 = 5 * 3 ^ N.
Proof.
  intros Hall y K q EK HKy.
  destruct (p_Epoch_start Hall y K ltac:(lia) HKy) as [R1 HT].
  replace (K - 3) with (3 * q + 2) in R1 by lia.
  destruct (p_S_rounds Hall q 2 _ _ HT) as [T' [R2 [HT' LT']]].
  rewrite repeat_length in LT'.
  destruct (p_End2 Hall T' _ HT') as (Y' & R3 & B1 & B2 & B3).
  exists Y'. rewrite LT' in R3, B1, B2.
  replace (3 * y + 1 - K + q + 1) with (3 * y - 2 * q - 3) in R3 by lia.
  replace (3 * y + 1 - K + q - 1) with (3 * y - 2 * q - 5) in B1 by lia.
  split; [| split; [exact B1 | split; [lia | exact B3]]].
  eapply paid_trans; [exact R1 |]. eapply paid_trans; [exact R2 | exact R3].
Qed.

Lemma p_Descent : paid_rules -> forall a y K N (s : Z),
  2 * y + 3 = 5 * 3 ^ N -> a <= N -> 3 <= K -> 3 * K <= 2 * y ->
  (2 * Z.of_nat K + 5 = Z.of_nat (3 ^ a) * (3 * s + 2))%Z ->
  exists c n, Term (2 * y) K ==p> c /\ halted tm c /\ ones c n /\ iter a f_omega (2 * y) < n.
Proof.
  intros Hall. induction a as [| a IH]; intros y K N s EY HaN HK HKy Eu.
  - rewrite Nat.pow_0_r in Eu.
    assert (Eq : exists q, K = 3 * q + 3).
    { exists (K / 3 - 1). pose proof (Nat.div_mod K 3 ltac:(lia)). pose proof (Nat.mod_upper_bound K 3 ltac:(lia)).
      lia. }
    destruct Eq as [q Eq].
    destruct (p_Epoch_0 Hall y K q Eq HKy) as (c & n & R & Hc & Ho & Hn).
    exists c, n. simpl. auto.
  - rewrite Nat.pow_succ_r' in Eu.
    assert (Eq : exists q, K = 3 * q + 5).
    { exists (K / 3 - 1). pose proof (Nat.div_mod K 3 ltac:(lia)). pose proof (Nat.mod_upper_bound K 3 ltac:(lia)).
      set (P := Z.of_nat (3 ^ a)) in Eu. rewrite Nat2Z.inj_mul in Eu.
      assert (HKm : (2 * Z.of_nat K + 5 = 3 * (P * (3 * s + 2)))%Z) by (rewrite Eu; lia).
      lia. }
    destruct Eq as [q Eq].
    destruct (p_Epoch_2 Hall y K q Eq HKy) as (Y' & R1 & B1 & B2 & [N' EN']).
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
    exists c, n. split; [eapply paid_trans; eassumption | split; [exact Hc | split; [exact Ho |]]].
    rewrite iter_S'. pose proof (iter_mono_x f_omega f_omega_mono a (f_omega (2 * y)) (2 * y') ltac:(lia)). lia.
Qed.

Lemma p_first_epochs : paid_rules -> forall y1 N1, 2 * y1 + 3 = 5 * 3 ^ N1 -> 1 <= N1 -> 6 <= y1 ->
  exists c n, Term (2 * y1) 4 ==p> c /\ halted tm c /\ ones c n /\ iter (N1 + 2) f_omega (2 * y1) < n.
Proof.
  intros Hall y1 N1 EY1 HN1 Hy1.
  (* y1 = 3 w *)
  assert (E1 : 3 ^ N1 = 3 * 3 ^ (N1 - 1)) by (rewrite <- Nat.pow_succ_r'; f_equal; lia).
  set (A := 3 ^ (N1 - 1)) in E1.
  assert (Hw : exists w, y1 = 3 * w) by (exists (y1 / 3); pose proof (Nat.div_mod y1 3 ltac:(lia));
                                          pose proof (Nat.mod_upper_bound y1 3 ltac:(lia)); lia).
  destruct Hw as [w Ew].
  (* epoch 1: K = 4 *)
  destruct (p_Epoch_1 Hall y1 4 0 eq_refl ltac:(lia)) as (Y2 & R1 & B1 & B2 & [N2 EN2]).
  destruct (half_of_form Y2 N2 EN2) as [y2 Ey2]. subst Y2.
  replace (3 * y1 - 2 * 0 - 1) with (3 * (3 * w - 2) + 5) in R1 by lia.
  (* epoch 2 *)
  destruct (p_Epoch_2 Hall y2 (3 * (3 * w - 2) + 5) (3 * w - 2) eq_refl ltac:(lia)) as (Y3 & R2 & C1 & C2 & [N3 EN3]).
  destruct (half_of_form Y3 N3 EN3) as [y3 Ey3]. subst Y3.
  replace (3 * y2 - 2 * (3 * w - 2) - 3) with (3 * (y2 - 2 * w - 1) + 4) in R2 by lia.
  (* epoch 3 *)
  destruct (p_Epoch_1 Hall y3 (3 * (y2 - 2 * w - 1) + 4) (y2 - 2 * w - 1) eq_refl ltac:(lia))
    as (Y4 & R3 & D1 & D2 & [N4 EN4]).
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
  destruct (p_Descent Hall (N1 - 1) y4 K4 N4 s EN4 ltac:(lia) ltac:(lia) ltac:(lia) Eu)
    as (c & n & R4 & Hc & Ho & Hn).
  exists c, n. split; [| split; [exact Hc | split; [exact Ho |]]].
  - eapply paid_trans; [exact R1 |]. eapply paid_trans; [exact R2 |].
    eapply paid_trans; [exact R3 | exact R4].
  - replace (N1 + 2) with ((N1 - 1) + 3) by lia. rewrite iter_add.
    apply (Nat.le_lt_trans _ (iter (N1 - 1) f_omega (2 * y4))); [| exact Hn].
    apply iter_mono_x; [apply f_omega_mono |].
    change (iter 3 f_omega (2 * (3 * w))) with (f_omega (f_omega (f_omega (2 * (3 * w))))).
    pose proof (f_omega_mono _ _ (Nat.le_trans _ _ _ G1 B1)) as M1.
    pose proof (f_omega_mono _ _ (Nat.le_trans _ _ _ M1 (Nat.le_trans _ _ _ G2 C1))) as M2.
    exact (Nat.le_trans _ _ _ M2 (Nat.le_trans _ _ _ G3 D1)).
Qed.

Lemma p_start_terminal : paid_rules ->
  exists y1 N1, c0 ==p> Term (2 * y1) 4 /\ 2 * y1 + 3 = 5 * 3 ^ N1 /\ f 3 (f 2 16) <= N1 /\ 6 <= y1.
Proof.
  intros Hall. pose proof Hall as (HR0 & HR1 & HR2 & HK2 & HR3 & HX1 & HT0 & HH & HS).
  destruct (p_Clear HR0 8 [0; 2; 2; 2] [1] ltac:(exists 4; reflexivity)
              ltac:(repeat constructor; [exists 0 | exists 1 | exists 1 | exists 1]; reflexivity)
              ltac:(simpl; lia) ltac:(intros; lia)) as [C _].
  assert (EY : clr 0 8 [0; 2; 2; 2] = Gq 3 (Gq 2 (Gq 1 8))) by reflexivity.
  rewrite EY in C.
  set (Z := Gq 2 (Gq 1 8)) in *.
  assert (HZ : 6 <= Z) by (pose proof (Gq_ge6 2 (Gq 1 8)); unfold Z; lia).
  destruct (Gq_split 2 Z HZ) as [v [Ev Hv]].
  pose proof (f_id 3 Z).
  destruct (G_form 2 v ltac:(lia) ltac:(lia)) as [N1 [EN1 HvN]].
  rewrite <- Ev in EN1.
  destruct (half_of_form _ _ EN1) as [y1 Ey1].
  pose proof (Gq_ge6 3 Z).
  exists y1, N1. split; [| split; [rewrite <- Ey1; exact EN1 | split; [| lia]]].
  - eapply paid_trans; [exact HS |]. unfold Term. rewrite <- Ey1. exact C.
  - (* f 3 (f 2 16) <= f 3 Z <= v <= N1 *)
    assert (H16 : 16 <= Gq 1 8) by (pose proof (G_f 1 8 ltac:(lia)) as Hg; rewrite f1 in Hg; lia).
    assert (HfZ : f 2 (Gq 1 8) <= Z) by (apply G_f; lia).
    exact (Nat.le_trans _ _ _ (f_mono 3 _ _ (Nat.le_trans _ _ _ (f_mono 2 _ _ H16) HfZ))
             (Nat.le_trans _ _ _ Hv HvN)).
Qed.

Theorem p_q9_score_from_rules : paid_rules ->
  exists c N, c0 ==p> c /\ halted tm c /\ ones c N /\ f_omega1 (f 3 (f 2 16)) < N.
Proof.
  intros Hall.
  destruct (p_start_terminal Hall) as (y1 & N1 & R0 & EY1 & HM & Hy1).
  assert (HN1 : 1 <= N1) by (pose proof (f_id 3 (f 2 16)); pose proof (f_id 2 16); lia).
  destruct (p_first_epochs Hall y1 N1 EY1 HN1 Hy1) as (c & n & R & Hc & Ho & Hn).
  exists c, n. split; [eapply paid_trans; eassumption | split; [exact Hc | split; [exact Ho |]]].
  apply (Nat.le_lt_trans _ _ _ (f_omega1_mono _ _ HM)).
  apply (Nat.le_lt_trans _ (iter (N1 + 2) f_omega (2 * y1))); [| exact Hn].
  unfold f_omega1.
  assert (HY : N1 <= 2 * y1).
  { pose proof (Nat.pow_gt_lin_r 3 N1 ltac:(lia)). lia. }
  transitivity (iter N1 f_omega (2 * y1)).
  - apply iter_mono_x; [apply f_omega_mono | exact HY].
  - apply iter_mono_n; [apply f_omega_id | lia].
Qed.

Print Assumptions pay_all.
Print Assumptions p_q9_score_from_rules.
