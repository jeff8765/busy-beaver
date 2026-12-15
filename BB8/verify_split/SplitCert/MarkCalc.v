(** Exact affine updates for insertion counts. Every arithmetic
    comparison is justified by the current spaced valuation. *)
From SplitCert Require Export Engine.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition marks_safe (n:nat) (m:list lin) := forallb (lnonneg n) m.
Lemma marks_safe_ok : forall n m l,
    marks_safe n m=true -> spaced l -> length l=n -> safe (vals l m).
Proof.
  intros n m l H S L. unfold marks_safe in H. unfold vals.
  induction m as [|x t I]; [constructor|].
  apply andb_true_iff in H as [P Q]. constructor.
  - exact (lnonneg_ok _ _ P _ S L).
  - exact (I Q).
Qed.

(** A kill must match the represented constant exactly. A make is a
    new constant. All retained positions are shifted by the given amount. *)
Fixpoint join_marks (g:list glue) (m:list lin) : option (list lin) :=
  match g,m with
  | [],[] => Some []
  | kill k::t,x::u =>
    if agrees x (lit (Z.of_nat k)) then join_marks t u else None
  | make k::t,_ => option_map (cons (lit (Z.of_nat k))) (join_marks t m)
  | GWordAPI.shift d::t,x::u => option_map (cons (offset x d)) (join_marks t u)
  | _,_ => None
  end.
Lemma join_marks_ok : forall g m n, join_marks g m=Some n -> forall l,
    aligned g (vals l m) (vals l n).
Proof.
  induction g as [|[k|k|d] g I]; intros m n H l.
  - destruct m; [injection H as <-;constructor|discriminate].
  - destruct m as [|x m]; [discriminate|]. cbn [join_marks] in H.
    destruct (agrees x (lit (Z.of_nat k))) eqn:A; [|discriminate].
    change (aligned (kill k::g) (number l x::vals l m) (vals l n)).
    rewrite (agrees_ok _ _ A l),lit_ok. constructor. apply I,H.
  - cbn [join_marks] in H.
    destruct (join_marks g m) as [w|] eqn:E; [|discriminate].
    injection H as <-. unfold vals. cbn [map]. rewrite lit_ok. constructor. apply I,E.
  - destruct m as [|x m]; [discriminate|]. cbn [join_marks] in H.
    destruct (join_marks g m) as [w|] eqn:E; [|discriminate].
    injection H as <-. unfold vals. cbn [map]. rewrite offset_ok. constructor. apply I,E.
Qed.

Definition shift_mark (u:lin) (d:Z) (x:lin) :=
  if Z.eqb d 0 then x else ladd x (scale d u).
Lemma shift_mark_ok : forall l u d x,
    number l (shift_mark u d x) = (number l x+number l u*d)%Z.
Proof.
  intros l u d x. unfold shift_mark. destruct (Z.eqb d 0) eqn:D.
  - apply Z.eqb_eq in D. subst d. ring.
  - rewrite ladd_ok,scale_ok. ring.
Qed.
Fixpoint shift_marks (u:lin) (ds:list Z) (m:list lin) : option (list lin) :=
  match ds,m with
  | [],[] => Some []
  | d::t,x::w => option_map (cons (shift_mark u d x)) (shift_marks u t w)
  | _,_ => None
  end.
Lemma shift_marks_ok : forall u ds m n, shift_marks u ds m=Some n ->
    forall l q, number l u=Z.of_nat q -> adjusted q ds (vals l m) (vals l n).
Proof.
  intros u ds. induction ds as [|d ds I]; intros [|x m] n H l q Q;
    try discriminate.
  - injection H as <-. constructor.
  - cbn [shift_marks] in H.
    destruct (shift_marks u ds m) as [w|] eqn:E; [|discriminate].
    injection H as <-. unfold vals. cbn [map]. rewrite shift_mark_ok,Q.
    constructor. apply I;assumption.
Qed.

Definition loop_count (n:nat) (h:lin) (m:list lin) (r:recurrence) : option lin :=
  match nth_error (h::m) (which r) with
  | None => None
  | Some x =>
    if Z.ltb 0 (stride r) then
      match exactq (offset x (-stop r)) (stride r) with
      | None => None
      | Some u => if leq n (lit 2) u then Some u else None
      end
    else None
  end.
Lemma loop_count_ok : forall n h m r u, loop_count n h m r=Some u ->
    forall l, spaced l -> length l=n -> exists q, 2<=q /\ number l u=Z.of_nat q.
Proof.
  intros n h m r u H l S L. unfold loop_count in H.
  destruct (nth_error (h::m) (which r)) as [x|]; [|discriminate].
  destruct (Z.ltb 0 (stride r)); [|discriminate].
  destruct (exactq (offset x (-stop r)) (stride r)) as [y|]; [|discriminate].
  destruct (leq n (lit 2) y) eqn:P; [|discriminate]. injection H as <-.
  pose proof (leq_ok _ _ _ P _ S L) as Q. rewrite lit_ok in Q.
  exists (Z.to_nat (number l y)). lia.
Qed.
