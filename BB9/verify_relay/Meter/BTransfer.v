(** The two choices at a fold depend on whether the last tail is zero.
    Both give at least two consecutive applications of f at one level. *)
From Meter Require Export BTurns Budget.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque f evalR big Nat.iter.

Definition charged n l h d :=
  exists a b t, BPath.path l h false (a::b::t) /\ length t + 1=d /\ high d a b /\ space n h (a::b::t).
Definition at_zero n l z a b j :=
  exists t, BPath.path l 0 z (a::b::t) /\ length t+1=j /\ small n 0 (a::b::t).

Lemma positive : forall j l m x h v,
    BPath.path l h false v -> length v=j+1 -> Nat.odd h=true -> safeTurn l (m++xr x) ->
    BPath.path m (h-1+x) false (f j v).
Proof.
  intros j l m x h v R L H T. pose proof (BPath.path_pos _ _ _ _ _ R H T) as K.
  unfold vlevel in K. rewrite L,Nat.add_sub in K. exact K.
Qed.
Lemma tail_ones : forall n, good 2 n -> Nat.odd (n+1)=true.
Proof.
  intros n [H _]. apply Nat.even_spec in H. destruct H as [k H].
  apply Nat.odd_spec. exists k. lia.
Qed.
Lemma make_two : forall n l r m h d v, 1<=d -> length v=d+1 ->
    BPath.path l h false v -> Nat.odd h=true ->
    safeTurn l (r++xr 1) -> safeTurn r (m++xr 0) ->
    space n (h-1) (f d (f d v)) -> charged n m (h-1) d.
Proof.
  intros n l r m h d v D L R O T U V.
  pose proof (positive _ _ _ _ _ _ R L O T) as J.
  assert (0<h) by (apply Nat.odd_spec in O; destruct O; lia).
  replace (h-1+1) with h in J by lia.
  pose proof (positive _ _ _ _ _ _ J (f_length _ _) O U) as K.
  destruct (twice d v D (proj1 R)) as [a [b [t [E [F0 G0]]]]].
  rewrite E,Nat.add_0_r in K. rewrite E in V.
  exists a,b,t. split;[exact K|]. split;[exact F0|]. split;assumption.
Qed.

Lemma use_zero : forall n l m a b t, 1<=length t ->
    BPath.path l a false (b::t) -> good 2 a -> good 4 b ->
    small n a (b::t) -> branch0 l m -> charged (omega n) m (b-2) (length t).
Proof.
  intros n l m a b t D R A B0 S0 [r [u [v [w [T1 [T2 [T3 [T4 T5]]]]]]]].
  pose proof (BPath.path_even _ _ _ _ _ _ R ltac:(pose proof (proj2 A);lia) (proj1 A) T1) as J.
  replace (a-2+3) with (a+1) in J by (destruct A;lia).
  pose proof (BPath.path_zero _ _ _ _ _ J (tail_ones a A) T2) as K.
  assert (L:length (Nat.iter (a+1+1) (f (length t)) (t++[4]))=length t+1).
  { rewrite (Nat.add_1_r (a+1)),its. apply f_length. }
  assert (O:Nat.odd (b-1)=true).
  { destruct B0 as [E G0]. apply Nat.even_spec in E. destruct E as [k E].
    apply Nat.odd_spec. exists (k-1). lia. }
  replace (b-2) with (b-1-1) by lia.
  pose proof (zero_budget n a b t (S (S (a+1+1))) S0 D ltac:(lia) ltac:(lia)) as P0.
  pose proof (zero_budget n a b t (S (S (S (a+1+1)))) S0 D ltac:(lia) ltac:(lia)) as P1.
  replace (b-2) with (b-1-1) in P0,P1 by lia. rewrite !its in P0,P1.
  destruct T3 as [E|T3].
  - rewrite E in K. exact (make_two _ _ _ _ _ _ _ D L K O T4 T5 P0).
  - pose proof (positive _ _ _ _ _ _ K L O T3) as J0.
    replace (b-1-1+1) with (b-1) in J0 by (destruct B0;lia).
    exact (make_two _ _ _ _ _ _ _ D (f_length _ _) J0 O T4 T5 P1).
Qed.
Lemma use_one : forall n l m a v, 1<=length v ->
    BPath.path l a true v -> good 2 a ->
    small n a v -> branch1 l m -> charged (omega n) m a (length v).
Proof.
  intros n l m a v D R A S0 [r [w [T1 [T2 T3]]]].
  pose proof (BPath.path_even _ _ _ _ _ _ R ltac:(pose proof (proj2 A);lia) (proj1 A) T1) as J.
  replace (a-2+3) with (a+1) in J by (destruct A;lia).
  assert (L:length (v++[4])=length v+1) by (rewrite length_app;reflexivity).
  pose proof (spend_limit n a v (length v) 2 a S0 eq_refl D ltac:(lia) ltac:(lia)
      (proj1 (proj2 S0))) as W0. rewrite !its,it0 in W0.
  replace a with (a+1-1) in W0 at 1 by lia.
  pose proof (make_two _ _ _ _ _ _ _ D L J (tail_ones a A) T2 T3 W0) as K.
  rewrite Nat.add_sub in K. exact K.
Qed.

Lemma fold_false : forall n l m a b j, 2<=j -> at_zero n l false a b j ->
    branch0 (l++W) m -> charged (omega n) m (b-2) (j-1).
Proof.
  intros n l m a b j D [t [R [J N]]] T.
  pose proof (proj1 (proj1 R)) as A.
  pose proof (proj2 (proj1 R)) as B0. inversion B0 as [|? ? Q ?].
  pose proof (BPath.path_fold _ _ _ _ R ltac:(discriminate)) as K.
  replace (j-1) with (length t) by lia.
  exact (use_zero n (l++W) m a b t ltac:(lia) K A Q (small_fold _ _ _ N) T).
Qed.
Lemma fold_true : forall n l m a b j, at_zero n l true a b j ->
    branch1 (l++W) m -> charged (omega n) m a j.
Proof.
  intros n l m a b j [t [R [J N]]] T.
  pose proof (proj1 (proj1 R)) as A.
  pose proof (BPath.path_fold _ _ _ _ R ltac:(discriminate)) as K.
  assert (L:length (b::t)=j) by (cbn [length]; lia).
  rewrite <-L. exact (use_one n (l++W) m a (b::t) ltac:(lia) K A (small_fold _ _ _ N) T).
Qed.
Lemma even_start : forall n l z a b j, at_zero n l z a b j ->
    good 2 a /\ good 4 b.
Proof.
  intros n l z a b j [t [R _]]. destruct (proj1 R) as [U V].
  inversion V. split;assumption.
Qed.
