(** A bound for all word turns, including the G transitions that
    can traverse a long block and erase each bit in it. *)
From Split Require Export UMeasure.
Set Default Goal Selector "!".
Local Open Scope nat_scope.

Definition forward_fee j q a b :=
  forall l r, way j (l {{q}}> pr a r) (pl l b {{q}}> r).
Definition reverse_fee j q a b :=
  forall l r, way j (pl l a <{{q}} r) (l <{{q}} pr b r).
Lemma repeat_fee : forall j q a b, forward_fee j q a b ->
   forall n, forward_fee (n*j) q (rep a n) (rep b n).
Proof.
  intros j q a b F n. induction n;intros l r;[constructor|].
  cbn [rep Nat.mul]. rewrite pl_cat,pr_cat. eapply join;[apply F|apply IHn].
Qed.
Lemma reverse_repeat_fee : forall j q a b, reverse_fee j q a b ->
   forall n, reverse_fee (n*j) q (rep a n) (rep b n).
Proof.
  intros j q a b F n. induction n;intros l r;[constructor|].
  cbn [rep Nat.mul]. rewrite pl_cat,pr_cat,Nat.add_comm. eapply join;[apply IHn|apply F].
Qed.

Ltac paid_walk :=
  intros; eapply way_more;
    [repeat (first [solve [apply (way_refl 0)] |
       eapply pay; [first [eapply step_left;reflexivity|eapply step_right;reflexivity]|]])|lia].

Lemma forward_GX : forward_fee 32 G (X++X) (X++X).
Proof. unfold forward_fee. paid_walk. Qed.
Lemma forward_G1 : forward_fee 32 G (midBits CXX) (Y++Y).
Proof. unfold forward_fee. paid_walk. Qed.
Lemma reverse_C : reverse_fee 32 C (X++X) (midBits CXX).
Proof. unfold reverse_fee. paid_walk. Qed.

Lemma day_ordinary : forall v out l r q b c, ordinary l r q b=Some c ->
    way 1 (tq q,(leftStack v l,tb b,rightStack v r out)) (readCursor v out c).
Proof.
  intros v out l r [] [] c H;
    try discriminate;injection H as <-;
    eapply (pay _ _ _ 0);try solve [apply way_refl];
    (apply step_left || apply step_right);reflexivity.
Qed.
Lemma cross_fee : forall v out c d, cross c=Some d ->
    way ((S (span v c))*32) (readCursor v out c) (readCursor v out d).
Proof.
  intros v out [l r [] q] d H.
  - destruct r as [|[b|k i] r];[discriminate| |].
    + eapply way_more;[exact (day_ordinary v out l r q b d H)|lia].
    + destruct q,k;try discriminate;injection H as <-.
      * eapply way_more;[exact (compact_goes_rep F _ _ compact_goes_XX (v i) _ _)|lia].
      * eapply way_more;[exact (compact_goes_rep F _ _ compact_goes_Bp (v i) _ _)|lia].
      * eapply way_more;[exact (repeat_fee _ _ _ _ forward_GX (v i) _ _)|].
        unfold span. cbn [rst right_size]. rewrite rep_size.
        change (length (midBits BXX)) with 4. lia.
      * eapply way_more;[exact (repeat_fee _ _ _ _ forward_G1 (v i) _ _)|].
        unfold span. cbn [rst right_size]. rewrite rep_size.
        change (length (midBits CXX)) with 4. lia.
  - destruct l as [|[b|k i] l].
    + eapply way_more;[exact (day_ordinary v out [] r q false d H)|lia].
    + eapply way_more;[exact (day_ordinary v out l r q b d H)|lia].
    + destruct q,k;try discriminate;injection H as <-.
      * eapply way_more;[exact (compact_back_rep B _ _ (compact_back_cat B _ _ _ _ compact_back_X compact_back_X) (v i) _ _)|lia].
      * eapply way_more;[exact (compact_back_rep B _ _ compact_back_P (v i) _ _)|lia].
      * eapply way_more;[exact (reverse_repeat_fee _ _ _ _ reverse_C (v i) _ _)|].
        unfold span. cbn [lst]. rewrite render_size. cbn [expand]. rewrite rep_size.
        change (length (unitBits XX)) with 4. lia.
Qed.

Lemma seek_fee : forall fuel v out c dst, seek fuel c=Some dst ->
    way (fuel*((span v c+fuel)*32)) (readCursor v out c) (pl blank (render v dst) {{F}}> out).
Proof.
  induction fuel as [|n IH];intros v out c dst H;[discriminate|].
  cbn [seek] in H. destruct (exitWord c) as [w|] eqn:E.
  - injection H as <-. rewrite (exit_ok v out c w E). constructor.
  - destruct (cross c) as [d|] eqn:T;[|discriminate].
    eapply way_more;[exact (join _ _ _ (cross_fee v out _ _ T) _ _ (IH v out _ _ H))|].
    pose proof (growth_cross v _ _ T). rewrite Nat.mul_succ_l.
    apply Nat.add_le_mono;[lia|apply Nat.mul_le_mono_l;lia].
Qed.
Definition turn_fee (fuel n:nat) := fuel*((n+fuel)*32).
Lemma turn_priced : forall fuel v src dst,
   sweepFuel fuel src=Some dst ->
   compact_turns (turn_fee fuel (length (render v src))) (pl blank (render v src)) (pl blank (render v dst)).
Proof.
  intros fuel v src dst H out.
  pose proof (seek_fee fuel v out (Cursor (rev' src) [] false gB) dst H) as J.
  rewrite start_size in J. cbn [readCursor rightStack tq] in J. rewrite left_render in J.
  unfold rev' in J. rewrite <-rev_alt,rev_involutive in J. exact J.
Qed.
Lemma short_priced : forall l m, short_turn l m ->
   compact_turns (turn_fee sweepBound (length l)) (pl blank l) (pl blank m).
Proof. intros l m [v a b H]. apply turn_priced,H. Qed.
