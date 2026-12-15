(** Explicit FGH/arrow conventions as in the Kropitz score proof. *)
From H7 Require Export HGrowth.
Set Default Goal Selector "!".
Open Scope nat_scope.

Fixpoint fin_fgh (k n : nat) : nat :=
  match k with
  | O => S n
  | S k' => Nat.iter n (fin_fgh k') n
  end.
Definition omega x := fin_fgh x x.
Fixpoint arrow (k a b : nat) : nat :=
  match k with
  | O => a*b
  | S j => Nat.iter b (arrow j a) 1
  end.

Definition steep (f:nat->nat) := forall n, 2<=n -> n<f n.
Definition riser (f:nat->nat) := forall x y, 2<=x -> x<=y -> f x<=f y.
Lemma it_up : forall f, steep f -> forall i x, 2<=x -> x+i<=Nat.iter i f x.
Proof.
  intros f A i. induction i;intros x X.
  - change (x+0<=x). lia.
  - rewrite iter_s. specialize (IHi x X). specialize (A (Nat.iter i f x) ltac:(lia)). lia.
Qed.
Lemma it_mono : forall f, steep f -> forall i j x, 2<=x -> i<=j ->
  Nat.iter i f x + (j-i)<=Nat.iter j f x.
Proof.
  intros f H i j x L M. pose proof (it_up _ H i x L).
  pose proof (it_up _ H (j-i) (Nat.iter i f x) ltac:(lia)) as D.
  rewrite <- iter_plus,Nat.sub_add in D by lia. exact D.
Qed.
Lemma it_base : forall f, steep f -> riser f -> forall i x y, 2<=x -> x<=y ->
  Nat.iter i f x<=Nat.iter i f y.
Proof.
  intros f H R i. induction i;intros x y X D.
  - exact D.
  - rewrite !iter_s. apply R;[pose proof (it_up _ H i x X);lia|apply IHi;assumption].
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
  { induction i;[cbn;lia|]. rewrite iter_s,IHi. cbn;lia. }
  rewrite f_iter,I. lia.
Qed.
Lemma f2_pow : forall x, fin_fgh 2 x=x*2^x.
Proof.
  intros. assert (I:forall i,Nat.iter i (fin_fgh 1) x=x*2^i).
  { induction i;[cbn;lia|]. rewrite iter_s,f1_double,IHi,Nat.pow_succ_r'. nia. }
  apply I.
Qed.
Lemma ar1_pow : forall x, arrow 1 2 x=2^x.
Proof.
  induction x;[reflexivity|].
  change (2*arrow 1 2 x=2^S x). rewrite IHx,Nat.pow_succ_r'. reflexivity.
Qed.
Lemma ar_one : forall k, arrow k 2 1=2.
Proof. induction k;[reflexivity|]. change (arrow k 2 1=2). exact IHk. Qed.
Lemma ar_s : forall k x, arrow (S k) 2 (S x) = arrow k 2 (arrow (S k) 2 x).
Proof. reflexivity. Qed.
Lemma ar0_double : forall x, arrow 0 2 x = 2*x.
Proof. reflexivity. Qed.
Global Opaque fin_fgh arrow.

Lemma smallpow : forall x, x+1<=2^x.
Proof. induction x;[cbn;lia|rewrite Nat.pow_succ_r';lia]. Qed.
Lemma gain1_big : forall x, 1<=x ->
    4*2^x+4<=gain 1 (4*x) /\ 4*(x*2^x)+4<=gain 1 (4*x).
Proof.
  intros. rewrite gain_one.
  pose proof (Nat.pow_le_mono_r 2 (1+(x+x)) (4*x+1) ltac:(lia) ltac:(lia)) as H1.
  rewrite Nat.pow_add_r,Nat.pow_add_r in H1. change (2^1) with 2 in H1.
  pose proof (smallpow x). split;nia.
Qed.

Lemma sim_steps : forall k f, k>=1 -> steep f ->
  (forall a,2<=a -> 4*f a+4<=gain k (4*a)) ->
  forall n x y, 2<=x -> 4*x<=y -> 4*Nat.iter n f x <= Nat.iter n (gain k) y.
Proof.
  intros k f K F0 H n. induction n;intros x y X Y;[exact Y|].
  rewrite !iter_s. specialize (IHn x y X Y).
  pose proof (it_up _ F0 n x X). pose proof (H (Nat.iter n f x) ltac:(lia)).
  pose proof (gain_mono k K (4*Nat.iter n f x) (Nat.iter n (gain k) y) ltac:(lia) IHn).
  lia.
Qed.

Lemma f_shift : forall n k x, 2<=x ->
  Nat.iter n (fin_fgh k) x + 2 <= Nat.iter n (fin_fgh k) (x+2).
Proof.
  induction n;intros k x X;[cbn;lia|]. rewrite !iter_s.
  pose proof (it_up _ (steep_f k) n x X).
  specialize (IHn k x X).
  pose proof (strict_f k (Nat.iter n (fin_fgh k) x)
    (Nat.iter n (fin_fgh k) (x+2)) ltac:(lia) ltac:(lia)). lia.
Qed.

Lemma gain_fast : forall k, k>=1 -> forall x, 2<=x ->
  4*fin_fgh (S k) x+4<=gain k (4*x).
Proof.
  intros k L. induction L;intros x X.
  - rewrite f2_pow. apply (proj2 (gain1_big x ltac:(lia))).
  - rewrite gain_s by lia. pose proof (half_info (4*x) ltac:(lia)) as [_ [? ?]].
    replace ((4*x-1)/2) with (x+(x-1)) by lia.
    rewrite iter_plus. pose proof (iter_gain _ (gain_grows m L) (x-1)) as J.
    pose proof (sim_steps m _ L (steep_f (S m)) IHL x (x+2) (Nat.iter (x-1) (gain m) 7)
       ltac:(lia) ltac:(lia)) as G.
    pose proof (f_shift x (S m) x X) as D. rewrite <- f_iter in D. lia.
Qed.

Lemma ar_nonzero : forall k x, 1<=x -> 2<=arrow k 2 x.
Proof.
  induction k;intros x X.
  - rewrite ar0_double;lia.
  - destruct x;[lia|]. clear X. induction x;[rewrite ar_one;lia|].
    rewrite ar_s. apply IHk.  lia.
Qed.
Lemma arrow_loops : forall k, k>=1 ->
 (forall x, 1<=x -> 4*arrow k 2 x+4<=gain k (4*x)) ->
 forall n, 1<=n -> 4*arrow (S k) 2 n+4<=Nat.iter n (gain k) 7.
Proof.
  intros k K H n L. induction L.
  - rewrite ar_one. pose proof (iter_gain _ (gain_grows k K) 1). lia.
  - rewrite ar_s,iter_s. pose proof (ar_nonzero (S k) m L).
    specialize (H (arrow (S k) 2 m) ltac:(lia)).
    pose proof (gain_mono k K (4*arrow (S k) 2 m) (Nat.iter m (gain k) 7) ltac:(lia) ltac:(lia)). lia.
Qed.

Lemma gain_arrows : forall k, k>=1 -> forall x, 1<=x ->
  4*arrow k 2 x+4<=gain k (4*x).
Proof.
  intros k K. induction K;intros x X.
  - rewrite ar1_pow. apply (proj1 (gain1_big x X)).
  - rewrite gain_s by lia.
    pose proof (arrow_loops m K IHK x X). pose proof (half_info (4*x) ltac:(lia)) as [_ [? ?]].
    destruct (Nat.eq_dec x 1).
    + subst x. rewrite ar_one. pose proof (iter_gain _ (gain_grows m K) ((4*1-1)/2)). lia.
    + pose proof (iter_ge _ (gain_grows m K) x ((4*x-1)/2) ltac:(lia)). lia.
Qed.
Lemma gain_seed : forall k, k>=1 -> 4*k+8<=gain k 7.
Proof.
  intros k L. induction L.
  - pose proof (gain_grows 1 ltac:(lia) 7 ltac:(lia)). lia.
  - rewrite gain_s by lia. change ((7-1)/2) with 3.
    pose proof (iter_ge _ (gain_grows m L) 1 3 ltac:(lia)) as J.
    change (gain m 7 +31*(3-1)<=Nat.iter 3 (gain m) 7) in J. lia.
Qed.
Lemma gain_diag : forall k, k>=3 -> 4*omega (k-1)+4<=gain k 3.
Proof.
  intros [|[|k]] L;try lia. replace (S (S k)-1) with (S k) by lia.
  rewrite (gain_s (S k) 3) by lia.
  change (4*omega (S k)+4<=gain (S k) 7-1).
  rewrite (gain_s k 7) by lia.
  change (4*omega (S k)+4<=gain k (gain k (gain k 7))-1-1).
  pose proof (gain_seed k ltac:(lia)) as J.
  pose proof (gain_mono k ltac:(lia) (4*S k) (gain k 7) ltac:(lia) ltac:(lia)).
  pose proof (gain_fast k ltac:(lia) (S k) ltac:(lia)).
  pose proof (gain_grows k ltac:(lia) (gain k (gain k 7)) ltac:(lia)).
  unfold omega. cbn [Nat.iter]. lia.
Qed.
