(** Compare the final interval and each integer derivative with the
    target rows. At an absent X coordinate the value and the row vanish. *)
From PairRound Require Export Entrance.
Set Default Goal Selector "!".
Open Scope Z_scope.
Local Opaque Nat.iter f big pulse Nat.pow evalR Z.pow Q0 factorM.

Definition inside s t :=
 (point s=?point t)%N && (lo t<=?lo s) && (hi s<=?hi t).
Lemma inside_ok w n s t x :
 covers n w s x -> inside s t=true -> covers n w t x.
Proof.
 intros [D [A B]]. unfold inside.
 rewrite !andb_true_iff,N.eqb_eq,!Z.leb_le. intros [[C L] U].
 rewrite C in A,B,D. pose proof (weight_pos w (point t)).
 split;[exact D|]. split;nia.
Qed.
Fixpoint row_equal (r t:row) :=
 match r,t with
 | [],[]=>true
 | a::b,c::d=>(a=?c) && row_equal b d
 | _,_=>false end.
Lemma row_equal_ok r t : row_equal r t=true -> r=t.
Proof.
 revert t. induction r;intros [|b t];cbn [row_equal];try discriminate;auto.
 rewrite andb_true_iff,Z.eqb_eq. intros [-> H]. now rewrite (IHr _ H).
Qed.
Definition matrix := axis -> row.
Definition cell f n i t r :=
 match t with
 | lit _=>false
 | high c s _ v=>
   (c=?basis f i) && inside s (shape_box f n i) && row_equal v r
 end.
Definition response E f i r x :=
 boxed f (upto E) (table E) i x /\
 forall H y,cond E H y -> (H|factorM*(x-basis f i)-dot r y).
Lemma cell_ok E f i t r x :
 (i=axX -> markerX f=true) -> represents E t x ->
 cell f (upto E) i t r=true -> response E f i r x.
Proof.
 intros P. destruct t as [c|c s p v];[discriminate 2|].
 intros (B & _ & D). unfold cell.
 rewrite !andb_true_iff,Z.eqb_eq. intros [[J K] L].
 apply row_equal_ok in L. subst c v. split.
 - pose proof (inside_ok _ _ _ _ _ B K) as W.
   unfold boxed. destruct i;try rewrite P by reflexivity;exact W.
 - intros H y A. exact (fits_factor _ _ _ (D H y A)).
Qed.

Definition check_fields f n ts r :=
 match ts with
 | [a]=>negb (markerX f) && geqC (norm a) 105 && row_equal r []
 | [a;b]=>markerX f && geqC (norm a) 105 && negb (loose b) &&
           cell f n axX (plusC (norm b) 15) r
 | _=>false end.
Lemma enough_mark E a x :
 healthy E -> measured E a x -> geqC (norm a) 105=true -> 105<=x.
Proof.
 intros A. unfold measured. destruct (loose a).
 - intros (z & X & D) B. pose proof (geq_ok _ _ _ _ A X B). lia.
 - apply (geq_ok _ _ _ _ A).
Qed.
Definition marker_values f x xs :=
 exists p, 105<=p /\ xs=if markerX f then [p;x-15] else [p].
Lemma fields_ok E f ts xs r :
 healthy E -> tally E ts xs -> check_fields f (upto E) ts r=true ->
 exists x,marker_values f x xs /\ response E f axX r x.
Proof.
 intros A T. destruct ts as [|a [|b [|c ts]]];try discriminate.
 - cbn [check_fields]. rewrite !andb_true_iff,negb_true_iff.
   intros [[N G] D]. apply row_equal_ok in D. subst r.
   inversion T as [|? p ? ? H J];subst. inversion J;subst.
   exists 0. split.
   + exists p. split;[exact (enough_mark _ _ _ A H G)|now rewrite N].
   + split;[unfold boxed;now rewrite N|].
     intros K y U. destruct f;try discriminate. unfold basis,entries. cbn [dx dot].
     replace (factorM*(0-0)-0) with 0 by ring. apply Z.divide_0_r.
 - cbn [check_fields]. rewrite !andb_true_iff,negb_true_iff.
   intros [[[M G] N] D]. inversion T as [|? p ? ? H J];subst.
   inversion J as [|? x ? ? L U];subst. inversion U;subst.
   exists (x+15). split.
   + exists p. split;[exact (enough_mark _ _ _ A H G)|].
     rewrite M. replace (x+15-15) with x by ring. reflexivity.
   + unfold measured in L. rewrite N in L.
     exact (cell_ok E f axX _ r _ (fun _=>M) (plus_ok _ _ _ 15 A L) D).
Qed.
Print Assumptions fields_ok.
