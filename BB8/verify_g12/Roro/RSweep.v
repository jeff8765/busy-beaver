(** The December 2026 machine of roromachine14.  F is the right-moving
    scanning state.  The elementary sweeps share code with Q9. *)
From BB8 Require Export Individual82.
From Coq Require Export Lia PeanoNat List.
Import ListNotations.
Set Default Goal Selector "!".

Definition tm : TM := fun '(q,s) =>
 match q,s with
 | A,0 => Some (1,R,B) | A,1 => Some (1,L,A)
 | B,0 => Some (1,R,F) | B,1 => Some (0,R,G)
 | C,0 => Some (0,R,D) | C,1 => Some (1,R,stH)
 | D,0 => Some (0,L,E) | D,1 => Some (0,L,D)
 | E,0 => Some (0,L,A) | E,1 => Some (1,L,E)
 | F,0 => Some (1,R,C) | F,1 => Some (1,R,F)
 | G,0 => Some (0,L,D) | G,1 => Some (0,R,F)
 | stH,0 => None | stH,1 => Some (0,L,E)
 end.
Notation "c --> c'" := (c -[ tm ]-> c') (at level 40).

Fixpoint rb (bs:list nat) (r:side) : side :=
  match bs with
  | [] => r
  | b::t => 0 >> 0 >> [1]^^b *> rb t r
  end.
Definition frame (bs:list nat) (r:side) : Q * tape :=
  match bs with
  | [] => (1 >> 1 >> 1 >> const 0) {{F}}> (0 >> 0 >> r)
  | b::t => (1 >> 1 >> 1 >> const 0) {{F}}> (0 >> 0 >> [1]^^b *> rb t r)
  end.
Definition blk l := frame l (const 0).
Lemma rb_app : forall m n r, rb (m++n) r=rb m (rb n r).
Proof. induction m;intros;[reflexivity|simpl;rewrite IHm;reflexivity]. Qed.
Lemma frame_app : forall x m n r, frame (x::m++n) r=frame (x::m) (rb n r).
Proof. intros. cbn [frame]. rewrite rb_app. reflexivity. Qed.
Lemma align_lpow : forall (x : Sym) xs ys n,
  (x::xs)^^n *> x >> ys = x >> (xs ++ [x])^^n *> ys.
Proof.
  induction n.
  - reflexivity.
  - simpl. repeat rewrite Str_app_assoc. rewrite IHn. reflexivity.
Qed.

Lemma align_lpow_const : forall (x : Sym) xs n,
  (x::xs)^^n *> const x = x >> (xs ++ [x])^^n *> const x.
Proof. intros. rewrite const_unfold at 1. apply align_lpow. Qed.

Ltac align_tape := repeat ((rewrite align_lpow || rewrite align_lpow_const); simpl app).
Ltac norm_nat := repeat progress (rewrite ?Nat.add_succ_r, ?Nat.add_0_r; simpl).

Lemma lpow_merge : forall (xs : list Sym) n m Y, xs^^n *> xs^^m *> Y = xs^^(n + m) *> Y.
Proof. intros. rewrite lpow_add, Str_app_assoc. reflexivity. Qed.

Lemma zero_const : (0 >> const 0 : side) = const 0.
Proof. symmetry. apply const_unfold. Qed.

Lemma pow1_S2 : forall d (s : side), [1]^^(d + 2) *> s = 1 >> 1 >> [1]^^d *> s.
Proof. intros. replace (d + 2) with (S (S d)) by lia. reflexivity. Qed.

Lemma zz : forall i (s : side), [0;0]^^i *> 0 >> 0 >> s = [0]^^(2 * i + 2) *> s.
Proof.
  induction i; intros.
  - reflexivity.
  - replace (2 * S i + 2) with (S (S (2 * i + 2))) by lia.
    cbn [lpow app Str_app]. rewrite IHi. reflexivity.
Qed.

Lemma p01_2 : forall i (s : side), [0;1]^^(2 * i) *> s = [0;1;0;1]^^i *> s.
Proof.
  induction i; intros.
  - reflexivity.
  - replace (2 * S i) with (S (S (2 * i))) by lia. cbn [lpow app Str_app]. rewrite IHi. reflexivity.
Qed.

Lemma p01_S : forall k (s : side), [0;1]^^(S k) *> s = [0;1]^^k *> 0 >> 1 >> s.
Proof. intros. change (0 >> 1 >> s) with ([0;1] *> s). rewrite lpow_shift'. reflexivity. Qed.

Lemma rb_zeros : forall i L r, rb (repeat 0%nat i ++ L) r = [0;0]^^i *> rb L r.
Proof. induction i; intros. - reflexivity. - simpl. rewrite IHi. reflexivity. Qed.

Lemma rb_twos : forall i L r, rb (repeat 2%nat i ++ L) r = [0;0;1;1]^^i *> rb L r.
Proof. induction i; intros. - reflexivity. - simpl. rewrite IHi. reflexivity. Qed.

Lemma blk_cons : forall x L r, frame (x :: L) r = [1]^^3 *> const 0 {{F}}> 0 >> 0 >> [1]^^x *> rb L r.
Proof. reflexivity. Qed.

Lemma twos_shift : forall i (X : side),
  1 >> 1 >> [0;0;1;1]^^i *> 0 >> 0 >> X = [1;1;0;0]^^(S i) *> X.
Proof.
  induction i; intros.
  - reflexivity.
  - cbn [lpow app Str_app]. rewrite IHi. reflexivity.
Qed.

Lemma blk_twos : forall i V L r,
  frame (repeat 2%nat i ++ V :: L) r = [1]^^3 *> const 0 {{F}}> 0 >> 0 >> [1;1;0;0]^^i *> [1]^^V *> rb L r.
Proof.
  intros. destruct i.
  - reflexivity.
  - simpl repeat. simpl app. rewrite blk_cons. rewrite rb_twos. simpl rb.
    rewrite <- twos_shift. reflexivity.
Qed.

(** Forward-chaining helper for rule proofs. *)
Lemma p01_cons : forall k (s : side), [0;1]^^(S k) *> s = 0 >> 1 >> [0;1]^^k *> s.
Proof. reflexivity. Qed.

Lemma p01_E : forall i (s : side), 0 >> 1 >> [0;1]^^(2 * i) *> s = [0;1;0;1]^^i *> 0 >> 1 >> s.
Proof. intros. change (0 >> 1 >> [0;1]^^(2 * i) *> s) with ([0;1]^^(S (2 * i)) *> s). rewrite p01_S, p01_2. reflexivity. Qed.

(** ** R0 tail: from the end of the tripling loop to the next block moment *)

Lemma const_zeros : forall n, [0]^^n *> const 0 = const 0.
Proof. induction n. - reflexivity. - simpl. rewrite IHn. apply zero_const. Qed.

Definition within c d n := exists k, multistep tm k c d /\ k<=n.
Notation "a '==[' n ']=>' b" := (within a b n) (at level 40).
Lemma tpad : forall a b x y, a ==[x]=> b -> x<=y -> a ==[y]=> b.
Proof. intros a b x y [k [R H]] D. exists k. split;[exact R|lia]. Qed.
Lemma tn : forall a b, a=b -> a ==[0%nat]=> b.
Proof. intros a b ->. exists 0%nat. split;constructor. Qed.
Lemma ts : forall a b c x, a --> b -> b ==[x]=> c -> a ==[S x]=> c.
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
Lemma t_cr_AR : forall n l r, l {{F}}> [1]^^n *> r ==[(n)%nat]=> [1]^^n *> l {{F}}> r.
Proof.
  induction n; intros. - apply tn. reflexivity. - eapply tpad. { tex. tfw IHn. tnrm. } lia.
Qed.

Lemma t_cr_EL : forall n l r, [1]^^n *> l <{{E}} r ==[(n)%nat]=> l <{{E}} [1]^^n *> r.
Proof.
  induction n; intros. - apply tn. reflexivity. - eapply tpad. { tex. tfw IHn. tnrm. } lia.
Qed.

Lemma t_cr_FL : forall n l r, [1]^^n *> l <{{A}} r ==[(n)%nat]=> l <{{A}} [1]^^n *> r.
Proof.
  induction n; intros. - apply tn. reflexivity. - eapply tpad. { tex. tfw IHn. tnrm. } lia.
Qed.

Lemma t_L1_step : forall n r,
  [1]^^n *> const 0 {{F}}> 0 >> 0 >> 1 >> r ==[(2*n+15)%nat]=> [1]^^(n + 3) *> const 0 {{F}}> 0 >> 0 >> r.
Proof.
  intros. eapply tpad.
  { tstep. tex.
  tfw t_cr_EL. tex. tfw t_cr_AR. trun. }
  nia.
Qed.

Lemma t_L1 : forall m n r,
  [1]^^n *> const 0 {{F}}> 0 >> 0 >> [1]^^m *> r ==[(m*(2*n+3*m+15))%nat]=> [1]^^(n + 3 * m) *> const 0 {{F}}> 0 >> 0 >> r.
Proof.
  induction m; intros.
  - rewrite Nat.mul_0_r, Nat.add_0_r. apply tn. reflexivity.
  - eapply tpad. { simpl lpow. simpl Str_app. eapply tt; [apply t_L1_step |].
    tfw IHm. tfin. } nia.
Qed.

Lemma t_PASS1 : forall M l r,
  [1]^^(S M) *> 0 >> l {{F}}> 0 >> 0 >> 0 >> r ==[(2*M+15)%nat]=> [1]^^M *> 0 >> 0 >> 1 >> l {{F}}> 0 >> 0 >> r.
Proof.
  intros. eapply tpad.
  { tstep. tex.
  tfw t_cr_FL. align_tape. tex. tfw t_cr_AR. trun. }
  nia.
Qed.

Lemma t_PASSn : forall k M l r,
  [1]^^(k + M) *> 0 >> l {{F}}> 0 >> 0 >> [0]^^k *> r ==[(k*(2*M+k+15))%nat]=> [1]^^M *> 0 >> [0;1]^^k *> l {{F}}> 0 >> 0 >> r.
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
  [1]^^N *> 0 >> [0;1]^^(S k) *> l {{F}}> 0 >> 0 >> 1 >> r ==[(2*N+20)%nat]=> [1]^^(N + 4) *> [0;1]^^k *> l {{F}}> 0 >> 0 >> r.
Proof.
  intros. eapply tpad.
  { tgo. }
  nia.
Qed.

Lemma t_P3b : forall N l r,
  [1]^^N *> 0 >> l {{F}}> 0 >> 0 >> 1 >> r ==[(2*N+20)%nat]=> 0 >> l <{{E}} [1]^^(S N) *> 0 >> 0 >> r.
Proof.
  intros. eapply tpad.
  { tgo. }
  nia.
Qed.

Lemma t_P4 : forall l r, 0 >> 1 >> 0 >> 1 >> l <{{E}} r ==[(20)%nat]=> l <{{E}} 1 >> 1 >> 0 >> 0 >> r.
Proof.
  intros. eapply tpad.
  { tgo. }
  nia.
Qed.

Lemma t_P5 : forall r, 0 >> 1 >> const 0 <{{E}} r ==[(20)%nat]=> [1]^^3 *> const 0 {{F}}> 0 >> 0 >> r.
Proof.
  intros. eapply tpad.
  { tgo. }
  nia.
Qed.

Lemma t_P6 : forall r, const 0 <{{E}} 1 >> 1 >> 0 >> 0 >> r ==[(20)%nat]=> [1]^^4 *> const 0 {{F}}> 0 >> 0 >> r.
Proof.
  intros. eapply tpad.
  { tgo. }
  nia.
Qed.

Lemma t_PE : forall l r, 0 >> l {{F}}> 0 >> 0 >> 0 >> r ==[(20)%nat]=> l <{{E}} 1 >> 0 >> 0 >> 0 >> r.
Proof.
  intros. eapply tpad.
  { tgo. }
  nia.
Qed.

Lemma t_P4n : forall j l r, [0;1;0;1]^^j *> l <{{E}} r ==[(20*j)%nat]=> l <{{E}} [1;1;0;0]^^j *> r.
Proof.
  induction j; intros.
  - replace (20*0)%nat with 0%nat by lia. apply tn. reflexivity.
  - eapply tpad. { simpl lpow. simpl Str_app. eapply tt; [apply t_P4 |].
    tfw IHj. tnrm. } nia.
Qed.

Lemma t_R0T : forall i n d r, 2 * i + 2 <= n ->
  [1]^^n *> const 0 {{F}}> 0 >> 0 >> [0;0]^^i *> 0 >> 0 >> [1]^^(d + 2) *> r ==[((2*i+2)*(2*n+15)+4*n+20*i+80)%nat]=>
  [1]^^3 *> const 0 {{F}}> 0 >> 0 >> [1;1;0;0]^^i *> [1]^^(n + 3 - 2 * i) *> 0 >> 0 >> [1]^^d *> r.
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

Lemma t_PASSc : forall N l,
  [1]^^N *> 0 >> l {{F}}> 0 >> 0 >> const 0 ==[(N*(N+15))%nat]=> 0 >> [0;1]^^N *> l {{F}}> 0 >> 0 >> const 0.
Proof.
  intros. pose proof (t_PASSn N 0 l (const 0)) as H.
  rewrite const_zeros, Nat.add_0_r in H. eapply tpad;[exact H|nia].
Qed.

Lemma t_PEc : forall l, 0 >> l {{F}}> 0 >> 0 >> const 0 ==[(20)%nat]=> l <{{E}} 1 >> const 0.
Proof.
  intros. eapply tpad.
  { tgo. }
  nia.
Qed.


Definition pulse (n:nat) := ((n+1)*(n+1)*1000)%nat.
Lemma time_R0 : forall i x d L r, i <= x ->
  frame (x :: repeat 0%nat i ++ (d + 2) :: L) r ==[pulse x]=>
  frame (repeat 2 i ++ (3*x+6-2*i) :: d :: L) r.
Proof.
  intros i x d L r Hi. eapply tpad.
  { rewrite blk_cons, rb_zeros, blk_twos. cbn [rb].
    replace (3 * x + 6 - 2 * i) with (3 + 3 * x + 3 - 2 * i) by lia.
    tfw (t_L1 x 3). apply (t_R0T i (3 + 3 * x) d (rb L r) ltac:(lia)). }
  unfold pulse. nia.
Qed.
