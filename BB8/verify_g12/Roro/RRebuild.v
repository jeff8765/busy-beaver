(** Terminal rebuilds from an even leader followed by k zeros and a 1.
    If the head runs off the written tape it creates N fresh 2-blocks. *)
From Roro Require Export RSingle.
Import ListNotations.
Set Default Goal Selector "!".

Lemma left_four : forall k r,
  0 >> 1 >> 1 >> [0;1]^^(2*(k+2)) *> const 0 <{{E}} 1 >> 1 >> 0 >> 0 >> 1 >> 1 >> r
  ==[(20*k+120)%nat]=>
  [1]^^4 *> const 0 {{F}}> 0 >> 0 >>
    [1;1;0;0]^^k *> [1]^^11 *> 0 >> 0 >> r.
Proof.
  intros. eapply tpad.
  { replace (2*(k+2)) with (S(S(S(S(2*k))))) by lia.
    rewrite !p01_cons, p01_2.
    tfw (peel2 (0 >> 1 >> 0 >> 1 >> [0;1;0;1]^^k *> const 0)).
    tfw (t_P4n (S k) (const 0)). apply t_P6. }
  nia.
Qed.

Lemma left_big : forall k r,
  0 >> 1 >> 1 >> [0;1]^^(2*(k+4)) *> const 0 <{{E}} 1 >> 1 >> 0 >> 0 >> 1 >> 1 >> r
  ==[(20*k+500)%nat]=>
  frame (13 :: 0%nat :: repeat 2 k ++ [11]) (0 >> 0 >> r).
Proof.
  intros. eapply tpad.
  { replace (k+4) with (S(S k)+2) by lia.
    tfw left_four. rewrite blk_cons. cbn [rb]. rewrite rb_twos. cbn [lpow app Str_app rb].
    tfw time_TL. tnrm. }
  nia.
Qed.

Lemma tail_four : forall i y, i<=2*y ->
  blk (2*y :: repeat 0%nat i ++ [1%nat]) ==[((2*y+1)*(2*y+1)*300)%nat]=>
  0 >> 1 >> 1 >> [0;1]^^(2*i) *> const 0 <{{E}}
    1 >> 1 >> 0 >> 0 >> 1 >> 1 >> 0 >> 0 >> [1;1;0;0]^^(3*y-i) *> 1 >> const 0.
Proof.
  intros i y H. unfold blk. eapply tpad.
  { tfw (read_one i (2*y) (const 0) H).
    tfw t_PASSc. tfw t_PEc.
    replace (3*(2*y)+1-2*i+4) with (S (2*(S(S(3*y-i))))) by lia.
    rewrite p01_S,p01_2. tfw (t_P4n (S(S(3*y-i)))). apply tn. reflexivity. }
  nia.
Qed.

Lemma end_twos : forall n, rb (repeat 2%nat n ++ [1%nat]) (const 0) =
  0 >> 0 >> [1;1;0;0]^^n *> 1 >> const 0.
Proof.
  induction n;[reflexivity|].
  simpl repeat. simpl app. simpl rb. rewrite IHn. reflexivity.
Qed.

Lemma rebuild : forall k y, k+4<=2*y ->
  blk (2*y :: repeat 0%nat (k+4) ++ [1%nat]) ==[pulse (2*y)]=>
  blk (13 :: 0%nat :: repeat 2 k ++ 11 :: 0%nat :: repeat 2 (3*y-(k+4)) ++ [1%nat]).
Proof.
  intros k y H. eapply tpad.
  { tfw (tail_four (k+4) y H). tfw (left_big k). apply tn. unfold blk.
    rewrite !blk_cons. cbn [rb]. rewrite !rb_twos. cbn [rb].
    rewrite end_twos. reflexivity. }
  unfold pulse. nia.
Qed.

Lemma rebuild_two : forall y, 2<=y ->
  blk [2*y;0%nat;0%nat;1%nat] ==[pulse (2*y)]=>
  blk (2 :: 38 :: 0%nat :: repeat 2 (3*y-3) ++ [1%nat]).
Proof.
  intros y H. eapply tpad.
  { tfw (tail_four 2 y ltac:(lia)). tfw (left_four 0).
    replace (3*y-2) with (S(3*y-3)) by lia.
    tfw (t_L1 11 4 (0 >> 0 >> 0 >> 0 >> 1 >> 1 >> 0 >> 0 >> [1;1;0;0]^^(3*y-3) *> 1 >> const 0)).
    unfold blk. rewrite blk_cons. cbn [rb]. rewrite end_twos.
    apply (t_R0T 1 37 0 (0 >> 0 >> [1;1;0;0]^^(3*y-3) *> 1 >> const 0));lia. }
  unfold pulse. nia.
Qed.
