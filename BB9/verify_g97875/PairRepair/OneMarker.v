(** On the last passage two leading powers in the seventh marker
    cancel. At the end of plan 14624, counting from zero, its value y
    satisfies 300 y = 72 x + 5628, where x is the second marker
    just before plan 14467. The pullback checker verifies this
    relation through all 158 plans, including the last one. *)
From PairRepair Require Export Cancellation.
Set Default Goal Selector "!".
Open Scope Z_scope.
Local Opaque factorM unitB.

Definition old_side : Back.form := ([0;72;0;0;0;0],5628).
Definition new_side : Back.form := ([0;0;0;0;0;0;300],0).
Definition old_box ts :=
 match nth_error ts 1 with
 | Some (Item false (high _ s _ _)) => Some (grow_box (scale_box 72 s) (Z.abs 5628))
 | _=>None
 end.
Lemma old_value xs : apply_form old_side xs=72*nth 1 xs 0+5628.
Proof.
 destruct xs as [|a [|b [|c [|d [|e [|f xs]]]]]];
   unfold apply_form,old_side;cbn [fst snd linear nth hd tl];try rewrite linear_empty;ring.
Qed.
Lemma new_value xs : apply_form new_side xs=300*nth 6 xs 0.
Proof.
 destruct xs as [|a [|b [|c [|d [|e [|f [|g xs]]]]]]];
   unfold apply_form,new_side;cbn [fst snd linear nth hd tl];try rewrite linear_empty;ring.
Qed.
Lemma old_box_ok E ts xs r : healthy E -> tally E ts xs -> old_box ts=Some r ->
 covers (upto E) (table E) r (apply_form old_side xs).
Proof.
 intros A T. unfold old_box.
 destruct (nth_error ts 1) as [[[] [c|c s p m]]|] eqn:L;try discriminate.
 intros H. inversion H;subst r.
 destruct (lookup_count _ _ _ _ _ T L) as [x [X D]].
 change (represents E (high c s p m) x) in D.
 rewrite old_value,(@nth_error_nth _ xs 1 x 0 X).
 apply (bump_ok _ _ (scale_box 72 s) (72*x) 5628);[assumption|].
 apply scale_ok. exact (proj1 D).
Qed.
Definition one_marker := Patch old_side new_side 6 300 old_box
 ltac:(lia) new_value old_box_ok.
Print Assumptions old_box_ok.
