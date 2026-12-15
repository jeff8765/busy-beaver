(** Relating the exact conventions to Graham's sequence.
    A n x = 3 with n Knuth arrows and right argument x.
    This uses n=0 for multiplication and g(0)=4. *)
From GCert Require Export Fgh.
Set Default Goal Selector "!".
Local Open Scope nat_scope.

Fixpoint A (n:nat) : nat -> nat :=
  match n with
  | 0 => fun x => 3*x
  | S k => fun x => Nat.iter x (A k) 1
  end.
Fixpoint g (n:nat) : nat :=
  match n with
  | 0 => 4
  | S k => A (g k) 3
  end.
Lemma A0 : forall x, A 0 x=3*x.
Proof. reflexivity. Qed.
Lemma power : forall n x, A (S n) x=Nat.iter x (A n) 1.
Proof. reflexivity. Qed.
Lemma seed0 : g 0=4.
Proof. reflexivity. Qed.
Lemma next : forall n, g (S n)=A (g n) 3.
Proof. reflexivity. Qed.
Local Opaque A g Nat.iter fin_fgh.
Lemma A1 : forall n, A n 1=3.
Proof. induction n;[rewrite A0;lia|rewrite power,its,it0;assumption]. Qed.
Lemma A3 : forall n, A (S n) 3=A n (A n 3).
Proof. intros. rewrite power,its,its,its,it0,A1. reflexivity. Qed.
Lemma triple : forall n x, 3*x<=A n x.
Proof.
  induction n;intro x;[rewrite A0;lia|]. rewrite power.
  assert (H:forall k, 1+2*k<=Nat.iter k (A n) 1).
  { induction k;[rewrite it0;lia|]. rewrite its. specialize (IHn (Nat.iter k (A n) 1)). lia. }
  destruct x;[lia|rewrite its;pose proof (H x);specialize (IHn (Nat.iter x (A n) 1));lia].
Qed.
Lemma arrow_rises : forall n x y, x<=y -> A n x<=A n y.
Proof.
  intros [|n] x y D;[rewrite !A0;lia|].
  rewrite !power. induction D;[lia|].
  rewrite its. pose proof (triple n (Nat.iter m (A n) 1)). lia.
Qed.
Lemma rank_rises : forall n m, n<=m -> A n 3<=A m 3.
Proof.
  intros n m D. induction D;[lia|].
  rewrite A3. pose proof (triple m (A m 3)). lia.
Qed.
Lemma A3_lower : forall k, 10*k+9<=A k 3.
Proof.
  induction k;[rewrite A0;lia|].
  rewrite A3. pose proof (triple k (A k 3)). lia.
Qed.
Lemma g_lower : forall n, 4+n<=g n.
Proof.
  induction n;[rewrite seed0;lia|].
  rewrite next. pose proof (A3_lower (g n)). lia.
Qed.
Lemma g_up : forall i j, i<=j -> g i<=g j.
Proof.
  intros i j F. induction F;[lia|].
  rewrite next. pose proof (A3_lower (g m)). lia.
Qed.
Lemma twice_f : forall n x, 1<=n -> 2<=x -> 2*x<=fin_fgh n x.
Proof.
  intros. eapply Nat.le_trans;[|apply (f_index 1 n x);lia]. rewrite f1_double. lia.
Qed.

(** Two iterations at the next finite rank pay for one arrow step
    and the factor two retained for the following step. *)
Lemma arrows_upper : forall n y, 1<=y -> A n y<=fin_fgh (S n) (2*y).
Proof.
  induction n;intros y Y.
  - rewrite A0,f1_double. lia.
  - assert (T:forall k, 1<=Nat.iter k (A n) 1 /\
        2*Nat.iter k (A n) 1<=Nat.iter (2*k) (fin_fgh (S n)) (2*y)).
    { induction k as [|k [K L]].
      - change (1<=Nat.iter 0 (A n) 1 /\ 2*Nat.iter 0 (A n) 1<=Nat.iter 0 (fin_fgh (S n)) (2*y)).
        rewrite !it0. lia.
      - replace (2*S k) with (S (S (2*k))) by lia.
        rewrite !its.
        set (u:=Nat.iter k (A n) 1) in *.
        set (w:=Nat.iter (2*k) (fin_fgh (S n)) (2*y)) in *.
        pose proof (triple n u). pose proof (IHn u K).
        pose proof (f_mono (S n) (2*u) w ltac:(lia) L).
        pose proof (steep_f (S n) w ltac:(lia)).
        pose proof (twice_f (S n) (fin_fgh (S n) w) ltac:(lia) ltac:(lia)). lia. }
    rewrite power,(f_iter (S n)). specialize (T y). lia.
Qed.
Lemma graham_forward : forall y x, 6<=x -> y+2<=x -> A y 3+2<=omega x.
Proof.
  intros y x L Y. pose proof (arrows_upper y 3 ltac:(lia)).
  pose proof (f_mono (S y) (2*3) x ltac:(lia) L).
  pose proof (it_mono _ (steep_f (S y)) 1 x x ltac:(lia) ltac:(lia)) as T.
  rewrite its,it0 in T. rewrite <-(f_iter (S y)) in T.
  pose proof (f_index (S (S y)) x x ltac:(lia) ltac:(lia)). unfold omega. lia.
Qed.
Lemma graham_iterations : forall i m x, 6<=x -> g m+2<=x ->
   g (m+i)+2<=Nat.iter i omega x.
Proof.
  induction i;intros m x H G;[rewrite it0,Nat.add_0_r;assumption|].
  rewrite its,(Nat.add_succ_r m i),next. apply graham_forward.
  - pose proof (it_up _ omega_steep i x ltac:(lia)). lia.
  - exact (IHi m x H G).
Qed.

(** Conversely two times a finite level is bounded at twice the input
    by the same number of arrows. *)
Lemma arrows_lower : forall n x, 2<=x -> 2*fin_fgh n x<=A n (2*x).
Proof.
  induction n;intros x X.
  - rewrite A0. change (2*S x<=3*(2*x)). lia.
  - rewrite power,(f_iter n). replace (2*x) with (x+x) by lia.
    rewrite itplus.
    assert (B:forall j, 2*j+1<=Nat.iter j (A n) 1).
    { induction j;[rewrite it0;lia|]. rewrite its.
      pose proof (triple n (Nat.iter j (A n) 1)). lia. }
    assert (D:forall j, 2*Nat.iter j (fin_fgh n) x<=
       Nat.iter j (A n) (Nat.iter x (A n) 1)).
    { induction j;[rewrite !it0;specialize (B x);lia|].
      rewrite !its. pose proof (it_up _ (steep_f n) j x X).
      eapply Nat.le_trans;[apply IHn;lia|apply arrow_rises;assumption]. }
    apply D.
Qed.
Lemma inverse_step : forall x y, 2<=x -> x<y -> omega x<A y 3.
Proof.
  intros. pose proof (arrows_lower x x H).
  pose proof (arrow_rises x (2*x) (A x 3) ltac:(pose proof (A3_lower x);lia)).
  pose proof (rank_rises (S x) y ltac:(lia)) as U.
  rewrite A3 in U. unfold omega. pose proof (steep_f x x H). lia.
Qed.
Lemma start_upper : fin_fgh 20 100<g 2.
Proof.
  rewrite next. pose proof (rank_rises 21 (g 1) ltac:(rewrite next,seed0;pose proof (A3_lower 4);lia)) as V.
  rewrite (A3 20) in V.
  pose proof (arrows_lower 20 100 ltac:(lia)).
  pose proof (arrow_rises 20 (2*100) (A 20 3) ltac:(pose proof (A3_lower 20);lia)).
  pose proof (steep_f 20 100 ltac:(lia)). lia.
Qed.
Theorem ceilings : forall i, Nat.iter i omega (fin_fgh 20 100)<g (2+i).
Proof.
  induction i;[rewrite it0,Nat.add_0_r;apply start_upper|].
  rewrite its,(Nat.add_succ_r 2 i),next. apply inverse_step;[|exact IHi].
  pose proof (steep_f 20 100 ltac:(lia)).
  pose proof (it_up _ omega_steep i (fin_fgh 20 100) ltac:(lia)). lia.
Qed.
Print Assumptions ceilings.
Print Assumptions graham_iterations.
