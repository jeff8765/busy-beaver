(** maxilism, R4_1 = 1RC1RA_1LA0RG_0RD0LD_0LE0LI_0LF1LE_1RB1LF_0LD0RA_1LG0RF_1LH1RZ.
    Check each sweep directly on the new transition table. *)
From Q9 Require Export Q9Defs Q9Lem.
From BB8 Require Export Individual92.
From Coq Require Export Lia PeanoNat List.
Import ListNotations.
Set Default Goal Selector "!".

Definition boost : TM := fun '(q, s) =>
  match q, s with
  | A, 0 => Some (1, R, C)  | A, 1 => Some (1, R, A)
  | B, 0 => Some (1, L, A)  | B, 1 => Some (0, R, G)
  | C, 0 => Some (0, R, D)  | C, 1 => Some (0, L, D)
  | D, 0 => Some (0, L, E)  | D, 1 => Some (0, L, I)
  | E, 0 => Some (0, L, F)  | E, 1 => Some (1, L, E)
  | F, 0 => Some (1, R, B)  | F, 1 => Some (1, L, F)
  | G, 0 => Some (0, L, D)  | G, 1 => Some (0, R, A)
  | H, 0 => Some (1, L, G)  | H, 1 => Some (0, R, F)
  | I, 0 => Some (1, L, H)  | I, 1 => None
  end.

Definition within c d n := exists k, multistep boost k c d /\ k<=n.
Notation "a '==[' n ']=>' b" := (within a b n) (at level 40).
Lemma tpad : forall a b x y, a ==[x]=> b -> x<=y -> a ==[y]=> b.
Proof. intros a b x y [k [R H]] D. exists k. split;[exact R|lia]. Qed.
Lemma tn : forall a b, a=b -> a ==[0%nat]=> b.
Proof. intros a b ->. exists 0%nat. split;constructor. Qed.
Lemma ts : forall a b c x, a -[ boost ]-> b -> b ==[x]=> c -> a ==[S x]=> c.
Proof. intros a b c x P [k [R H]]. exists (S k). split;[econstructor;eassumption|lia]. Qed.
Lemma tt : forall a b c x y, a ==[x]=> b -> b ==[y]=> c -> a ==[x+y]=> c.
Proof.
  intros a b c x y [k [R H]] [l [Q G]]. exists (k+l).
  split;[eapply multistep_trans;eassumption|lia].
Qed.

Ltac tnrm := apply tn; norm_nat; align_tape; repeat rewrite lpow_merge;
  repeat rewrite zero_const; try reflexivity; lia_refl.
Ltac tstep := eapply ts;[prove_step|simpl_tape].
Ltac tfin := apply tn; try (reflexivity||lia_refl).
Ltac tex := repeat (try solve [tfin];tstep).
Ltac trun := repeat (try solve [tnrm];tstep).
Ltac tfw H := eapply tt; [apply H|].
Lemma t_cr_AR : forall n l r, l {{A}}> [1]^^n *> r ==[(n)%nat]=> [1]^^n *> l {{A}}> r.
Proof.
  induction n; intros. - apply tn. reflexivity. - eapply tpad. { tex. tfw IHn. tnrm. } lia.
Qed.

Lemma t_cr_EL : forall n l r, [1]^^n *> l <{{E}} r ==[(n)%nat]=> l <{{E}} [1]^^n *> r.
Proof.
  induction n; intros. - apply tn. reflexivity. - eapply tpad. { tex. tfw IHn. tnrm. } lia.
Qed.

Lemma t_cr_FL : forall n l r, [1]^^n *> l <{{F}} r ==[(n)%nat]=> l <{{F}} [1]^^n *> r.
Proof.
  induction n; intros. - apply tn. reflexivity. - eapply tpad. { tex. tfw IHn. tnrm. } lia.
Qed.

Lemma t_L1_step : forall n r,
  [1]^^n *> const 0 {{A}}> 0 >> 0 >> 1 >> r ==[(2*n+30)%nat]=> [1]^^(n + 3) *> const 0 {{A}}> 0 >> 0 >> r.
Proof.
  intros. eapply tpad.
  { tstep. tex.
  tfw t_cr_EL. tex. tfw t_cr_AR. trun. }
  nia.
Qed.

Lemma t_L1 : forall m n r,
  [1]^^n *> const 0 {{A}}> 0 >> 0 >> [1]^^m *> r ==[(m*(2*n+3*m+30))%nat]=> [1]^^(n + 3 * m) *> const 0 {{A}}> 0 >> 0 >> r.
Proof.
  induction m; intros.
  - rewrite Nat.mul_0_r, Nat.add_0_r. apply tn. reflexivity.
  - eapply tpad. { simpl lpow. simpl Str_app. eapply tt; [apply t_L1_step |].
    tfw IHm. tfin. } nia.
Qed.

Lemma t_PASS1 : forall M l r,
  [1]^^(S M) *> 0 >> l {{A}}> 0 >> 0 >> 0 >> r ==[(2*M+30)%nat]=> [1]^^M *> 0 >> 0 >> 1 >> l {{A}}> 0 >> 0 >> r.
Proof.
  intros. eapply tpad.
  { tstep. tex.
  tfw t_cr_FL. align_tape. tex. tfw t_cr_AR. trun. }
  nia.
Qed.

Lemma t_PASSn : forall k M l r,
  [1]^^(k + M) *> 0 >> l {{A}}> 0 >> 0 >> [0]^^k *> r ==[(k*(2*M+k+30))%nat]=> [1]^^M *> 0 >> [0;1]^^k *> l {{A}}> 0 >> 0 >> r.
Proof.
  induction k; intros.
  - apply tn. reflexivity.
  - eapply tpad. { simpl Nat.add. simpl lpow at 2. simpl Str_app at 2.
    eapply tt; [apply t_PASS1 |].
    tfw IHk. tnrm. } nia.
Qed.


Ltac tcross := first [tfw t_cr_AR | tfw t_cr_EL | tfw t_cr_FL].
Ltac tgo := repeat (try solve [tnrm]; first [tstep | tcross | (align_tape;tstep)]).

Lemma t_P3a : forall N k l r,
  [1]^^N *> 0 >> [0;1]^^(S k) *> l {{A}}> 0 >> 0 >> 1 >> r ==[(2*N+40)%nat]=> [1]^^(N + 4) *> [0;1]^^k *> l {{A}}> 0 >> 0 >> r.
Proof.
  intros. eapply tpad.
  { tgo. }
  nia.
Qed.

Lemma t_P3b : forall N l r,
  [1]^^N *> 0 >> l {{A}}> 0 >> 0 >> 1 >> r ==[(2*N+40)%nat]=> 0 >> l <{{E}} [1]^^(S N) *> 0 >> 0 >> r.
Proof.
  intros. eapply tpad.
  { tgo. }
  nia.
Qed.

Lemma t_P4 : forall l r, 0 >> 1 >> 0 >> 1 >> l <{{E}} r ==[(40)%nat]=> l <{{E}} 1 >> 1 >> 0 >> 0 >> r.
Proof.
  intros. eapply tpad.
  { tgo. }
  nia.
Qed.

Lemma t_P5 : forall r, 0 >> 1 >> const 0 <{{E}} r ==[(40)%nat]=> [1]^^3 *> const 0 {{A}}> 0 >> 0 >> r.
Proof.
  intros. eapply tpad.
  { tgo. }
  nia.
Qed.

Lemma t_P5x : forall l r, 0 >> 1 >> 1 >> 0 >> l <{{E}} 1 >> 1 >> r ==[(40)%nat]=> [1]^^2 *> 0 >> l {{A}}> 0 >> 0 >> 1 >> r.
Proof.
  intros. eapply tpad.
  { tgo. }
  nia.
Qed.

Lemma t_P5xc : forall r, 0 >> 1 >> 1 >> const 0 <{{E}} 1 >> 1 >> r ==[(40)%nat]=> [1]^^2 *> const 0 {{A}}> 0 >> 0 >> 1 >> r.
Proof.
  intros. rewrite <- zero_const. apply t_P5x.
Qed.

Lemma t_P6 : forall r, const 0 <{{E}} 1 >> 1 >> 0 >> 0 >> r ==[(40)%nat]=> [1]^^4 *> const 0 {{A}}> 0 >> 0 >> r.
Proof.
  intros. eapply tpad.
  { tgo. }
  nia.
Qed.

Lemma t_PE : forall l r, 0 >> l {{A}}> 0 >> 0 >> 0 >> r ==[(40)%nat]=> l <{{E}} 1 >> 0 >> 0 >> 0 >> r.
Proof.
  intros. eapply tpad.
  { tgo. }
  nia.
Qed.

Lemma t_HALTE : forall r,
  0 >> 1 >> 1 >> 1 >> const 0 <{{E}} 1 >> 1 >> 0 >> 0 >> r ==[(40)%nat]=> (0 >> 0 >> 1 >> const 0) {{I}}> 1 >> 0 >> 0 >> 1 >> 0 >> 0 >> r.
Proof.
  intros. eapply tpad.
  { tgo. }
  nia.
Qed.

Lemma t_P4n : forall j l r, [0;1;0;1]^^j *> l <{{E}} r ==[(40*j)%nat]=> l <{{E}} [1;1;0;0]^^j *> r.
Proof.
  induction j; intros.
  - replace (40*0)%nat with 0%nat by lia. apply tn. reflexivity.
  - eapply tpad. { simpl lpow. simpl Str_app. eapply tt; [apply t_P4 |].
    tfw IHj. tnrm. } nia.
Qed.

Lemma t_R0T : forall i n d r, 2 * i + 2 <= n ->
  [1]^^n *> const 0 {{A}}> 0 >> 0 >> [0;0]^^i *> 0 >> 0 >> [1]^^(d + 2) *> r ==[((2*i+2)*(2*n+30)+4*n+40*i+160)%nat]=>
  [1]^^3 *> const 0 {{A}}> 0 >> 0 >> [1;1;0;0]^^i *> [1]^^(n + 3 - 2 * i) *> 0 >> 0 >> [1]^^d *> r.
Proof.
  intros i n d r H. eapply tpad.
  { rewrite zz, pow1_S2.
  replace ([1]^^n *> const 0) with ([1]^^(2 * i + 2 + (n - (2 * i + 2))) *> 0 >> const 0)
    by (rewrite zero_const; do 2 f_equal; lia).
  replace (n + 3 - 2 * i) with (S (n - (2 * i + 2) + 4)) by lia.
  set (M:=n - (2 * i + 2)).
  tfw t_PASSn.
  replace (2 * i + 2) with (S (S (2 * i))) by lia.
  tfw t_P3a. rewrite p01_cons. tfw t_P3b. rewrite p01_E. tfw t_P4n. apply t_P5. }
  nia.
Qed.

Lemma t_MID : forall k r,
  0 >> 1 >> 1 >> [0;1;0;1]^^(S k) *> const 0 <{{E}} 1 >> 1 >> r ==[(40*k+240)%nat]=>
  [1]^^4 *> const 0 {{A}}> 0 >> 0 >> [1;1;0;0]^^k *> [1]^^3 *> 0 >> 0 >> r.
Proof.
  intros. eapply tpad.
  { tfw (t_P5x (1 >> 0 >> 1 >> [0;1;0;1]^^k *> const 0)).
  tfw (t_P3b 2 (1 >> 0 >> 1 >> [0;1;0;1]^^k *> const 0)).
  tfw (t_P4n (S k) (const 0)). apply t_P6. }
  nia.
Qed.

Lemma t_TL : forall r,
  [1]^^4 *> const 0 {{A}}> 0 >> 0 >> 1 >> 1 >> 0 >> 0 >> 1 >> 1 >> r ==[(550)%nat]=>
  [1]^^3 *> const 0 {{A}}> 0 >> 0 >> [1]^^13 *> 0 >> 0 >> r.
Proof.
  intros. eapply tpad.
  { tfw (t_L1 2 4 (0 >> 0 >> 1 >> 1 >> r)).
  apply (t_R0T 0 10 0 r ltac:(lia)). }
  nia.
Qed.

Lemma t_TLR2 : forall V r,
  [1]^^4 *> const 0 {{A}}> 0 >> 0 >> 1 >> 1 >> 1 >> 0 >> 0 >> 0 >> 0 >> [1]^^(V + 2) *> r ==[(900)%nat]=>
  [1]^^3 *> const 0 {{A}}> 0 >> 0 >> 1 >> 1 >> 0 >> 0 >> [1]^^14 *> 0 >> 0 >> [1]^^V *> r.
Proof.
  intros. eapply tpad.
  { tfw (t_L1 3 4 (0 >> 0 >> 0 >> 0 >> [1]^^(V + 2) *> r)).
  apply (t_R0T 1 13 V r ltac:(lia)). }
  nia.
Qed.

Lemma t_HC : forall k x d R, 2 * k + 1 <= 3 * x ->
  blk (x :: repeat 0%nat (S k) ++ 1%nat :: 0%nat :: (d + 2) :: R) ==[((x+1)*(x+1)*600)%nat]=>
  [1]^^4 *> const 0 {{A}}> 0 >> 0 >> [1;1;0;0]^^k *> [1]^^3 *> 0 >> 0 >> 0 >> 0 >>
    [1]^^(3 * x + 4 - 2 * k) *> 0 >> 0 >> [1]^^d *> rblocks R.
Proof.
  intros k x d R H. eapply tpad.
  {
  rewrite blk_cons, rb_zeros. cbn [rblocks]. rewrite zz.
  replace (3 * x + 4 - 2 * k) with (S (3 * x - 1 - 2 * k + 4)) by lia.
  tfw (t_L1 x 3).
  replace ([1]^^(3 + 3 * x) *> const 0) with ([1]^^(2 * S k + 2 + (3 * x - 1 - 2 * k)) *> 0 >> const 0)
    by (rewrite zero_const; do 2 f_equal; lia).
  set (M:=3 * x - 1 - 2 * k).
  tfw (t_PASSn (2 * S k + 2) M (const 0)).
  replace (2 * S k + 2) with (S (S (2 * k + 2))) by lia.
  tfw (t_P3a M (S (2 * k + 2))).
  rewrite p01_cons.
  replace (M + 4) with (4 + M) by lia.
  tfw (t_PASSn 4 M (1 >> [0;1]^^(2 * k + 2) *> const 0)).
  rewrite pow1_S2.
  tfw (t_P3a M 3).
  rewrite p01_cons.
  tfw t_P3b.
  replace (2 * k + 2) with (2 * S k) by lia. rewrite p01_2.
  tfw (t_P4 (0 >> 1 >> 1 >> [0;1;0;1]^^(S k) *> const 0)).
  replace (4 + M) with (M + 4) by lia.
  apply t_MID. }
  nia.
Qed.

Lemma t_PASSc : forall N l,
  [1]^^N *> 0 >> l {{A}}> 0 >> 0 >> const 0 ==[(N*(N+30))%nat]=> 0 >> [0;1]^^N *> l {{A}}> 0 >> 0 >> const 0.
Proof.
  intros. pose proof (t_PASSn N 0 l (const 0)) as H.
  rewrite const_zeros, Nat.add_0_r in H. eapply tpad;[exact H|nia].
Qed.

Lemma t_PEc : forall l, 0 >> l {{A}}> 0 >> 0 >> const 0 ==[(40)%nat]=> l <{{E}} 1 >> const 0.
Proof.
  intros. eapply tpad.
  { tgo. }
  nia.
Qed.
