(** The two local changes introduced by the H transition. *)
From Roro Require Export ROdd.
Import ListNotations.
Set Default Goal Selector "!".

Lemma peel1 : forall l r,
  0 >> 1 >> 1 >> 0 >> 1 >> l <{{E}} 1 >> 1 >> 1 >> 1 >> r ==[30%nat]=>
  l <{{E}} [1]^^8 *> 0 >> r.
Proof. intros. eapply tpad. { tgo. } nia. Qed.
Lemma peel2 : forall l r,
  0 >> 1 >> 1 >> 0 >> 1 >> 0 >> 1 >> l <{{E}} 1 >> 1 >> 0 >> 0 >> 1 >> 1 >> r ==[75%nat]=>
  l <{{E}} [1]^^11 *> 0 >> 0 >> r.
Proof. intros. eapply tpad. { tgo. } nia. Qed.

Lemma read_one : forall i x r, i<=x ->
  frame (x :: repeat 0%nat i ++ [1%nat]) r ==[((x+1)*(x+1)*75)%nat]=>
  [1]^^(3*x+1-2*i+4) *> 0 >> 1 >> [0;1]^^(2*i) *> const 0 {{F}}> 0 >> 0 >> r.
Proof.
  intros i x r H. eapply tpad.
  { rewrite blk_cons,rb_zeros. cbn [rb]. rewrite zz.
    tfw (t_L1 x 3).
    replace ([1]^^(3+3*x) *> const 0) with ([1]^^(2*i+2+(3*x+1-2*i)) *> 0 >> const 0)
      by (rewrite zero_const;do 2 f_equal;lia).
    tfw t_PASSn. replace (2*i+2) with (S (S (2*i))) by lia.
    tfw (t_P3a (3*x+1-2*i) (S (2*i))). apply tn. reflexivity. }
  nia.
Qed.

Lemma solid : forall a x d r, S a<=x ->
  frame (x :: repeat 0%nat (S a) ++ [1%nat;d+2]) r ==[pulse x]=>
  frame (repeat 2 a ++ [8]) (gap (3*x+2-2*a) (0 >> 0 >> [1]^^d *> r)).
Proof.
  intros a x d r H. eapply tpad.
  { rewrite blk_cons,rb_zeros,blk_twos. cbn [rb]. rewrite zz,pow1_S2.
    tfw (t_L1 x 3).
    replace ([1]^^(3+3*x) *> const 0) with ([1]^^(2*S a+2+(3*x+1-2*S a)) *> 0 >> const 0)
      by (rewrite zero_const;do 2 f_equal;lia).
    tfw t_PASSn. replace (2*S a+2) with (S (S (2*S a))) by lia.
    tfw (t_P3a (3*x+1-2*S a) (S (2*S a))). rewrite p01_cons.
    replace (3*x+1-2*S a+4) with (2+(3*x+1-2*S a+2)) by lia.
    tfw (t_PASSn 2 (3*x+1-2*S a+2) (1 >> [0;1]^^(2*S a) *> const 0)
           (1 >> 1 >> [1]^^d *> r)).
    tfw (t_P3a (3*x+1-2*S a+2) 1). rewrite p01_cons. tfw t_P3b.
    replace (S (3*x+1-2*S a+2+4)) with (S (S (S (S (3*x+2-2*a))))) by lia.
    replace (2*S a) with (S (S (2*a))) by lia.
    rewrite !p01_cons.
    tfw (peel1 (0 >> 1 >> [0;1]^^(2*a) *> const 0)).
    rewrite p01_E. tfw t_P4n. apply t_P5. }
  unfold pulse. nia.
Qed.
