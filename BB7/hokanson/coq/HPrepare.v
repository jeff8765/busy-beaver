(** Preparing a carry for arbitrary dimension. *)
From H7 Require Export HLevel.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition startsX (t:side) := exists r:side, t = X r.
Definition reachable k :=
  forall v t, prep k v -> startsX t \/ 4<=pen v ->
      phase k v t -->* ready k (lev k v) t.

Lemma lo_run : forall k, reachable k -> forall q p v t, prep k v -> 3<=p ->
  phase k v (xs p (S0 >> xs q (S0 >> t))) -->*
  ready k (Nat.iter (S q) (lev k) v) (xs p (S0 >> S0 >> t)).
Proof.
  intros k IH q. induction q; intros p v t V P.
  - apply IH;[exact V|]. left. destruct p;[lia|]. unfold startsX. eexists. reflexivity.
  - pose proof (all_valid _ _ V) as J.
    eapply evstep_trans.
    + apply IH;[exact V|]. left. destruct p;[lia|]. unfold startsX. eexists. reflexivity.
    + eapply evstep_trans;[apply (carry_dec k _ p (xs q (S0 >> t)));try apply (pv k _ J);assumption|].
      rewrite (iter_r _ (lev k) (S q)). apply IHq;assumption.
Qed.

Lemma natural_preparation : forall k, reachable k.
Proof.
  induction k as [|k IH].
  - intros [|q [|p w]] t [L P] T;try discriminate.
    rewrite lev_0. exact (carry_one q t).
  - intros [|q [|p w]] t V T;try (destruct V as [L N];discriminate).
    destruct (pstep _ _ _ _ V) as [Qp [Pp A]].
    rewrite phase_split,lev_s.
    eapply evstep_trans;[apply (lo_run k IH q p _ t A Pp)|].
    change (ready k (lower (lev k) q w) (xs p (S0 >> S0 >> t)) -->*
            ready (S k) (result (lev k) p (lower (lev k) q w)) t).
    pose proof (all_lower k q w Qp A) as Ku. cbv zeta in Ku.
    set (u:=lower (lev k) q w) in *.
    destruct Ku as [U [Hu [_ [W _]]]].
    destruct (pv k _ U) as [Ne [_ L]].
    unfold result. destruct (p=?3) eqn:Ep.
    + apply Nat.eqb_eq in Ep. subst p.
      destruct T as [[r ->]|Dp];[|change (4<=3) in Dp;lia].
      eapply evstep_trans;[apply carry_three;assumption|].
      pose proof (pdrop k _ U) as B.
      pose proof (prom _ _ _ U Hu) as J.
      pose proof (gain_grows (S k) ltac:(lia) q Qp).
      destruct u as [|a b];[contradiction|].
      change (S (gain (S k) q)<=a) in J.
      rewrite phase_split.
      eapply evstep_trans;[apply (lo_run k IH 1 a _ (X r) B ltac:(lia))|].
      apply (carry_up k _ a (X r)); [apply (pv k _ W)|apply (pv k _ W)|lia].
    + apply Nat.eqb_neq in Ep. apply carry_up;auto;lia.
Qed.

Lemma prep_X : forall k v t, prep k v -> startsX t ->
   phase k v t -->* ready k (lev k v) t.
Proof. intros. apply natural_preparation;auto. Qed.
Lemma prep_d : forall k v d, prep k v -> 1<=d ->
   phase k v (t3 d) -->* ready k (lev k v) (t3 d).
Proof. intros. apply prep_X;[assumption|destruct d;[lia|eexists;reflexivity]]. Qed.
