(** The seven-state core delegates one instruction, A0, to a local
    procedure. The procedure may require a specific tape pattern.
    Count only its successful invocations, never internal visits to A0.

    Adapted from the G12 transfers in Seven, originally for turns
    consisting entirely of ordinary steps. See CREDITS.md. *)
From G12 Require Export GCounter.
From USeven Require Export GEntry.
Set Default Goal Selector "!".
Open Scope nat_scope.

Inductive mode := mode211 | mode140.
Inductive procedure : mode -> config -> config -> Prop :=
| gate211 : forall l r, procedure mode211
    (A,(S0 >> l,S0,r))
    (l <{{E}} (S1 >> S0 >> r))
| one140 : forall l r, procedure mode140
    (A,(S1 >> l,S0,r)) (G,(S1 >> l,S0,r))
| zero140 : forall l r, procedure mode140
    (A,(S0 >> S0 >> l,S0,r)) (F,(S0 >> l,S0,S0 >> r)).

Inductive route (m:mode) : nat -> config -> config -> Prop :=
| rt_nil : forall c, route m 0 c c
| rt_step : forall c d e k, c -[gm]-> d -> route m k d e -> route m k c e
| rt_gate : forall c d e k, procedure m c d -> route m k d e -> route m (S k) c e.

Lemma rt_core : forall m c d, c ==> d -> route m 0 c d.
Proof.
  intros m c d H. induction H; [constructor|eapply rt_step;eassumption].
Qed.
Lemma rt_cat : forall m i j c d e, route m i c d -> route m j d e ->
    route m (i+j) c e.
Proof.
  intros m i j c d e H J. induction H.
  - exact J.
  - eapply rt_step; [eassumption|auto].
  - eapply rt_gate; [eassumption|auto].
Qed.
Lemma rt_pre : forall m i c d e, c ==> d -> route m i d e -> route m i c e.
Proof.
  intros m i c d e H J. exact (rt_cat m 0 i _ _ _ (rt_core m _ _ H) J).
Qed.
Lemma rt_post : forall m i c d e, route m i c d -> d ==> e -> route m i c e.
Proof.
  intros m i c d e H J. rewrite <- (Nat.add_0_r i).
  exact (rt_cat m i 0 _ _ _ H (rt_core m _ _ J)).
Qed.

Definition dd (x:bits) (c:regs) := DD (pl blank x) (remH c) (flag c) (vec c).
Definition corner m k x y := forall r,
  route m k (pl blank x <{{B}} r) (pl blank y {{F}}> r).
Inductive crosses (m:mode) : nat -> op -> bits -> bits -> Prop :=
| cr_ov : forall k x y b, corner m k x (y++xr b) -> crosses m k (ov b) x y
| cr_op : forall k x y b, corner m k x (y++xr b) -> crosses m k (op1 b) x y
| cr_oz : forall k x y, corner m k x y -> crosses m k oz x (y++Y)
| cr_ow : forall x, crosses m 0 ow x (x++W).

Inductive block_run (m:mode) : nat -> list op -> bits -> bits -> Prop :=
| br_nil : forall x, block_run m 0 [] x x
| br_cons : forall i j x y z a s,
    crosses m i a x y -> block_run m j s y z -> block_run m (i+j) (a::s) x z.

Inductive word_run (m:mode) : nat -> nat -> list op -> bits -> bits -> Prop :=
| wr_nil : forall x s, word_run m 0 0 s x x
| wr_cons : forall i j n x y z s,
    block_run m i s x y -> word_run m j n s y z -> word_run m (i+j) (S n) s x z.

(** Factor the outer turn out of each counter rule. An arbitrary number
    of ordinary steps may occur on each side of the turn. *)
Lemma around : forall m k x y h z v, 0<h -> Forall (good 2) v ->
    corner m k x y ->
    route m k (DD (pl blank x) h z v) (prepared (pl blank y) h z v).
Proof.
  intros m k x y h z v H V T. unfold DD,dword,prepared.
  rewrite app_assoc,pl_cat.
  eapply rt_pre; [apply bounce|].
  eapply rt_pre; [apply back_body,V|].
  eapply rt_pre; [apply back_block,H|]. apply T.
Qed.

Lemma after_odd : forall l h z a t, Nat.odd h=true -> good 2 a -> readyV z t ->
    prepared l h z (a::t) ==>
    DD (pl l (xr (h+1) ++ Y)) (a-1) (negb z) (incV z t).
Proof.
  intros l h z a t H K V. unfold prepared. rewrite swept_cons by apply V.
  eapply evstep_trans; [apply go_odd_block,H|].
  rewrite (app_assoc (xr (a-1))),pr_cat.
  eapply evstep_trans; [apply (even_prepared _ a z t K V)|].
  rewrite (app_assoc (xr (h+1))),pl_cat.
  change (pl (pl l (xr (h+1) ++ Y)) X) with
    (pl (pl l (xr (h+1) ++ Y)) (xr 1)).
  rewrite DD_shift. replace (a-2+1) with (a-1) by (destruct K;lia). constructor.
Qed.
Lemma after_one : forall l h a, Nat.odd h=true -> good 2 a ->
    prepared l h false [a] ==> TT l h 0 [a] (2*a+4).
Proof.
  intros l h a H K.
  assert (J : prepared l h false [a] ==> DD (pl l (xr (h+1) ++ Y)) (a-1) true []).
  { unfold prepared. eapply evstep_trans; [apply go_odd_block,H|].
    eapply evstep_trans; [apply (go_tail a _ K)|].
    unfold DD,dword. cbn [body]. rewrite app_nil_r.
    rewrite (app_assoc (xr (h+1))),!pl_cat.
    change (pl (pl (pl (pl l (xr (h+1))) Y) X) (xr (a-2))) with
      (pl (pl (pl (pl l (xr (h+1))) Y) (xr 1)) (xr (a-2))).
    rewrite pl_xr. replace (1+(a-2)) with (a-1) by (destruct K;lia). constructor. }
  eapply evstep_trans; [exact J|].
  eapply evstep_trans; [apply odd_empty; [apply odd_of_even,K|apply turn_Xs]|].
  replace (a-1+1) with a by (destruct K;lia).
  rewrite !pl_cat,pl_one_X.
  rewrite <- (pl_cat (xr (S a)) Y).
  unfold TT. cbn [pairsBody].
  replace (2*a+4) with (2*S a+2) by lia.
  rewrite (pl_cat (xr h)),(pl_cat Y), (pl_cat Y).
  apply slide_Xs. reflexivity.
Qed.
Lemma after_expand : forall j l h v, Nat.odd h=true -> valid v ->
    length v=j+1 -> prepared l h false v ==> TT l h j v (pairEnd j v).
Proof.
  intros [|j] l h v H V L.
  - destruct v as [|a [|b t]]; try (cbn [length] in L;lia).
    apply after_one; [exact H|apply V].
  - destruct v as [|a [|b t]]; try (cbn [length] in L;lia).
    destruct V as [A0 Ht]. inversion Ht as [|x w G0 U]; subst.
    pose proof (good_weaken 2 4 b ltac:(lia) G0) as K.
    eapply evstep_trans.
    + apply after_odd; [exact H|exact A0|].
      split; [exact (good_forall 2 4 _ ltac:(lia) Ht)|discriminate].
    + eapply evstep_trans.
      * eapply (odd_interior _ _ _ true b t).
        -- apply odd_of_even,A0.
        -- exact K.
        -- split; [exact (good_forall 2 4 _ ltac:(lia) U)|intros _; reflexivity].
        -- apply turn_Xs.
      * cbn [incV negb].
        replace (a-1+1) with a by (destruct A0;lia).
        rewrite !pl_cat,pl_one_X,<- (pl_cat (xr (S a)) Y).
        eapply evstep_trans.
        -- apply (expand_positive j); [apply odd_of_even,K|apply valid_pad,U| |apply turn_SX].
           rewrite length_app. cbn [length] in L |- *. lia.
        -- assert (P0 : pairEnd j (t++[4])=12).
           { destruct j; [|reflexivity]. destruct t; [reflexivity|cbn [length] in L;lia]. }
           rewrite P0. unfold TT. rewrite pairs_pad.
           cbn [pairsBody pairEnd hd tl]. rewrite !pl_cat,pl_one_X.
           replace (S (b-1)) with b by (destruct K;lia). constructor.
Qed.

Lemma after_positive : forall j l h v, Nat.odd h=true -> valid v ->
    length v=j+1 -> prepared l h false v ==> DD l (h-1) false (f j v).
Proof.
  intros j l h v H V L.
  eapply evstep_trans; [exact (after_expand j l h v H V L)|].
  destruct (odd_minus _ H) as [D0 _].
  destruct j as [|j].
  - unfold f,emptyF,pairEnd.
    replace (2*hd 0 v+6) with (2*hd 0 v+4+2) by lia.
    apply eval_empty; [exact D0|apply Nat.even_spec; exists (hd 0 v+2);lia].
  - apply eval_all; [exact D0|apply valid_input,V|exact good12].
Qed.
Lemma after_zero : forall l h a v, Nat.odd h=true -> valid (a::v) ->
    prepared l h true (a::v) ==>
    DD (pl l Y) (a-1) false (Nat.iter (h+1) (f (length v)) (v++[4])).
Proof.
  intros l h a v H [A0 V].
  eapply evstep_trans.
  - apply after_odd; [exact H|exact A0|].
    split; [exact (good_forall 2 4 _ ltac:(lia) V)|intros _; reflexivity].
  - cbn [incV negb]. apply consume_XY.
    + apply positive_pass.
    + apply odd_of_even,A0.
    + apply valid_pad,V.
    + rewrite length_app. reflexivity.
Qed.

Theorem route_action : forall m k a x y c d,
    crosses m k a x y -> pulse_step a c d -> valid (vec c) ->
    valid (vec d) /\ route m k (dd x c) (dd y d).
Proof.
  intros m k a x y c d J U V. destruct U as
    [z a v H | b h z v H E0 | b h v H | h a v H];
    inversion J; subst; unfold dd; cbn [remH vec flag] in *.
  - destruct V as [K V]. split.
    + destruct v as [|u t]; [contradiction|].
      inversion V as [|u' t' L M]; subst.
      split; [exact (good_weaken 2 4 _ ltac:(lia) L)|exact M].
    + rewrite DD_cons by (intros T;contradiction). rewrite !pl_cat. constructor.
  - split.
    + destruct z; [apply valid_pad_any,V|exact V].
    + assert (K : good 2 h).
      { split; [exact E0|]. apply Nat.even_spec in E0. destruct E0 as [t J0]. lia. }
      eapply rt_post.
      * eapply around; [exact H|apply (valid_ready z _ V)|eassumption].
      * rewrite pl_cat,<- DD_shift. apply even_prepared; [exact K|apply valid_ready,V].
  - split; [apply f_valid,V|].
    eapply rt_post.
    + eapply around; [apply odd_minus,H|apply (valid_ready false _ V)|eassumption].
    + rewrite pl_cat,<- DD_shift. apply after_positive; [exact H|exact V|].
      unfold vlevel. destruct v; [contradiction|cbn [length];lia].
  - split.
    + apply (iter_invariant valid); [apply f_valid|apply valid_pad,V].
    + eapply rt_post.
      * eapply around; [apply odd_minus,H|apply (valid_ready true _ V)|eassumption].
      * rewrite pl_cat. apply after_zero; assumption.
Qed.

Lemma route_block : forall m k s x y c d,
    block_run m k s x y -> follows s c d -> valid (vec c) ->
    valid (vec d) /\ route m k (dd x c) (dd y d).
Proof.
  intros m k s x y c d H. revert c d.
  induction H as [x|i j x y z a s A0 J IH]; intros c d U V; inversion U; subst.
  - split; [exact V|constructor].
  - match goal with
    | P0:pulse_step _ _ _, F0:follows _ _ _ |- _ =>
      destruct (route_action _ _ _ _ _ _ _ A0 P0 V) as [W0 R0];
      destruct (IH _ _ F0 W0) as [W1 R1];
      split; [exact W1|exact (rt_cat _ _ _ _ _ _ R0 R1)]
    end.
Qed.
Theorem route_run : forall m k n s x y c d,
    word_run m k n s x y -> times (follows s) n c d -> valid (vec c) ->
    valid (vec d) /\ route m k (dd x c) (dd y d).
Proof.
  intros m k n s x y c d H. revert c d.
  induction H as [x s|i j n x y z s A0 J IH]; intros c d U V; inversion U; subst.
  - split; [exact V|constructor].
  - match goal with
    | P0:follows _ _ _, F0:times _ _ _ _ |- _ =>
      destruct (route_block _ _ _ _ _ _ _ A0 P0 V) as [W0 R0];
      destruct (IH _ _ F0 W0) as [W1 R1];
      split; [exact W1|exact (rt_cat _ _ _ _ _ _ R0 R1)]
    end.
Qed.
