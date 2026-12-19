(** Explicit FGH/arrow conventions as in the local Kropitz score proof. *)
From GCert Require Export Lower.
Set Default Goal Selector "!".
Open Scope nat_scope.

Fixpoint fin_fgh (k n : nat) : nat :=
  match k with
  | O => S n
  | S k' => Nat.iter n (fin_fgh k') n
  end.
Definition omega x := fin_fgh x x.


Definition steep (f:nat->nat) := forall n, 2<=n -> n<f n.
Definition riser (f:nat->nat) := forall x y, 2<=x -> x<=y -> f x<=f y.
Lemma it_up : forall f, steep f -> forall i x, 2<=x -> x+i<=Nat.iter i f x.
Proof.
  intros f A i. induction i;intros x X.
  - change (x+0<=x). lia.
  - rewrite its. specialize (IHi x X). specialize (A (Nat.iter i f x) ltac:(lia)). lia.
Qed.
Lemma it_mono : forall f, steep f -> forall i j x, 2<=x -> i<=j ->
  Nat.iter i f x + (j-i)<=Nat.iter j f x.
Proof.
  intros f H i j x L M. pose proof (it_up _ H i x L).
  pose proof (it_up _ H (j-i) (Nat.iter i f x) ltac:(lia)) as D.
  rewrite <- itplus,Nat.sub_add in D by lia. exact D.
Qed.
Lemma it_base : forall f, steep f -> riser f -> forall i x y, 2<=x -> x<=y ->
  Nat.iter i f x<=Nat.iter i f y.
Proof.
  intros f H R i. induction i;intros x y X D.
  - exact D.
  - rewrite !its. apply R;[pose proof (it_up _ H i x X);lia|apply IHi;assumption].
Qed.
Lemma steep_f : forall k, steep (fin_fgh k).
Proof.
  induction k;intros x L;[cbn;lia|].
  pose proof (it_up _ IHk x x L).
  change (x<Nat.iter x (fin_fgh k) x). lia.
Qed.
Lemma strict_f : forall k x y, 2<=x -> x<=y -> fin_fgh k x + (y-x)<=fin_fgh k y.
Proof.
  induction k;intros x y L T;[cbn;lia|].
  change (Nat.iter x (fin_fgh k) x + (y-x)<=Nat.iter y (fin_fgh k) y).
  assert (J:riser (fin_fgh k)) by (intros a b A B;pose proof (IHk a b A B);lia).
  pose proof (it_base _ (steep_f k) J x x y L T).
  pose proof (it_mono _ (steep_f k) x y y ltac:(lia) T). lia.
Qed.
Lemma f_mono : forall k, riser (fin_fgh k).
Proof. intros k x y L T. pose proof (strict_f k x y L T). lia. Qed.
Lemma f_index : forall i j x, 2<=x -> i<=j -> fin_fgh i x<=fin_fgh j x.
Proof.
  intros i j x L U. induction U;[lia|].
  pose proof (it_mono _ (steep_f m) 1 x x L ltac:(lia)) as J.
  change (fin_fgh m x + (x-1)<=fin_fgh (S m) x) in J. lia.
Qed.
Lemma omega_mono : riser omega.
Proof.
  intros x y L T. unfold omega.
  eapply Nat.le_trans;[exact (f_mono x _ _ L T)|apply f_index;lia].
Qed.
Lemma omega_steep : steep omega.
Proof. intros x L. apply steep_f;assumption. Qed.
Lemma f_iter : forall k x, fin_fgh (S k) x=Nat.iter x (fin_fgh k) x.
Proof. reflexivity. Qed.
Lemma f1_double : forall x, fin_fgh 1 x=2*x.
Proof.
  intros. assert (I:forall i,Nat.iter i (fin_fgh 0) x=x+i).
  { induction i;[cbn;lia|]. rewrite its,IHi. cbn;lia. }
  rewrite f_iter,I. lia.
Qed.
Lemma f2_pow : forall x, fin_fgh 2 x=x*2^x.
Proof.
  intros. assert (I:forall i,Nat.iter i (fin_fgh 1) x=x*2^i).
  { induction i;[cbn;lia|]. rewrite its,f1_double,IHi,Nat.pow_succ_r'. nia. }
  apply I.
Qed.

Global Opaque fin_fgh.
Lemma sim_steps : forall k f, k>=1 -> steep f ->
  (forall a,2<=a -> 4*f a+4<=big k (4*a)) ->
  forall n x y, 2<=x -> 4*x<=y -> 4*Nat.iter n f x <= Nat.iter n (big k) y.
Proof.
  intros k f K F0 H n. induction n;intros x y X Y;[exact Y|].
  rewrite !its. specialize (IHn x y X Y).
  pose proof (it_up _ F0 n x X). pose proof (H (Nat.iter n f x) ltac:(lia)).
  pose proof (big_inc k K (4*Nat.iter n f x) (Nat.iter n (big k) y) ltac:(lia) IHn).
  lia.
Qed.

Lemma f_shift : forall n k x, 2<=x ->
  Nat.iter n (fin_fgh k) x + 2 <= Nat.iter n (fin_fgh k) (x+2).
Proof.
  induction n;intros k x X;[cbn;lia|]. rewrite !its.
  pose proof (it_up _ (steep_f k) n x X).
  specialize (IHn k x X).
  pose proof (strict_f k (Nat.iter n (fin_fgh k) x)
    (Nat.iter n (fin_fgh k) (x+2)) ltac:(lia) ltac:(lia)). lia.
Qed.


Lemma big_fast : forall k, k>=1 -> forall x, 2<=x ->
  4*fin_fgh k x+4<=big k (4*x).
Proof.
  intros k L. induction L;intros x X.
  - rewrite f1_double. pose proof (big_grows 1 ltac:(lia) (4*x) ltac:(lia)). lia.
  - rewrite bigS by lia. pose proof (half (4*x)).
    replace (4*x/2) with (x+x) by lia.
    rewrite itplus. pose proof (it6 _ (big_grows m L) x) as J.
    pose proof (sim_steps m _ L (steep_f m) IHL x (x+2) (Nat.iter x (big m) 6)
       ltac:(lia) ltac:(lia)) as G.
    pose proof (f_shift x m x X) as D. rewrite <- f_iter in D. lia.
Qed.
Lemma big_seed : forall k, k>=1 -> 4*k+16<=big k 6.
Proof.
  intros k L. induction L.
  - pose proof (big_grows 1 ltac:(lia) 6 ltac:(lia)). lia.
  - rewrite bigS by lia. change (6/2) with 3.
    pose proof (iter_lift _ (big_grows m L) 1 3 6 ltac:(lia) ltac:(lia)) as J.
    change (big m 6 +64*(3-1)<=Nat.iter 3 (big m) 6) in J. lia.
Qed.
Lemma big_diag : forall k, 2<=k -> 64*omega k+64<=big (S (S k)) 2.
Proof.
  intros k K. rewrite big2 by lia. rewrite bigS by lia.
  change (64*omega k+64<=big k (big k (big k 6))-2-2).
  pose proof (big_seed k ltac:(lia)).
  pose proof (big_inc k ltac:(lia) (4*k) (big k 6) ltac:(lia) ltac:(lia)).
  pose proof (big_fast k ltac:(lia) k K).
  pose proof (big_grows k ltac:(lia) (big k (big k 6)) ltac:(lia)).
  unfold omega. lia.
Qed.
Lemma big_exp : forall j x, 2<=x -> x+2<=j -> 64*omega x+64<=big j 2.
Proof.
  intros. eapply Nat.le_trans;[apply big_diag;assumption|]. apply big2_raise;lia.
Qed.
Lemma big_head : forall j, 2<=j -> 4*j+10<=big j 2.
Proof.
  intros [|j] H;[lia|]. rewrite big2 by lia. pose proof (big_seed j ltac:(lia)). lia.
Qed.

From G12 Require GSeed.
Definition target (n:nat) := Nat.iter n omega GSeed.seed.
Lemma target_pos : forall n, 29<=target n.
Proof.
  intro. pose proof GSeed.seed_lb. pose proof (it_up _ omega_steep n GSeed.seed ltac:(lia)). unfold target. lia.
Qed.
Lemma target_step : forall j n, target n+2<=j -> 64*target (S n)+64<=big j 2.
Proof.
  intros. unfold target at 1. rewrite its. exact (big_exp j (target n) ltac:(pose proof (target_pos n);lia) H).
Qed.
