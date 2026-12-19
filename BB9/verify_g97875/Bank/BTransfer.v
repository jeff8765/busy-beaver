(** The two choices at a fold depend on whether the last tail is zero.
    Both give at least two consecutive applications of f at one level. *)
From Bank Require Export BTurns BPower.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque f evalR big Nat.iter.

Definition jobs (extra:bool) a := if extra then a+5 else a+4.
Definition batch d n t := Nat.iter n (f d) (t++[4]).

Lemma positive : forall j l m x h v,
    path l h false v -> length v=j+1 -> Nat.odd h=true -> safeTurn l (m++xr x) ->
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
    safeTurn l (r++xr 1) -> safeTurn r (m++xr 0) -> path m (h-1) false (f d (f d v)).
Proof.
  intros l r m h d v D L R O T U.
  pose proof (positive _ _ _ _ _ _ R L O T) as J.
  assert (0<h) by (apply Nat.odd_spec in O; destruct O; lia).
  replace (h-1+1) with h in J by lia.
  pose proof (positive _ _ _ _ _ _ J (f_length _ _) O U) as K.
  rewrite Nat.add_0_r in K. exact K.
Qed.

Lemma use_zero : forall extra l m a b t, 1<=length t ->
    path l a false (b::t) -> good 2 a -> good 4 b ->
    branch0 extra l m ->
    path m (b-2) false (batch (length t) (jobs extra a) t).
Proof.
  intros extra l m a b t D R A B0 [r [u [v [w [T1 [T2 [T3 [T4 T5]]]]]]]].
  pose proof (path_even _ _ _ _ _ _ R ltac:(pose proof (proj2 A);lia) (proj1 A) T1) as J.
  replace (a-2+3) with (a+1) in J by (destruct A;lia).
  pose proof (path_zero _ _ _ _ _ J (tail_ones a A) T2) as K.
  assert (L:length (Nat.iter (a+1+1) (f (length t)) (t++[4]))=length t+1).
  { rewrite (Nat.add_1_r (a+1)),its. apply f_length. }
  assert (O:Nat.odd (b-1)=true).
  { destruct B0 as [E G0]. apply Nat.even_spec in E. destruct E as [k E].
    apply Nat.odd_spec. exists (k-1). lia. }
  replace (b-2) with (b-1-1) by lia.
  destruct extra; unfold batch,jobs.
  - pose proof (positive _ _ _ _ _ _ K L O T3) as J0.
    replace (b-1-1+1) with (b-1) in J0 by (destruct B0;lia).
    replace (a+5) with (S (S (S (a+1+1)))) by lia. rewrite !its.
    exact (make_two _ _ _ _ _ _ D (f_length _ _) J0 O T4 T5).
  - rewrite T3 in K. replace (a+4) with (S (S (a+1+1))) by lia. rewrite !its.
    exact (make_two _ _ _ _ _ _ D L K O T4 T5).
Qed.
Lemma use_one : forall l m a v, 1<=length v ->
    path l a true v -> good 2 a ->
    branch1 l m -> path m a false (batch (length v) 2 v).
Proof.
  intros l m a v D R A [r [w [T1 [T2 T3]]]].
  pose proof (path_even _ _ _ _ _ _ R ltac:(pose proof (proj2 A);lia) (proj1 A) T1) as J.
  replace (a-2+3) with (a+1) in J by (destruct A;lia).
  assert (L:length (v++[4])=length v+1) by (rewrite length_app;reflexivity).
  pose proof (make_two _ _ _ _ _ _ D L J (tail_ones a A) T2 T3) as K.
  rewrite Nat.add_sub in K. unfold batch. rewrite !its,it0. exact K.
Qed.

Definition first (v:list nat) := hd 0 v.
Definition secondV (v:list nat) := hd 0 (tl v).
Definition level (v:list nat) := length v-1.
Definition base (z:bool) (v:list nat) := if z then tl v else tl (tl v).
Definition depth (z:bool) (v:list nat) := length (base z v).
Definition height (z:bool) v := if z then first v else secondV v-2.
Definition calls (z e:bool) v := if z then 2 else jobs e (first v).
Definition result z e v := batch (depth z v) (calls z e v) (base z v).
Definition row (z e:bool) l m := if z then branch1 (l++W) m else branch0 e (l++W) m.

Lemma fold_row : forall z e l m v, 2<=level v -> path l 0 z v ->
    row z e l m -> path m (height z v) false (result z e v).
Proof.
  intros z e l m [|a [|b t]] D R T; unfold level in D; cbn [length] in D; try lia.
  pose proof (proj1 (proj1 R)) as A.
  pose proof (proj2 (proj1 R)) as B0. inversion B0 as [|? ? Q0 ?].
  pose proof (path_fold _ _ _ _ R ltac:(discriminate)) as K.
  destruct z.
  - exact (use_one (l++W) m a (b::t) ltac:(cbn [length];lia) K A T).
  - exact (use_zero e (l++W) m a b t ltac:(lia) K A Q0 T).
Qed.
Lemma first_good : forall v, valid v -> good 2 (first v).
Proof. exact head_good. Qed.
Lemma second_good : forall v, 1<=level v -> valid v -> good 4 (secondV v).
Proof.
  intros [|a [|b t]] D V;unfold level in D;cbn [length] in D; try lia.
  destruct V as [_ V]. inversion V. assumption.
Qed.
Lemma base_ok : forall z v, valid v -> valid (base z v++[4]).
Proof.
  intros z v V. pose proof (proj2 (valid_input _ V)) as T.
  destruct z;apply valid_pad; [exact T|apply good_tl,T].
Qed.
Lemma length_tl : forall v:list nat, length (tl v)=length v-1.
Proof. intros [|a t];cbn [length tl];lia. Qed.
Lemma depth_level : forall z v, 2<=level v ->
    depth z v = if z then level v else level v-1.
Proof.
  intros [] v D; unfold depth,base,level in *; rewrite !length_tl;lia.
Qed.
Lemma n_calls : forall z e v, 2<=calls z e v<=first v+5.
Proof. intros [] [] v; unfold calls,jobs;lia. Qed.
