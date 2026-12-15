(** The two choices at a fold depend on whether the last tail is zero.
    Both give at least two consecutive applications of f at one level. *)
From Bank Require Export BTurns BPower.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque f evalR big Nat.iter.

Definition charged l h d :=
  exists a b t, path l h false (a::b::t) /\ length t + 1=d /\ high d a b.
Definition at_zero l z a b j :=
  exists t, path l 0 z (a::b::t) /\ length t+1=j.

Lemma positive : forall j l m x h v,
    path l h false v -> length v=j+1 -> Nat.odd h=true -> Turn l (m++xr x) ->
    path m (h-1+x) false (f j v).
Proof.
  intros j l m x h v R L H T. pose proof (path_pos _ _ _ _ _ R H T) as K.
  unfold vlevel in K. rewrite L,Nat.add_sub in K. exact K.
Qed.
Lemma tail_ones : forall n, good 2 n -> Nat.odd (n+1)=true.
Proof.
  intros n [H _]. apply Nat.even_spec in H. destruct H as [k H].
  apply Nat.odd_spec. exists k. lia.
Qed.
Lemma make_two : forall l r m h d v, 1<=d -> length v=d+1 ->
    path l h false v -> Nat.odd h=true ->
    Turn l (r++xr 1) -> Turn r (m++xr 0) -> charged m (h-1) d.
Proof.
  intros l r m h d v D L R O T U.
  pose proof (positive _ _ _ _ _ _ R L O T) as J.
  assert (0<h) by (apply Nat.odd_spec in O; destruct O; lia).
  replace (h-1+1) with h in J by lia.
  pose proof (positive _ _ _ _ _ _ J (f_length _ _) O U) as K.
  destruct (twice d v D (proj1 R)) as [a [b [t [E [F0 G0]]]]].
  rewrite E,Nat.add_0_r in K.
  exists a,b,t. split;[exact K|]. split;assumption.
Qed.

Lemma use_zero : forall l m a b t, 1<=length t ->
    path l a false (b::t) -> good 2 a -> good 4 b ->
    branch0 l m -> charged m (b-2) (length t).
Proof.
  intros l m a b t D R A B0 [r [u [v [w [T1 [T2 [T3 [T4 T5]]]]]]]].
  pose proof (path_even _ _ _ _ _ _ R ltac:(pose proof (proj2 A);lia) (proj1 A) T1) as J.
  replace (a-2+3) with (a+1) in J by (destruct A;lia).
  pose proof (path_zero _ _ _ _ _ J (tail_ones a A) T2) as K.
  assert (L:length (Nat.iter (a+1+1) (f (length t)) (t++[4]))=length t+1).
  { rewrite (Nat.add_1_r (a+1)),its. apply f_length. }
  assert (O:Nat.odd (b-1)=true).
  { destruct B0 as [E G0]. apply Nat.even_spec in E. destruct E as [k E].
    apply Nat.odd_spec. exists (k-1). lia. }
  replace (b-2) with (b-1-1) by lia.
  destruct T3 as [E|T3].
  - rewrite E in K. exact (make_two _ _ _ _ _ _ D L K O T4 T5).
  - pose proof (positive _ _ _ _ _ _ K L O T3) as J0.
    replace (b-1-1+1) with (b-1) in J0 by (destruct B0;lia).
    exact (make_two _ _ _ _ _ _ D (f_length _ _) J0 O T4 T5).
Qed.
Lemma use_one : forall l m a v, 1<=length v ->
    path l a true v -> good 2 a ->
    branch1 l m -> charged m a (length v).
Proof.
  intros l m a v D R A [r [w [T1 [T2 T3]]]].
  pose proof (path_even _ _ _ _ _ _ R ltac:(pose proof (proj2 A);lia) (proj1 A) T1) as J.
  replace (a-2+3) with (a+1) in J by (destruct A;lia).
  assert (L:length (v++[4])=length v+1) by (rewrite length_app;reflexivity).
  pose proof (make_two _ _ _ _ _ _ D L J (tail_ones a A) T2 T3) as K.
  rewrite Nat.add_sub in K. exact K.
Qed.

Lemma fold_false : forall l m a b j, 2<=j -> at_zero l false a b j ->
    branch0 (l++W) m -> charged m (b-2) (j-1).
Proof.
  intros l m a b j D [t [R J]] T.
  pose proof (proj1 (proj1 R)) as A.
  pose proof (proj2 (proj1 R)) as B0. inversion B0 as [|? ? Q ?].
  pose proof (path_fold _ _ _ _ R ltac:(discriminate)) as K.
  replace (j-1) with (length t) by lia.
  exact (use_zero (l++W) m a b t ltac:(lia) K A Q T).
Qed.
Lemma fold_true : forall l m a b j, at_zero l true a b j ->
    branch1 (l++W) m -> charged m a j.
Proof.
  intros l m a b j [t [R J]] T.
  pose proof (proj1 (proj1 R)) as A.
  pose proof (path_fold _ _ _ _ R ltac:(discriminate)) as K.
  assert (L:length (b::t)=j) by (cbn [length]; lia).
  rewrite <-L. exact (use_one (l++W) m a (b::t) ltac:(lia) K A T).
Qed.
Lemma even_start : forall l z a b j, at_zero l z a b j ->
    good 2 a /\ good 4 b.
Proof.
  intros l z a b j [t [R _]]. destruct (proj1 R) as [U V].
  inversion V. split;assumption.
Qed.
