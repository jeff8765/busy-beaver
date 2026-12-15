(** Returns across odd zero gaps. Numbers in square brackets count literal steps. *)
From Roro Require Export RSweep.
Import ListNotations.
Set Default Goal Selector "!".

Lemma shiftOdd : forall i (r:side),
  [0;0]^^i *> 0 >> r = [0]^^(2*i+1) *> r.
Proof.
  induction i;intros;[reflexivity|].
  replace (2*S i+1) with (S (S (2*i+1))) by lia.
  cbn [lpow app Str_app]. rewrite IHi. reflexivity.
Qed.
Definition gap y r := 0 >> [1]^^y *> r.
Lemma time_odd : forall a x y r, S a<=x ->
  frame (x :: repeat 0%nat (S a)) (gap (y+2) r) ==[((x+1)*(x+1)*300)%nat]=>
  [1]^^4 *> const 0 {{F}}> 0 >> 0 >> [1;1;0;0]^^a *>
    [1]^^(3*x+5-2*a) *> 0 >> 0 >> [1]^^y *> r.
Proof.
  intros a x y r H. eapply tpad.
  {
  replace (x :: repeat 0%nat (S a)) with (x :: repeat 0%nat (S a) ++ []) by now rewrite app_nil_r.
  rewrite blk_cons,rb_zeros. cbn [rb]. unfold gap. rewrite shiftOdd,pow1_S2.
  tfw (t_L1 x 3).
  replace ([1]^^(3+3*x) *> const 0) with ([1]^^(2*S a+1+(3*x-2*a)) *> 0 >> const 0)
    by (rewrite zero_const;do 2 f_equal;lia).
  replace (3*x+5-2*a) with (S (3*x-2*a+4)) by lia.
  tfw t_PASSn.
  replace (2*S a+1) with (S (S (2*a+1))) by lia.
  tfw t_P3a. rewrite p01_cons. tfw t_P3b.
  replace (2*a+1) with (S (2*a)) by lia. rewrite p01_cons,p01_2.
  tfw (t_P4 ([0;1;0;1]^^a *> const 0)).
  tfw (t_P4n a). align_tape. apply t_P6. }
  nia.
Qed.

Lemma time_TL : forall r,
  [1]^^4 *> const 0 {{F}}> 0 >> 0 >> 1 >> 1 >> 0 >> 0 >> 1 >> 1 >> r ==[275%nat]=>
  [1]^^3 *> const 0 {{F}}> 0 >> 0 >> [1]^^13 *> 0 >> 0 >> r.
Proof.
  intros. eapply tpad.
  { tfw (t_L1 2 4 (0 >> 0 >> 1 >> 1 >> r)).
    apply (t_R0T 0 10 0 r ltac:(lia)). }
  nia.
Qed.

Lemma odd_short : forall x y d r,
  frame [x] (gap (S y) (0 >> 0 >> [1]^^(d+2) *> r)) ==[pulse (x+S y)]=>
  frame [3*x+3*S y+6;d] r.
Proof.
  intros. eapply tpad.
  { rewrite !blk_cons. cbn [rb]. unfold gap. tfw (t_L1 x 3).
    replace ([1]^^(3+3*x) *> const 0) with ([1]^^(1+(2+3*x)) *> 0 >> const 0)
      by (rewrite zero_const;do 2 f_equal;lia).
    tfw (t_PASSn 1 (2+3*x) (const 0) ([1]^^(S y) *> 0 >> 0 >> [1]^^(d+2) *> r)).
    cbn [lpow app Str_app].
    tfw (t_P3a (2+3*x) 0 (const 0)).
    tfw (t_L1 y (2+3*x+4)).
    replace (3*x+3*S y+6) with (2+3*x+4+3*y+3-2*0) by lia.
    apply (t_R0T 0 (2+3*x+4+3*y) d r);lia. }
  unfold pulse. nia.
Qed.

Lemma odd_one : forall x y r, 1<=x ->
  frame [x;0%nat] (gap (y+4) r) ==[pulse x]=> frame [9*x+22;y] r.
Proof.
  intros x y r H. eapply tpad.
  { replace (y+4) with (y+2+2) by lia.
    tfw (time_odd 0 x (y+2) r H). cbn [lpow app Str_app].
    rewrite blk_cons. cbn [rb].
    tfw (t_L1 (3*x+5-2*0) 4).
    replace (9*x+22) with (4+3*(3*x+5-2*0)+3-2*0) by lia.
    apply (t_R0T 0 (4+3*(3*x+5-2*0)) y r);lia. }
  unfold pulse. nia.
Qed.

Lemma odd_two : forall x y r, 2<=x ->
  frame [x;0%nat;0%nat] (gap (y+2) r) ==[pulse x]=> frame [13;3*x+1;y] r.
Proof.
  intros x y r H. eapply tpad.
  { tfw (time_odd 1 x y r H).
    replace (3*x+5-2*1) with (3*x+1+2) by lia.
    rewrite pow1_S2,blk_cons. cbn [rb].
    apply time_TL. }
  unfold pulse. nia.
Qed.

Lemma odd_many : forall k x y r, k+3<=x ->
  frame (x :: repeat 0%nat (k+3)) (gap (y+2) r) ==[pulse x]=>
  frame (13 :: 0%nat :: repeat 2 k ++ [3*x+1-2*k;y]) r.
Proof.
  intros k x y r H. eapply tpad.
  { replace (k+3) with (S (S (S k))) by lia.
    tfw (time_odd (S (S k)) x y r ltac:(lia)).
    rewrite blk_cons. cbn [rb]. rewrite rb_twos.
    replace (3*x+5-2*S(S k)) with (3*x+1-2*k) by lia.
    cbn [lpow app Str_app rb].
    tfw time_TL. tnrm. }
  unfold pulse. nia.
Qed.
