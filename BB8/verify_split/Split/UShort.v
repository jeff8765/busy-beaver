(** Strengthen the word-checking lemmas. Every actual Turn in the
    checked route uses at most sweepBound compressed operations. *)
From Split Require Export GPlan GCounter.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Inductive short_turn : bits -> bits -> Prop :=
 | quick : forall v src dst, sweep src = Some dst ->
    short_turn (render v src) (render v dst).
Lemma short_ok : forall a b, short_turn a b -> Turn a b.
Proof. intros a b H. destruct H. apply sweep_ok;assumption. Qed.

Inductive short_step : op -> bits -> bits -> Prop :=
 | sh_ev : forall x l m, short_turn l (m++rep X x) -> short_step (ov x) l m
 | sh_pos : forall x l m, short_turn l (m++rep X x) -> short_step (op1 x) l m
 | sh_zero : forall l m, short_turn l m -> short_step oz l (m++Y)
 | sh_fold : forall l, short_step ow l (l++W).

Inductive short_run : list op -> bits -> bits -> Prop :=
 | sq_nil : forall l, short_run [] l l
 | sq_cons : forall i p a b c, short_step i a b -> short_run p b c -> short_run (i::p) a c.

Lemma short_op : forall i w t, apply_op i w=Some t ->
    forall v, short_step i (render v w) (render v t).
Proof.
  intros [n|n| |] w t H v; cbn [apply_op] in H.
  - destruct (sweep w) as [m|] eqn:E; [|discriminate].
    apply popX_ok in H. subst m. pose proof (quick v _ _ E) as J.
    rewrite w_render_more in J. constructor. exact J.
  - destruct (sweep w) as [m|] eqn:E; [|discriminate].
    apply popX_ok in H. subst m. pose proof (quick v _ _ E) as J.
    rewrite w_render_more in J. constructor. exact J.
  - destruct (sweep w) as [m|] eqn:E; [|discriminate].
    injection H as <-. rewrite w_render_cat. exact (sh_zero _ _ (quick v _ _ E)).
  - injection H as <-. rewrite w_render_cat. exact (sh_fold (render v w)).
Qed.
Theorem short_walk : forall ops w t, walkOps ops w=Some t ->
    forall ns, short_run ops (view w ns) (view t ns).
Proof.
  induction ops as [|i ops I]; intros w t H ns.
  - injection H as <-. constructor.
  - cbn [walkOps] in H. destruct (apply_op i w) as [m|] eqn:E; [|discriminate].
    eapply sq_cons; [apply short_op,E|apply I,H].
Qed.
Theorem short_once : forall w ops g w' a b,
  check_word w ops None g w'=true ->
  aligned g a b -> safe a -> safe b ->
  short_run ops (view w a) (view w' b).
Proof.
  intros w ops g w' a b H J A B. unfold check_word in H.
  destruct (walkOps ops w) as [t|] eqn:U; [|discriminate].
  rewrite <- (linkWord_ok _ _ _ _ _ H J A B). apply short_walk,U.
Qed.

Lemma short_reps : forall w ops ds,
    (forall a b, aligned (map shift ds) a b -> safe a -> safe b ->
                  short_run ops (view w a) (view w b)) ->
    forall q a b, adjusted q ds a b -> safe a -> safe b ->
    times (short_run ops) q (view w a) (view w b).
Proof.
  intros w ops ds H q. induction q as [|q I]; intros a b J A B.
  - rewrite (adjusted_zero _ _ _ J). constructor.
  - destruct (adjusted_split _ _ _ _ J A B) as [c [U [V C]]].
    eapply ti_cons; [exact (H _ _ U A C)|exact (I _ _ V C B)].
Qed.
Theorem short_many : forall w ops ds g w' q a b c,
  check_word w ops (Some ds) g w'=true ->
  adjusted q ds a b -> aligned g b c -> safe a -> safe b -> safe c ->
  times (short_run ops) q (view w a) (view w' c).
Proof.
  intros w ops ds g w' q a b c H J K A B C. unfold check_word in H.
  destruct (walkOps ops w) as [t|] eqn:U; [|discriminate].
  apply andb_true_iff in H as [L R].
  rewrite <- (linkWord_ok _ _ _ _ _ R K B C).
  apply (short_reps _ _ ds); [|exact J|exact A|exact B].
  intros x y I X Y. rewrite <- (linkWord_ok _ _ _ _ _ L I X Y).
  apply short_walk,U.
Qed.

Lemma short_strip : forall i l r, short_step i l r -> strip_step i l r.
Proof. intros i l r S. destruct S;constructor;apply short_ok;assumption. Qed.

Lemma short_plays : forall p l r, short_run p l r -> plays p l r.
Proof.
  intros p l r T. induction T.
  - constructor.
  - eapply pl_cons;[apply short_strip;eassumption|assumption].
Qed.

Inductive journey : nat -> bits -> regs -> bits -> regs -> Prop :=
| jou_start : forall l a, journey 0 l a l a
| jou_move : forall i n l u w a b c, short_step i l u -> pulse_step i a b ->
     journey n u b w c -> journey (S n) l a w c.

Lemma join_trip : forall i j l a u b w c,
   journey i l a u b -> journey j u b w c -> journey (i+j) l a w c.
Proof.
  intros i j l a u b w c T. induction T;intros U;[exact U|].
  cbn [Nat.add]. eapply jou_move; eauto.
Qed.
Lemma one_trip : forall p l r u s, short_run p l u -> follows p r s ->
    journey (length p) l r u s.
Proof.
  intros p l r u s P. revert r s.
  induction P;intros r s J;inversion J;subst.
  - constructor.
  - cbn [length]. eapply jou_move; eauto.
Qed.
Lemma many_trips : forall q p l r u s, times (short_run p) q l u ->
   times (follows p) q r s -> journey (q * length p) l r u s.
Proof.
  intros q p l r u s P. revert r s.
  induction P;intros r s J;inversion J;subst.
  - constructor.
  - cbn [Nat.mul]. eapply join_trip;[eapply one_trip;eassumption|eauto].
Qed.
