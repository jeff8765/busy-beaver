(** The common orientation of the eight-state G12 extension. The normalized
    table is recovered by reflection and relabeling in the last module. *)
From BB8 Require Export Individual82 KOnes KUniq.
From G12 Require Export GSteps.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition gm : TM := fun '(q,s) =>
  match q,s with
  | A,S0 => Some (S1,L,stH)
  | A,S1 => Some (S0,L,B)
  | B,S0 => Some (S0,L,C)
  | B,S1 => Some (S1,L,D)
  | C,S0 => Some (S1,L,E)
  | C,S1 => Some (S1,L,B)
  | D,S0 => Some (S1,L,A)
  | D,S1 => Some (S0,R,F)
  | E,S0 => Some (S1,L,G)
  | E,S1 => Some (S1,L,C)
  | F,S0 => Some (S1,R,D)
  | F,S1 => Some (S1,R,G)
  | G,S0 => Some (S1,L,F)
  | G,S1 => Some (S0,R,G)
  | stH,S0 => Some (S0,R,D)
  | stH,S1 => None
  end.
Notation "c ==> c'" := (c -[gm]->* c') (at level 40).
Notation blank := (const S0).
Notation config := (Q * tape)%type.
Definition tb (b:bool) := if b then S1 else S0.
Definition tq (q:gstate) : Q :=
  match q with
  | gA=>A | gB=>B | gC=>C | gD=>D | gE=>E | gF=>F | gG=>G | gH=>stH
  end.

(** [pl] and [pr] put an ordinary, left-to-right word on either side
    of a cut. Words on the left are reversed as they enter the stream. *)
Fixpoint pl (l:side) (w:bits) : side :=
  match w with [] => l | b::t => pl (tb b >> l) t end.
Fixpoint pr (w:bits) (r:side) : side :=
  match w with [] => r | b::t => tb b >> pr t r end.
Lemma pl_cat : forall a b l, pl l (a++b) = pl (pl l a) b.
Proof. induction a; intros; [reflexivity|apply IHa]. Qed.
Lemma pr_cat : forall a b r, pr (a++b) r = pr a (pr b r).
Proof. induction a; intros; [reflexivity|cbn [app pr]; rewrite IHa; reflexivity]. Qed.
Lemma pl_list : forall l a, pl l a = rev (map tb a) *> l.
Proof.
  intros l a. revert l. induction a; intros; [reflexivity|].
  cbn [map rev pl]. rewrite IHa,Str_app_assoc. reflexivity.
Qed.
Lemma pr_list : forall r a, pr a r = map tb a *> r.
Proof.
  intros r a. induction a; [reflexivity|]. cbn [map pr Str_app]. rewrite IHa. reflexivity.
Qed.
Lemma blank0 : S0 >> blank = blank.
Proof. exact (eq_sym (const_unfold _ S0)). Qed.

Lemma rep_plus : forall w i j, rep w (i+j) = rep w i ++ rep w j.
Proof.
  induction i; intros; [reflexivity|]. cbn [Nat.add rep]. rewrite IHi,app_assoc. reflexivity.
Qed.
Lemma rep_last : forall w n, rep w (S n) = rep w n ++ w.
Proof.
  intros. replace (S n) with (n+1) by lia. rewrite rep_plus. cbn [rep].
  rewrite app_nil_r. reflexivity.
Qed.

(** A right crossing reads a word, writes its image, and returns in
    the same state at the far edge. A left crossing goes the other way. *)
Definition goes (q:Q) (a b:bits) :=
  forall l r, l {{q}}> pr a r ==> pl l b {{q}}> r.
Definition back (q:Q) (a b:bits) :=
  forall l r, pl l a <{{q}} r ==> l <{{q}} pr b r.
Definition turns (l m:side) := forall r, l <{{B}} r ==> m {{F}}> r.
Definition fw := goes F.
Definition bw := back B.

Lemma goes_cat : forall q a b c d, goes q a b -> goes q c d ->
    goes q (a++c) (b++d).
Proof.
  intros q a b c d H J l r. rewrite pr_cat,pl_cat.
  eapply evstep_trans; [apply H|apply J].
Qed.
Lemma back_cat : forall q a b c d, back q a b -> back q c d ->
    back q (a++c) (b++d).
Proof.
  intros q a b c d H J l r. rewrite pr_cat,pl_cat.
  eapply evstep_trans; [apply J|apply H].
Qed.
Lemma goes_rep : forall q a b, goes q a b ->
    forall n, goes q (rep a n) (rep b n).
Proof.
  intros q a b H n. induction n.
  - intros l r. constructor.
  - apply goes_cat; [exact H|exact IHn].
Qed.
Lemma back_rep : forall q a b, back q a b ->
    forall n, back q (rep a n) (rep b n).
Proof.
  intros q a b H n. induction n.
  - intros l r. constructor.
  - apply back_cat; [exact H|exact IHn].
Qed.

Definition Vb : bits := [false;true;true;false;true;true;true;false].
Definition Jb : bits := [false;true].

(** Every fixed crossing below is proved by literal BusyCoq steps. *)
Lemma back_X : bw X X.
Proof. unfold bw,back. execute. Qed.
Lemma back_XW : bw (X++W) Vb.
Proof. unfold bw,back. execute. Qed.
Lemma back_P : bw P (midBits BP).
Proof. unfold bw,back. execute. Qed.
Lemma goes_Bp : fw (midBits BP) P.
Proof. unfold fw,goes. execute. Qed.
Lemma goes_XX : fw (X++X) (X++X).
Proof. unfold fw,goes. execute. Qed.
Lemma goes_V : fw Vb (X++X++Y++X).
Proof. unfold fw,goes. execute. Qed.
Lemma goes_XV : fw (X++Vb) (W++X++X).
Proof. unfold fw,goes. execute. Qed.
Lemma goes_J : fw Jb X.
Proof. unfold fw,goes. execute. Qed.
Lemma goes_100 : fw (X++[false]) Zb.
Proof. unfold fw,goes. execute. Qed.
Lemma back_CXX : back C (X++X) (midBits CXX).
Proof. unfold back. execute. Qed.
Lemma goes_GXX : goes G (X++X) (X++X).
Proof. unfold goes. execute. Qed.
Lemma goes_G11 : goes G (midBits CXX) (Y++Y).
Proof. unfold goes. execute. Qed.
Lemma bounce : forall l, l {{F}}> blank ==> l <{{B}} pr Jb blank.
Proof. execute. Qed.
Lemma turn_XY : forall l, turns (pl l (X++Y)) (pl l (Y++X)).
Proof. unfold turns. execute. Qed.
Lemma turn_XYY : forall l, turns (pl l (X++Y++Y)) (pl l W).
Proof. unfold turns. execute. Qed.
