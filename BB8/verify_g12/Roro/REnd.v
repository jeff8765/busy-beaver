(** Effects at the left blank edge after a singleton is reached. *)
From Roro Require Export ROdd.
Import ListNotations.
Set Default Goal Selector "!".

Lemma left11 : forall r, 0 >> 1 >> 1 >> const 0 <{{E}} 1 >> 1 >> 0 >> 0 >> 1 >> 1 >> r
  ==[90%nat]=> [1]^^11 *> const 0 {{F}}> 0 >> 0 >> r.
Proof. intros. eapply tpad. { tgo. } nia. Qed.

Lemma left5 : forall r, 0 >> 1 >> 1 >> const 0 <{{E}} 1 >> 1 >> r
  ==[20%nat]=> [1]^^5 *> const 0 {{F}}> 0 >> r.
Proof. intros. eapply tpad. { tgo. } nia. Qed.

Lemma pair_walk : forall n r,
  [1]^^n *> const 0 {{F}}> 0 >> 1 >> 1 >> r ==[(2*n+15)%nat]=>
  [1]^^(n+4) *> const 0 {{F}}> 0 >> r.
Proof. intros. eapply tpad. { tgo. } nia. Qed.

Lemma walk : forall k n r,
  [1]^^n *> const 0 {{F}}> 0 >> [1]^^(2*k) *> r ==[(k*(2*n+4*k+15))%nat]=>
  [1]^^(n+4*k) *> const 0 {{F}}> 0 >> r.
Proof.
  induction k;intros.
  - replace (n+4*0) with n by lia. apply tn. reflexivity.
  - replace (2*S k) with (S(S(2*k))) by lia. eapply tpad.
    { tfw (pair_walk n ([1]^^(2*k) *> r)). tfw IHk. tfin. } nia.
Qed.

Lemma centre : forall x d r,
  frame [x;1%nat;d+2] r ==[((x+1)*(x+1)*200)%nat]=>
  [1]^^5 *> const 0 {{F}}> 0 >> [1]^^(3*x+6) *> 0 >> 0 >> [1]^^d *> r.
Proof.
  intros. eapply tpad.
  { rewrite blk_cons. cbn [rb]. rewrite pow1_S2.
    tfw (t_L1 x 3).
    replace ([1]^^(3+3*x) *> const 0) with ([1]^^(2+(3*x+1)) *> 0 >> const 0)
      by (rewrite zero_const;do 2 f_equal;lia).
    tfw (t_PASSn 2 (3*x+1) (const 0) (1 >> 0 >> 0 >> 1 >> 1 >> [1]^^d *> r)).
    tfw (t_P3a (3*x+1) 1).
    replace (3*x+1+4) with (2+(3*x+3)) by lia.
    tfw (t_PASSn 2 (3*x+3) (1 >> const 0) (1 >> 1 >> [1]^^d *> r)).
    tfw (t_P3a (3*x+3) 1). rewrite p01_cons. tfw t_P3b.
    replace (S (3*x+3+4)) with (S (S (3*x+6))) by lia.
    apply left5. }
  nia.
Qed.

Definition finish_at (n d:nat) (r:side) :=
   ([1]^^(n+2) *> const 0) {{stH}}> (0 >> 0 >> [1]^^d *> r).

Lemma edge_halt : forall a d r,
  frame [2*a+1;1%nat;d+2] r ==[pulse (2*a+1)]=>
  finish_at (5+4*(3*a+4)) d r.
Proof.
  intros. eapply tpad.
  { tfw centre. replace (3*(2*a+1)+6) with (S (2*(3*a+4))) by lia.
    assert (A0: forall n q, [1]^^(S n) *> q = [1]^^n *> 1 >> q).
    { intros. symmetry. apply (align_lpow 1 []). }
    rewrite (A0 (2*(3*a+4))).
    tfw walk. unfold finish_at. tstep. tstep. tnrm. }
  unfold pulse. nia.
Qed.

Lemma edge_even : forall a b d r,
  frame [2*a;1%nat;b+3;d+2] r ==[pulse (2*a+(b+3))]=>
  frame [6*(2*a)+3*(b+3)+14;d] r.
Proof.
  intros. eapply tpad.
  { replace (b+3) with (S b+2) by lia.
    rewrite (blk_cons (2*a)). cbn [rb].
    tfw (centre (2*a) (S b) (0 >> 0 >> [1]^^(d+2) *> r)).
    replace (3*(2*a)+6) with (2*(3*a+3)) by lia.
    tfw walk.
    replace ([1]^^(5+4*(3*a+3)) *> const 0) with
      ([1]^^(1+(6*(2*a)+16)) *> 0 >> const 0) by (rewrite zero_const;do 2 f_equal;lia).
    tfw (t_PASSn 1 (6*(2*a)+16) (const 0) ([1]^^(S b) *> 0 >> 0 >> [1]^^(d+2) *> r)).
    tfw (t_P3a (6*(2*a)+16) 0 (const 0) ([1]^^b *> 0 >> 0 >> [1]^^(d+2) *> r)).
    tfw (t_L1 b (6*(2*a)+16+4)).
    replace (6*(2*a)+3*(S b+2)+14) with (6*(2*a)+16+4+3*b+3-2*0) by lia.
    apply (t_R0T 0 (6*(2*a)+16+4+3*b) d r);lia. }
  unfold pulse. nia.
Qed.
