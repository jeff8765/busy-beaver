(** A period and the marked repetition commute. Moving a marker left
    across any number of literal periods therefore changes no word.
    The accumulator is reversed to keep each literal insertion linear. *)
From Split Require Export GWordOp.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition primitive (k:unitKind) :=
  match k with XX=>X | XZ=>P | YYYY=>[false] end.
Lemma primitive_commutes : forall k n,
    primitive k ++ rep (unitBits k) n = rep (unitBits k) n ++ primitive k.
Proof.
  intros k n. induction n as [|n I].
  - cbn [rep app]. rewrite app_nil_r. reflexivity.
  - cbn [rep]. rewrite app_assoc,<- (app_assoc (unitBits k)).
    assert (H : primitive k ++ unitBits k = unitBits k ++ primitive k)
      by (destruct k; reflexivity).
    rewrite H,<-app_assoc,I. reflexivity.
Qed.

Fixpoint slide (n:nat) (k:unitKind) (i:nat) (s:list token) : list token :=
  match n with
  | 0 => mark k i::s
  | S m =>
    let p := rev (primitive k) in
    match cutLiteral p s with
    | Some t => map bit p ++ slide m k i t
    | None => mark k i::s
    end
  end.
Fixpoint stackWord (s w:list token) : list token :=
  match w with
  | [] => s
  | bit b::t => stackWord (bit b::s) t
  | mark k i::t => stackWord (slide (length s) k i s) t
  end.
Definition packWord w := rev' (stackWord [] w).

Definition stackBits (v:nat->nat) (s:list token) := render v (rev s).
Lemma stackLiteral : forall v p s,
    stackBits v (map bit (rev p)++s) = stackBits v s ++ p.
Proof.
  intros. unfold stackBits. rewrite rev_app_distr,map_rev,rev_involutive.
  apply w_render_more.
Qed.
Lemma stackPush : forall v x s,
    stackBits v (x::s) = stackBits v s ++ expand v x.
Proof.
  intros v x s. unfold stackBits. cbn [rev]. rewrite w_render_cat.
  cbn [render]. rewrite app_nil_r. reflexivity.
Qed.
Lemma slide_ok : forall v n k i s,
    stackBits v (slide n k i s) = stackBits v s ++ rep (unitBits k) (v i).
Proof.
  intros v n. induction n as [|n I]; intros k i s.
  - apply stackPush.
  - cbn [slide]. destruct (cutLiteral (rev (primitive k)) s) as [t|] eqn:H.
    + apply cutLiteral_ok in H. subst s.
      rewrite !stackLiteral,I,<- !app_assoc,primitive_commutes. reflexivity.
    + apply stackPush.
Qed.
Lemma stackWord_ok : forall v w s,
    stackBits v (stackWord s w) = stackBits v s ++ render v w.
Proof.
  intros v w. induction w as [|[b|k i] w I]; intros s.
  - cbn [stackWord render]. rewrite app_nil_r. reflexivity.
  - cbn [stackWord render]. rewrite I,stackPush,app_assoc. reflexivity.
  - cbn [stackWord render]. rewrite I,slide_ok,app_assoc. reflexivity.
Qed.
Lemma packWord_ok : forall v w, render v (packWord w) = render v w.
Proof.
  intros. unfold packWord. rewrite w_rev. exact (stackWord_ok v w []).
Qed.

Definition sameKind (a b:unitKind) :=
  match a,b with XX,XX | XZ,XZ | YYYY,YYYY => true | _,_ => false end.
Definition sameToken (a b:token) :=
  match a,b with
  | bit x,bit y => Bool.eqb x y
  | mark k i,mark l j => andb (sameKind k l) (Nat.eqb i j)
  | _,_ => false
  end.
Fixpoint sameWord (a b:list token) : bool :=
   match a,b with
   | [],[] => true
   | x::u,y::v => if sameToken x y then sameWord u v else false
   | _,_ => false
   end.
Lemma sameToken_ok : forall x y, sameToken x y=true -> x=y.
Proof.
  intros [x|k i] [y|l j] E; try discriminate.
  - destruct x,y; (reflexivity || discriminate).
  - cbn [sameToken] in E. apply andb_true_iff in E as [K J].
    apply Nat.eqb_eq in J. subst j. destruct k,l; (reflexivity || discriminate).
Qed.
Lemma sameWord_ok : forall a b, sameWord a b=true -> a=b.
Proof.
  induction a as [|x a I]; intros [|y b] H; try discriminate; [reflexivity|].
  cbn [sameWord] in H. destruct (sameToken x y) eqn:E; [|discriminate].
  rewrite (sameToken_ok _ _ E),(I _ H). reflexivity.
Qed.
