(** Glue the symbolic word certificate and the scalar calculation together.
    Both interpreters read the same list of plans.  Only the scalar one
    supplies the number of iterations of a repeated body. *)
From PairReturn Require Export Word.
Set Default Goal Selector "!".
Open Scope nat_scope.

Record registers := Reg { counters : regs; amounts : list Z }.
Inductive applied (p:plan) : registers -> registers -> Prop :=
| applied_once : forall c d a b,
    recur p = None -> follows (script p) c d ->
    aligned (joins p) a b -> safe a -> safe b ->
    applied p (Reg c a) (Reg d b)
| applied_many : forall r q c d a b u,
    recur p = Some r -> times (follows (script p)) q c d ->
    adjusted q (shifts r) a b -> aligned (joins p) b u ->
    safe a -> safe b -> safe u ->
    applied p (Reg c a) (Reg d u).
Inductive executes : list plan -> registers -> registers -> Prop :=
| ex_nil : forall a, executes [] a a
| ex_cons : forall p ps a b c, applied p a b -> executes ps b c -> executes (p::ps) a c.

Lemma executes_cat : forall ps qs a b c, executes ps a b -> executes qs b c ->
   executes (ps++qs) a c.
Proof.
  intros ps qs a b c H. induction H; intro J.
  - exact J.
  - eapply ex_cons; [eassumption|auto].
Qed.

Definition instantiate w r := dd (view w (amounts r)) (counters r).
Definition register_ok r := valid (vec (counters r)).

Lemma applied_run : forall m i w p t a b,
    check_plan m i w p t=true -> applied p a b -> register_ok a ->
    register_ok b /\ route m i (instantiate w a) (instantiate t b).
Proof.
  intros m i w p t a b H A.
  destruct A as [c d a b R S L X Y|r q c d a b u R S J L X Y T];
    unfold check_plan in H; rewrite R in H.
  - eapply route_run; [exact (once_route _ _ _ _ _ _ _ _ H L X Y)|].
    eapply ti_cons; [exact S|constructor].
  - eapply route_run; [exact (many_route _ _ _ _ _ _ _ _ _ _ _ H J L X Y T)|exact S].
Qed.

Theorem checked_run : forall m k w ps t a b, checked m k w ps t ->
    executes ps a b -> register_ok a ->
    register_ok b /\ route m k (instantiate w a) (instantiate t b).
Proof.
  intros m k w ps t a b H. revert a b.
  induction H as [w|i j w p t ps u C H IH]; intros a b E V; inversion E; subst.
  - split; [assumption|constructor].
  - match goal with
    | P0:applied _ _ _, E0:executes _ _ _ |- _ =>
      destruct (applied_run _ _ _ _ _ _ _ C P0 V) as [X L];
      destruct (IH _ _ E0 X) as [Y R];
      split; [exact Y|exact (rt_cat _ _ _ _ _ _ L R)]
    end.
Qed.

Theorem checked_many : forall m k w ps n a b, checked m k w ps w ->
    times (executes ps) n a b -> register_ok a ->
    register_ok b /\ route m (n*k) (instantiate w a) (instantiate w b).
Proof.
  intros m k w ps n a b H E. induction E as [a|n a b c A E IH]; intro V.
  - split; [assumption|constructor].
  - destruct (checked_run _ _ _ _ _ _ _ H A V) as [X L].
    destruct (IH X) as [Y R]. split; [exact Y|exact (rt_cat _ _ _ _ _ _ L R)].
Qed.
