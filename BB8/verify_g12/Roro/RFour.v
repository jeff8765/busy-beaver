(** The two branches of the 1,0,2 rule and the first 212 steps. *)
From Roro Require Export RRebuild REnd.
Import ListNotations.
Set Default Goal Selector "!".

Lemma boot : c0 ==[212%nat]=> blk [2;2;2;1%nat].
Proof.
  unfold blk,frame,rb. eapply tpad. { do 212 tstep. tnrm. } lia.
Qed.

Lemma exit_four : forall i x r, i<=x ->
  frame (x :: repeat 0%nat i ++ [1%nat;0%nat;2]) r ==[((x+1)*(x+1)*400)%nat]=>
  0 >> 1 >> 1 >> [0;1]^^(2*i) *> const 0 <{{E}} 1 >> 1 >> 0 >> 0 >>
       [1]^^(3*x+6-2*i) *> 0 >> 0 >> r.
Proof.
  intros i x r H. eapply tpad.
  { replace (x :: repeat 0%nat i ++ [1%nat;0%nat;2]) with
      (x :: (repeat 0%nat i ++ [1%nat]) ++ [0%nat;2]) by now rewrite <- app_assoc.
    rewrite frame_app. cbn [rb].
    tfw (read_one i x (0 >> 0 >> 0 >> 0 >> 1 >> 1 >> r) H).
    replace (3*x+1-2*i+4) with (4+(3*x+1-2*i)) by lia.
    tfw (t_PASSn 4 (3*x+1-2*i) (1 >> [0;1]^^(2*i) *> const 0) (1 >> 1 >> r)).
    tfw (t_P3a (3*x+1-2*i) 3).
    rewrite p01_cons. tfw t_P3b.
    replace (S(3*x+1-2*i+4)) with (3*x+6-2*i) by lia.
    apply (t_P4 (0 >> 1 >> 1 >> [0;1]^^(2*i) *> const 0)). }
  nia.
Qed.

Lemma major_four : forall k x r, k+4<=x ->
  frame (x :: repeat 0%nat (k+4) ++ [1%nat;0%nat;2]) r ==[pulse x]=>
  frame (13 :: 0%nat :: repeat 2 k ++ [11;3*x+4-2*(k+4);0%nat]) r.
Proof.
  intros k x r H. eapply tpad.
  { tfw (exit_four (k+4) x r H).
    replace (3*x+6-2*(k+4)) with (3*x+4-2*(k+4)+2) by lia.
    rewrite pow1_S2. tfw (left_big k).
    apply tn. rewrite !blk_cons. cbn [rb]. rewrite !rb_twos. reflexivity. }
  unfold pulse. nia.
Qed.

Lemma minor_four : forall x r,
  frame [x;1%nat;0%nat;2;2] r ==[pulse (x+1)]=>
  frame [2;9*x+24;0%nat] r.
Proof.
  intros x r. eapply tpad.
  { tfw (exit_four 0 x (0 >> 0 >> 1 >> 1 >> r) (Nat.le_0_l x)).
    replace (3*x+6-2*0) with (3*x+4+2) by lia.
    rewrite pow1_S2. tfw left11.
    tfw (t_L1 (3*x+4) 11).
    replace (9*x+24) with (11+3*(3*x+4)+3-2*1) by lia.
    apply (t_R0T 1 (11+3*(3*x+4)) 0 r); lia. }
  unfold pulse. nia.
Qed.
