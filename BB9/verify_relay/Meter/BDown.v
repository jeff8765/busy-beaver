(** Two fold estimates pay for one block in the previous countdown.
    The final omega covers both the last sweep and the clock bound. *)
From Meter Require Export BUpper BSeed.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque f evalR big Nat.iter omega.

Definition ready n k :=
  exists h b t, BPath.path (bank k W) h false (b::t) /\
    good 2 h /\ good 4 b /\ 3<=length t /\ 6<=b /\ small n h (b::t).

Lemma ready_from_high : forall n k h d, 3<=d -> good 2 h ->
    charged n (bank k W) h d -> ready n k.
Proof.
  intros n k h d D E (a & b & t & R & L & (A & B0 & P0) & V).
  pose proof (big_grows d ltac:(lia) 2 ltac:(lia)).
  pose proof (proj1 (proj1 R)) as H0.
  exists h,a,(b::t). split;[exact R|]. split;[exact E|].
  split;[split;[exact (proj1 H0)|lia]|]. split;[cbn [length];lia|].
  split;[lia|exact (room _ _ _ V)].
Qed.
Lemma return_to_bank : forall n k a b j z, 4<=j ->
    at_zero n (bank k signal) z a b j -> ready (omega n) k.
Proof.
  intros n k a b j z D R. destruct (even_start _ _ _ _ _ _ R) as [A B0].
  destruct z.
  - apply (ready_from_high _ k a j ltac:(lia) A).
    exact (fold_true _ _ _ _ _ _ R (signal_one k)).
  - apply (ready_from_high _ k (b-2) (j-1) ltac:(lia) (good_m2 _ _ B0)).
    exact (fold_false n _ _ a b j ltac:(lia) R (signal_zero k)).
Qed.
Lemma one_block : forall n k, ready n (S k) -> ready (omega (omega n)) k.
Proof.
  intros n k (h & b & t & R & E & B0 & D & K & V).
  pose proof (use_zero n _ _ h b t ltac:(lia) R E B0 V (spend k)) as U.
  destruct (split_even (b-2) (fewer _ B0)) as [z Z].
  destruct (settle _ _ _ _ z (same_signal k) U Z) as [a [c [J H]]].
  pose proof (quarters (b-2)).
  exact (return_to_bank _ k a c (length t+(b-2)/4) z ltac:(lia) J).
Qed.
Theorem down : forall k n, ready n k ->
    exists time score, G12.GEndpoint.run_Z Bank.GNorm.champion time score /\
                       time<=Nat.iter (2*k+1) omega n.
Proof.
  induction k as [|k IH];intros n R.
  - change (2*0+1) with 1. rewrite !its,it0. destruct R as (h & b & t & H & [E K] & _ & _ & _ & V).
    exact (finish _ _ _ H ltac:(lia) V).
  - replace (2*S k+1) with (S (S (2*k+1))) by lia.
    rewrite itr,itr. exact (IH _ (one_block _ _ R)).
Qed.

Lemma load : forall n a b j, at_zero n short true a b j ->
    40<=j -> a=4*(a/4) -> ready (omega n) (1+2*(a/4)).
Proof.
  intros n a b j [t [R [J N]]] D A.
  destruct short_make as [r [T1 T2]].
  pose proof (proj1 (proj1 R)) as G0.
  pose proof (BPath.path_fold _ _ _ _ R ltac:(discriminate)) as U.
  pose proof (BPath.path_even _ _ _ _ _ _ U ltac:(destruct G0;lia) (proj1 G0) T1) as V.
  replace (a-2+3) with (a+1) in V by (destruct G0;lia).
  set (w:=(b::t)++[4]).
  assert (L:length w=j+1) by (unfold w;rewrite length_app;cbn [length];lia).
  pose proof (positive j _ _ _ _ _ V L (tail_ones _ G0) T2) as P0.
  replace (a+1-1+0) with a in P0 by lia.
  pose proof (spend_limit n a (b::t) j 1 a (small_fold _ _ _ N)
      ltac:(cbn [length];lia) ltac:(lia) ltac:(lia) ltac:(lia) (small_head _ _ _ _ N)) as B0.
  rewrite its,it0 in B0. fold w in B0.
  assert (Vw:valid w) by (exact (proj1 V)).
  pose proof (second_big j w ltac:(lia) Vw) as G.
  pose proof (big_grows j ltac:(lia) 2 ltac:(lia)).
  pose proof (f_length j w) as L1.
  fold w in P0.
  destruct (f j w) as [|x [|y u]];try (cbn [length] in L1;lia).
  cbn [length] in L1. cbn [hd tl] in G.
  rewrite A in P0,B0.
  destruct (make_pairs _ (a/4) 1 x y u P0 B0) as [v [H0 [H1 H2]]].
  pose proof (BPath.path_fold _ _ _ _ H0 ltac:(discriminate)) as C0.
  unfold bank in C0. rewrite app_nil_r in C0.
  pose proof (proj1 (proj1 H0)) as Hx.
  pose proof (proj2 (proj1 H0)) as K. inversion K as [|? ? Hy ?].
  exists x,y,v. split;[exact C0|]. split;[exact Hx|]. split;[exact Hy|].
  split;[lia|]. split;[lia|exact (small_fold _ _ _ H2)].
Qed.
