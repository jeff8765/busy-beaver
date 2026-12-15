(** A quadratic bound, uniform over everything after the leading block.
    These are the actual Q9 rules with an explicit time budget. *)
From Compare Require Export Ticks.
Import ListNotations.
Set Default Goal Selector "!".
Definition pulse (n:nat) := ((n+1)*(n+1)*1000)%nat.
Lemma time_R0 : forall i x d R, i <= x ->
  blk (x :: repeat 0%nat i ++ (d + 2) :: R) ==[(pulse (x))]=> blk (repeat 2 i ++ (3 * x + 6 - 2 * i) :: d :: R).
Proof.
  intros i x d R Hi. eapply tpad.
  {
  rewrite blk_cons, rb_zeros, blk_twos. cbn [rblocks].
  replace (3 * x + 6 - 2 * i) with (3 + 3 * x + 3 - 2 * i) by lia.
  tfw (t_L1 x 3). apply (t_R0T i (3 + 3 * x) d (rblocks R) ltac:(lia)). }
  unfold pulse. nia.
Qed.

Lemma time_R1 : forall x d R,
  blk (x :: 1%nat :: 0%nat :: (d + 2) :: R) ==[(pulse (x))]=> blk (8 :: (3 * x + 4) :: d :: R).
Proof.
  intros x d R. eapply tpad.
  {
  rewrite blk_cons, blk_cons. cbn [rblocks].
  tfw (t_L1 x 3). cbn [lpow app Str_app].
  replace ([1]^^(3 + 3 * x) *> const 0) with ([1]^^(2 + (3 * x + 1)) *> 0 >> const 0)
    by (rewrite zero_const; do 2 f_equal; lia).
  tfw (t_PASSn 2).
  tfw (t_P3a (3 * x + 1) 1).
  replace (3 * x + 1 + 4) with (4 + (3 * x + 1)) by lia.
  tfw (t_PASSn 4 (3 * x + 1) (1 >> const 0)). rewrite pow1_S2.
  tfw (t_P3a (3 * x + 1) 3).
  rewrite p01_cons.
  tfw t_P3b. tfw (t_P4 (0 >> 1 >> 1 >> const 0)). tfw t_P5xc.
  tfw (t_L1 1 2).
  replace (S (3 * x + 1 + 4)) with (3 * x + 4 + 2) by lia.
  apply (t_R0T 0 5 (3 * x + 4) (0 >> 0 >> [1]^^d *> rblocks R) ltac:(lia)). }
  unfold pulse. nia.
Qed.

Lemma time_R2 : forall x d R, 1%nat <= x ->
  blk (x :: 0%nat :: 1%nat :: 0%nat :: (d + 2) :: R) ==[(pulse (x))]=> blk (2 :: 14 :: (3 * x + 2) :: d :: R).
Proof.
  intros x d R Hx. eapply tpad.
  {
  tfw (t_HC 0 x d R ltac:(lia)).
  replace (3 * x + 4 - 2 * 0) with (3 * x + 2 + 2) by lia.
  apply (t_TLR2 (3 * x + 2) (0 >> 0 >> [1]^^d *> rblocks R)). }
  unfold pulse. nia.
Qed.

Lemma time_K2 : forall x d R, 1%nat <= x ->
  blk (x :: 0%nat :: 0%nat :: 1%nat :: 0%nat :: (d + 2) :: R) ==[(pulse (x))]=> blk (13 :: 1%nat :: 0%nat :: (3 * x + 2) :: d :: R).
Proof.
  intros x d R Hx. eapply tpad.
  {
  tfw (t_HC 1 x d R ltac:(lia)).
  replace (3 * x + 4 - 2 * 1) with (3 * x + 2) by lia.
  apply t_TL. }
  unfold pulse. nia.
Qed.

Lemma time_R3 : forall k x d R, 3 <= k -> k <= x ->
  blk (x :: repeat 0%nat k ++ 1%nat :: 0%nat :: (d + 2) :: R) ==[(pulse (x))]=>
  blk (13 :: 0%nat :: repeat 2 (k - 3) ++ 3 :: 0%nat :: (3 * x + 6 - 2 * k) :: d :: R).
Proof.
  intros k x d R Hk Hkx.
  destruct k as [|[|[|j]]]; try lia.
  eapply tpad.
  { tfw (t_HC (S (S j)) x d R ltac:(lia)).
  replace (3 * x + 4 - 2 * S (S j)) with (3 * x + 6 - 2 * S (S (S j))) by lia.
  rewrite (blk_cons 13). cbn [rblocks]. replace (S (S (S j)) - 3) with j by lia.
  rewrite rb_twos. cbn [rblocks]. rewrite <- sh0011.
  apply t_TL. }
  unfold pulse. nia.
Qed.

Lemma time_X1 : forall x d R,
  blk (x :: 1%nat :: (d + 4) :: R) ==[(pulse (x))]=> blk ((9 * x + 26) :: d :: R).
Proof.
  intros x d R. eapply tpad.
  {
  rewrite blk_cons, blk_cons. cbn [rblocks].
  replace (9 * x + 26) with (2 + 3 * S (3 * x + 6) + 3 - 2 * 0) by lia.
  tfw (t_L1 x 3).
  replace ([1]^^(3 + 3 * x) *> const 0) with ([1]^^(2 + (3 * x + 1)) *> 0 >> const 0)
    by (rewrite zero_const; do 2 f_equal; lia).
  tfw (t_PASSn 2).
  tfw (t_P3a (3 * x + 1) 1).
  replace (3 * x + 1 + 4) with (2 + (3 * x + 3)) by lia.
  tfw (t_PASSn 2 (3 * x + 3) (1 >> const 0)).
  replace (d + 4) with (S (d + 3)) by lia.
  tfw (t_P3a (3 * x + 3) 1).
  replace (d + 3) with (S (d + 2)) by lia.
  tfw (t_P3b (3 * x + 3 + 4) (1 >> 1 >> const 0)).
  replace (3 * x + 3 + 4) with (S (3 * x + 6)) by lia.
  tfw t_P5xc.
  tfw (t_L1 (S (3 * x + 6)) 2).
  apply (t_R0T 0 (2 + 3 * S (3 * x + 6)) d (rblocks R) ltac:(lia)). }
  unfold pulse. nia.
Qed.

Lemma time_H : forall x d R,
  blk (x :: 1%nat :: 1%nat :: 0%nat :: (d + 2) :: R) ==[(pulse (x))]=> halt_cfg x d R.
Proof.
  unfold halt_cfg. intros x d R. eapply tpad.
  {
  rewrite blk_cons. cbn [rblocks].
  replace (3 * x + 8) with (S (3 * x + 3 + 4)) by lia.
  tfw (t_L1 x 3).
  replace ([1]^^(3 + 3 * x) *> const 0) with ([1]^^(2 + (3 * x + 1)) *> 0 >> const 0)
    by (rewrite zero_const; do 2 f_equal; lia).
  tfw (t_PASSn 2).
  tfw (t_P3a (3 * x + 1) 1).
  replace (3 * x + 1 + 4) with (2 + (3 * x + 3)) by lia.
  tfw (t_PASSn 2 (3 * x + 3) (1 >> const 0)).
  tfw (t_P3a (3 * x + 3) 1).
  replace (3 * x + 3 + 4) with (4 + (3 * x + 3)) by lia.
  tfw (t_PASSn 4 (3 * x + 3) (1 >> 1 >> const 0)).
  rewrite pow1_S2.
  tfw (t_P3a (3 * x + 3) 3).
  rewrite p01_cons.
  tfw t_P3b.
  tfw (t_P4 (0 >> 1 >> 1 >> 1 >> const 0)).
  replace (4 + (3 * x + 3)) with (3 * x + 3 + 4) by lia.
  apply t_HALTE. }
  unfold pulse. nia.
Qed.

Lemma time_T : forall k y, 3 <= k -> k <= 3 * y ->
  blk ((2 * y) :: repeat 0%nat k ++ [1%nat]) ==[(pulse (2*y))]=>
  blk (13 :: 0%nat :: repeat 2 (k - 3) ++ 3 :: 0%nat :: repeat 2 (3 * y + 1%nat - k) ++ [1%nat]).
Proof.
  intros k y Hk Hky.
  destruct k as [|[|[|j]]]; try lia.
  assert (Hm : exists m, 3 * y + 1 - S (S (S j)) = S m) by (exists (3 * y - S (S (S j))); lia).
  destruct Hm as [m Hm]. rewrite Hm.
  eapply tpad.
  { rewrite blk_cons, rb_zeros. cbn [rblocks]. rewrite zz.
  tfw (t_L1 (2 * y) 3).
  replace ([1]^^(3 + 3 * (2 * y)) *> const 0) with ([1]^^(2 * S (S (S j)) + 2 + (2 * m + 1)) *> 0 >> const 0)
    by (rewrite zero_const; do 2 f_equal; lia).
  tfw (t_PASSn (2 * S (S (S j)) + 2) (2 * m + 1) (const 0)).
  replace (2 * S (S (S j)) + 2) with (S (S (2 * S (S (S j))))) by lia.
  tfw (t_P3a (2 * m + 1) (S (2 * S (S (S j))))).
  rewrite p01_cons.
  replace (2 * m + 1 + 4) with (S (2 * (m + 2))) by lia.
  tfw (t_PASSc (S (2 * (m + 2))) (1 >> [0;1]^^(2 * S (S (S j))) *> const 0)).
  tfw t_PEc.
  rewrite p01_S, !p01_2.
  tfw (t_P4n (m + 2) (0 >> 1 >> 1 >> [0;1;0;1]^^(S (S (S j))) *> const 0)).
  replace (m + 2) with (S (S m)) by lia.
  tfw (t_MID (S (S j)) (0 >> 0 >> [1;1;0;0]^^(S m) *> 1 >> const 0)).
  rewrite (blk_cons 13). cbn [rblocks]. replace (S (S (S j)) - 3) with j by lia.
  rewrite rb_twos. cbn [rblocks]. rewrite rb_twos. cbn [rblocks]. rewrite <- !sh0011.
  apply t_TL. }
  unfold pulse. nia.
Qed.

Lemma time_start : c0 ==[(pulse (0%nat))]=> blk [8; 0%nat; 2; 2; 2; 1%nat].
Proof.
  unfold blk, rblocks. eapply tpad. { cbn [lpow app Str_app]. tex. } unfold pulse. lia.
Qed.

Print Assumptions time_T.
Print Assumptions time_start.
