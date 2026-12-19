(** Recompute the interval of just one marker after the cancellation.
    Keep the original center, low digits and affine coordinates. *)
From PairRepair Require Export Back.
From PairRound Require Export Execute.
Set Default Goal Selector "!".
Open Scope Z_scope.
Local Opaque factorM unitB.

Definition start_form : form := ([0;24;-36;0],2828).
Definition end_form : form := ([0;0;0;0;250;0;0],0).
Definition box_for ts :=
  match nth_error ts 1, nth_error ts 2 with
  | Some (Item false (high _ s _ _)),Some (Item false (lit q)) =>
      Some (grow_box (scale_box 24 s) (Z.abs (2828-36*q)))
  | _,_=>None
  end.

Lemma linear_empty xs : linear [] xs=0.
Proof.
  induction xs as [|x xs IH]; [reflexivity|].
  cbn [linear tl hd]. rewrite IH. ring.
Qed.
Lemma start_form_value xs :
    apply_form start_form xs = 24*nth 1 xs 0+(2828-36*nth 2 xs 0).
Proof.
  destruct xs as [|a [|b [|c [|d xs]]]];
    unfold apply_form,start_form;cbn [fst snd linear nth hd tl];try rewrite linear_empty;ring.
Qed.
Lemma end_form_value xs : apply_form end_form xs = 250*nth 4 xs 0.
Proof.
  destruct xs as [|a [|b [|c [|d [|e [|f [|g xs]]]]]]];
    unfold apply_form,end_form;cbn [fst snd linear nth hd tl];try rewrite linear_empty;ring.
Qed.
Lemma box_for_ok E ts xs r : healthy E -> tally E ts xs -> box_for ts=Some r ->
    covers (upto E) (table E) r (apply_form start_form xs).
Proof.
  intros A T. unfold box_for.
  destruct (nth_error ts 1) as [[[] [c|c s p m]]|] eqn:L;try discriminate.
  destruct (nth_error ts 2) as [[[] [q|q v h w]]|] eqn:R;try discriminate.
  intros H. inversion H;subst r.
  destruct (lookup_count _ _ _ _ _ T L) as [x [X D]].
  destruct (lookup_count _ _ _ _ _ T R) as [y [Y U]].
  change (y=q) in U. subst y. change (represents E (high c s p m) x) in D.
  rewrite start_form_value,(@nth_error_nth _ xs 1 x 0 X),(@nth_error_nth _ xs 2 q 0 Y).
  apply bump_ok; [assumption|]. apply scale_ok. exact (proj1 D).
Qed.

Fixpoint repaint (i:nat) (r:box) (ts:list item) : option (list item) :=
  match i,ts with
  | O, Item false (high c _ p a)::t =>
    Some (exact_count (high c r p a)::t)
  | S j,t::us=>option_map (cons t) (repaint j r us)
  | _,_=>None
  end.

Lemma repaint_ok E i r ts xs us :
    tally E ts xs -> covers (upto E) (table E) r (nth i xs 0) ->
    repaint i r ts=Some us -> tally E us xs.
Proof.
  intros T. revert i us. induction T as [|t x ts xs H T IH];intros [|i] us G0 J;
      cbn [repaint] in J;try discriminate.
  - destruct t as [[] [c|c s p a]];try discriminate.
    inversion J;subst us. constructor;[|exact T].
    change (represents E (high c s p a) x) in H.
    change (represents E (high c r p a) x).
    split;[exact G0|exact (proj2 H)].
  - destruct (repaint i r ts) as [ys|] eqn:K;[|discriminate].
    inversion J;subst us. constructor;[exact H|eapply IH;eassumption].
Qed.

Definition reversible g :=
  forallb (fun t=>match t with GWordAPI.shift d=>d<=?0 | _=>true end) g.
Lemma reverse_safe g xs ys : aligned g xs ys -> reversible g=true -> safe ys -> safe xs.
Proof.
  intro H. induction H as [|n g xs ys A IH|n g xs ys A IH|d g xs ys x A IH];intros C0 S0.
  - constructor.
  - constructor;[lia|apply IH;assumption].
  - inversion S0;subst. apply IH;assumption.
  - unfold reversible in C0. cbn [forallb] in C0.
    apply andb_true_iff in C0 as [D C]. apply Z.leb_le in D.
    inversion S0;subst. constructor;[lia|apply IH;assumption].
Qed.

(** After plan 21184 on the U166 exit, the fourth marker y obeys
    20*y = 32*x + 34*z + 2168 where x and z are the third and
    fourth markers on entry to plan 21157. *)
Definition exit_in : form := ([0;0;32;34;0;0;0],2168).
Definition exit_out : form := ([0;0;0;20;0;0;0],0).
Definition exit_box ts :=
  match nth_error ts 2, nth_error ts 3 with
  | Some (Item false (high _ s _ _)),Some (Item false (high _ t _ _)) =>
      Some (grow_box (combine_box (scale_box 32 s) (scale_box 34 t)) (Z.abs 2168))
  | _,_=>None
  end.
Lemma exit_in_value xs :
    apply_form exit_in xs = 32*nth 2 xs 0+34*nth 3 xs 0+2168.
Proof.
  destruct xs as [|a [|b [|c [|d [|e [|f [|g xs]]]]]]];
    unfold apply_form,exit_in;cbn [fst snd linear nth hd tl];try rewrite linear_empty;ring.
Qed.
Lemma exit_out_value xs : apply_form exit_out xs = 20*nth 3 xs 0.
Proof.
  destruct xs as [|a [|b [|c [|d [|e [|f [|g xs]]]]]]];
    unfold apply_form,exit_out;cbn [fst snd linear nth hd tl];try rewrite linear_empty;ring.
Qed.
Lemma exit_box_ok E ts xs r : healthy E -> tally E ts xs -> exit_box ts=Some r ->
    covers (upto E) (table E) r (apply_form exit_in xs).
Proof.
  intros A T. unfold exit_box.
  destruct (nth_error ts 2) as [[[] [c|c s p m]]|] eqn:L;try discriminate.
  destruct (nth_error ts 3) as [[[] [q|q v h w]]|] eqn:R;try discriminate.
  intros H. inversion H;subst r.
  destruct (lookup_count _ _ _ _ _ T L) as [x [X D]].
  destruct (lookup_count _ _ _ _ _ T R) as [y [Y U]].
  change (represents E (high c s p m) x) in D.
  change (represents E (high q v h w) y) in U.
  rewrite exit_in_value,(@nth_error_nth _ xs 2 x 0 X),(@nth_error_nth _ xs 3 y 0 Y).
  apply (bump_ok _ _ (combine_box (scale_box 32 s) (scale_box 34 v)) (32*x+34*y) 2168);
    [assumption|]. apply combine_ok;[assumption| |].
  - apply scale_ok. exact (proj1 D).
  - apply scale_ok. exact (proj1 U).
Qed.

Record patch := Patch {
  src : form;
  dst : form;
  target : nat;
  factor : Z;
  estimator : list item -> option box;
  valid_factor : 0<factor;
  valid_end : forall xs, apply_form dst xs = factor*nth target xs 0;
  valid_begin : forall E ts xs r, healthy E -> tally E ts xs -> estimator ts=Some r ->
      covers (upto E) (table E) r (apply_form src xs)
}.
Definition w208_patch := Patch start_form end_form 4 250 box_for
    ltac:(lia) end_form_value box_for_ok.
Definition u166_patch := Patch exit_in exit_out 3 20 exit_box
    ltac:(lia) exit_out_value exit_box_ok.
