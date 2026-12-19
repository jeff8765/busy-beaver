From UMeter Require Export Guard.
From USeven Require Export GBlank.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Local Notation "c ==! d" := (way 0 c d) (at level 40).
Local Notation "c ==[ k ]! d" := (way k c d) (at level 40).
Definition compact_goes (q:Q) (a b:bits) :=
  forall l r, l {{q}}> pr a r ==! pl l b {{q}}> r.
Definition compact_back (q:Q) (a b:bits) :=
  forall l r, pl l a <{{q}} r ==! l <{{q}} pr b r.
Definition compact_turns cost (l m:side) := forall r, l <{{B}} r ==[cost]! m {{F}}> r.
Definition compact_fw := compact_goes F.
Definition compact_bw := compact_back B.

Lemma compact_goes_cat : forall q a b c d, compact_goes q a b -> compact_goes q c d ->
    compact_goes q (a++c) (b++d).
Proof.
  intros q a b c d H J l r. rewrite pr_cat,pl_cat.
  eapply prepend; [apply H|apply J].
Qed.
Lemma compact_back_cat : forall q a b c d, compact_back q a b -> compact_back q c d ->
    compact_back q (a++c) (b++d).
Proof.
  intros q a b c d H J l r. rewrite pr_cat,pl_cat.
  eapply prepend; [apply J|apply H].
Qed.
Lemma compact_goes_rep : forall q a b, compact_goes q a b ->
    forall n, compact_goes q (rep a n) (rep b n).
Proof.
  intros q a b H n. induction n.
  - intros l r. constructor.
  - apply compact_goes_cat; [exact H|exact IHn].
Qed.
Lemma compact_back_rep : forall q a b, compact_back q a b ->
    forall n, compact_back q (rep a n) (rep b n).
Proof.
  intros q a b H n. induction n.
  - intros l r. constructor.
  - apply compact_back_cat; [exact H|exact IHn].
Qed.


(** A right move is free when a one remains on the left, even if it
    first has to write that one. A left move uses the guard lemma. *)
Ltac has_mark :=
  first [assumption | apply nonblank;left;reflexivity | apply nonblank;right;has_mark].
Ltac clean_one :=
  first [eapply uncharged_left;[reflexivity|] |
         eapply uncharged_right;[reflexivity|has_mark|] ].
Ltac bounded_walk :=
  intros; repeat (first [solve [apply way_refl] | clean_one]).

Lemma compact_back_X : compact_bw X X.
Proof. unfold compact_bw,compact_back. bounded_walk. Qed.
Lemma compact_back_XW : compact_bw (X++W) Vb.
Proof. unfold compact_bw,compact_back. bounded_walk. Qed.
Lemma compact_back_P : compact_bw P (midBits BP).
Proof. unfold compact_bw,compact_back. bounded_walk. Qed.
Lemma compact_goes_Bp : compact_fw (midBits BP) P.
Proof. unfold compact_fw,compact_goes. bounded_walk. Qed.
Lemma compact_goes_XX : compact_fw (X++X) (X++X).
Proof. unfold compact_fw,compact_goes. bounded_walk. Qed.
Lemma compact_goes_V : compact_fw Vb (X++X++Y++X).
Proof. unfold compact_fw,compact_goes. bounded_walk. Qed.
Lemma compact_goes_XV : compact_fw (X++Vb) (W++X++X).
Proof. unfold compact_fw,compact_goes. bounded_walk. Qed.
Lemma compact_goes_J : compact_fw Jb X.
Proof. unfold compact_fw,compact_goes. bounded_walk. Qed.
Lemma compact_goes_100 : compact_fw (X++[false]) Zb.
Proof. unfold compact_fw,compact_goes. bounded_walk. Qed.
Lemma compact_bounce : forall l, l {{F}}> blank ==! l <{{B}} pr Jb blank.
Proof. bounded_walk. Qed.
Lemma compact_turn_XY : forall l, l<>blank -> compact_turns 0 (pl l (X++Y)) (pl l (Y++X)).
Proof. unfold compact_turns. bounded_walk. Qed.
Lemma compact_turn_XYY : forall l, compact_turns 0 (pl l (X++Y++Y)) (pl l W).
Proof. unfold compact_turns. bounded_walk. Qed.

Lemma compact_marked_cat : forall l a, l<>blank -> pl l a<>blank.
Proof.
  intros l a. revert l. induction a;intros l H;[exact H|].
  apply IHa. apply nonblank. right. exact H.
Qed.
Lemma compact_marked_x : forall l h, 0<h -> pl l (xr h)<>blank.
Proof.
  intros l [|h] H;[lia|]. rewrite rep_last,pl_cat. cbn [pl X tb].
  apply nonblank. right. apply nonblank. left. reflexivity.
Qed.
