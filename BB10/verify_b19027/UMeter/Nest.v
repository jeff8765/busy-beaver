From UMeter Require Export Slim.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Local Notation "c ==! d" := (way 0 c d) (at level 40).
Local Notation "c ==[ k ]! d" := (way k c d) (at level 40).
Lemma compact_turn_Xs : forall l k, pl l (xr k)<>blank ->
    compact_turns 0 (pl l (xr (k+1) ++ Y)) (pl (pl l (xr k)) (Y++X)).
Proof.
  intros l k Z. rewrite rep_plus,<-app_assoc,pl_cat. apply compact_turn_XY,Z.
Qed.
Lemma compact_turn_SX : forall l k, pl l (xr k)<>blank ->
    compact_turns 0 (pl l (xr (S k) ++ Y)) (pl (pl l (xr k)) (Y++X)).
Proof. intros l k. rewrite <-Nat.add_1_r. apply compact_turn_Xs. Qed.
Lemma compact_slide_XY : forall l n, l<>blank -> Nat.even n=true ->
    pl (pl l (X++Y)) (xr n) {{F}}> blank ==!
    pl (pl l Y) (xr (n+2)) {{F}}> blank.
Proof.
  intros l n Z H.
  eapply prepend; [apply compact_bounce|].
  eapply prepend; [apply compact_back_Xs|].
  eapply prepend; [apply compact_turn_XY,Z|].
  eapply prepend; [apply compact_go_Xs,H|].
  eapply prepend; [apply compact_goes_J|].
  rewrite pl_cat,pl_one_X,pl_last_X. replace (n+2) with (S (S n)) by lia.
  constructor.
Qed.
Lemma compact_slide_Xs : forall l k n, l<>blank -> Nat.even n=true ->
    pl (pl l (xr k ++ Y)) (xr n) {{F}}> blank ==!
    pl (pl l Y) (xr (2*k+n)) {{F}}> blank.
Proof.
  intros l k. induction k as [|k I]; intros n Z H.
  - constructor.
  - rewrite rep_last,<-app_assoc,pl_cat.
    eapply prepend; [apply compact_slide_XY; [apply compact_marked_cat,Z|exact H]|].
    rewrite <- (pl_cat (xr k) Y). replace (2*S k+n) with (2*k+(n+2)) by lia.
    apply I;[exact Z|]. rewrite Nat.add_comm. exact H.
Qed.

Lemma compact_expand_one : forall credit l m h a,
    Nat.odd h=true -> good 2 a -> compact_turns credit l m ->
    DD l h false [a] ==[credit]! TT m h 0 [a] (2*a+4).
Proof.
  intros credit l m h a H K T.
  eapply append_free; [apply compact_odd_last; [exact H|exact K|exact T]|].
  eapply prepend; [apply compact_odd_empty; [apply odd_of_even,K|apply compact_turn_Xs,compact_marked_x,odd_minus,H]|].
  replace (a-1+1) with a by (destruct K;lia).
  rewrite !pl_cat,pl_one_X.
  rewrite <- (pl_cat (xr (S a)) Y).
  unfold TT. cbn [pairsBody].
  replace (2*a+4) with (2*S a+2) by lia.
  rewrite (pl_cat (xr h)),(pl_cat Y), (pl_cat Y).
  apply compact_slide_Xs; [apply compact_marked_cat,compact_marked_x,odd_minus,H|reflexivity].
Qed.

Theorem compact_expand_positive : forall j credit l m h v, Nat.odd h=true ->
    valid v -> length v=j+1 -> compact_turns credit l m ->
    DD l h false v ==[credit]! TT m h j v (pairEnd j v).
Proof.
  induction j as [|j I]; intros credit l m h v H V L T.
  - destruct v as [|a [|b t]]; try (cbn [length] in L;lia).
    apply compact_expand_one; [exact H|apply V|exact T].
  - destruct v as [|a [|b t]]; try (cbn [length] in L;lia).
    destruct V as [A Ht]. inversion Ht as [|x w G U]; subst.
    pose proof (good_weaken 2 4 b ltac:(lia) G) as K.
    eapply append_free.
    + apply compact_odd_interior; [exact H|exact A| |exact T].
      split; [exact (good_forall 2 4 _ ltac:(lia) Ht)|discriminate].
    + eapply prepend.
      * eapply (compact_odd_interior 0 _ _ _ true b t).
        -- apply odd_of_even,A.
        -- exact K.
        -- split; [exact (good_forall 2 4 _ ltac:(lia) U)|intros _; reflexivity].
        -- apply compact_turn_Xs,compact_marked_x,odd_minus,H.
      * cbn [incV negb].
        replace (a-1+1) with a by (destruct A;lia).
        rewrite !pl_cat,pl_one_X,<- (pl_cat (xr (S a)) Y).
        eapply prepend.
        -- apply I; [apply odd_of_even,K|apply valid_pad,U| |apply compact_turn_SX,compact_marked_x;destruct A;lia].
           rewrite length_app. cbn [length] in L |- *. lia.
        -- assert (P0 : pairEnd j (t++[4])=12).
           { destruct j; [|reflexivity]. destruct t; [reflexivity|cbn [length] in L;lia]. }
           rewrite P0. unfold TT. rewrite pairs_pad.
           cbn [pairsBody pairEnd hd tl]. rewrite !pl_cat,pl_one_X.
           replace (S (b-1)) with b by (destruct K;lia). constructor.
Qed.
