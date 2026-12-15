(** Check the small constants in the actual plans. The largest
    source for a repetition is either a word marker or the height. *)
From G12 Require Export UFunctions.
From Split Require Export UFlags.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Local Opaque f Nat.iter fin_fgh.

Definition fit_glue g :=
  match g with
  | GWordAPI.shift d => (d<=?500)%Z
  | GWordAPI.make a | GWordAPI.kill a => a<=?500
  end.
Definition fit_delta d := (d<=?200)%Z.
Definition fit_recur (o:option recurrence) :=
  match o with
  | Some d => (0<=?stop d)%Z && forallb fit_delta (shifts d)
  | None => true
  end.
Definition fit_plan p :=
   forallb fit_op (script p) && (length (script p)<=?1200) &&
   (forallb fit_glue (joins p) && fit_recur (recur p)).

Definition marks m := Forall (fun i:Z => (i<=Z.of_nat m)%Z).

Lemma mark_nth : forall m v k, marks m v -> (nth k v 0%Z<=Z.of_nat m)%Z.
Proof.
  intros m v k M. revert k. induction M;intros [|k];cbn [nth];try lia. apply IHM.
Qed.
Lemma mark_up : forall m n v, m<=n -> marks m v -> marks n v.
Proof. unfold marks. intros m n v L H. induction H;constructor;[lia|assumption]. Qed.
Lemma mark_join : forall g v w, aligned g v w -> forall m,
    marks m v -> forallb fit_glue g=true -> marks (m+500) w.
Proof.
  intros g v w H. induction H;intros m M L;[constructor| | |];
    cbn [forallb fit_glue] in L;apply andb_true_iff in L as [L R].
  - inversion M;subst. apply IHaligned;assumption.
  - apply Nat.leb_le in L. constructor;[lia|apply IHaligned;assumption].
  - apply Z.leb_le in L. inversion M;subst. constructor;[lia|apply IHaligned;assumption].
Qed.
Lemma mark_change : forall q ds v w, adjusted q ds v w -> forall m,
    marks m v -> forallb fit_delta ds=true -> marks (m+200*q) w.
Proof.
  intros q ds v w H. induction H;intros m M L;[constructor|].
  cbn [forallb fit_delta] in L. apply andb_true_iff in L as [L R].
  apply Z.leb_le in L. inversion M;subst. constructor;[nia|apply IHadjusted;assumption].
Qed.
Lemma pow_square : forall x, 4<=x -> x*x<=2^x.
Proof.
  intros x H. induction H;[change (16<=16);lia|].
  rewrite Nat.pow_succ_r by lia. nia.
Qed.
Lemma square_budget : forall m, 100<=m -> 4801*m<=fin_fgh 2 m.
Proof.
  intros m M. rewrite f2_pow,Nat.mul_comm.
  apply Nat.mul_le_mono_l. pose proof (pow_square m ltac:(lia)). nia.
Qed.

Definition active_flags b p := if inc_rank b p then tight else b.

Lemma adequate : forall d p b, recur p=Some d -> which d=0 ->
    lh (active_flags b p)=true.
Proof.
  intros d p b E K. unfold active_flags,inc_rank. rewrite E,K.
  destruct b as [[] []];reflexivity.
Qed.

Lemma source_ok : forall d p b r v m, recur p=Some d ->
    small (active_flags b p) m r -> marks m v -> (source d r v<=Z.of_nat m)%Z.
Proof.
  intros d p b r v m E [_ [K _]] M. unfold source.
  destruct (which d) as [|k] eqn:J;cbn [nth].
  - specialize (K (adequate d p b E J));lia.
  - apply mark_nth;exact M.
Qed.

Lemma job_bound : forall p r v s w i, job p r v s w i ->
  forall b m, fit_plan p=true -> 100<=m -> small (active_flags b p) m r -> marks m v ->
    m+4*i<=fin_fgh 2 m /\ small (after b p) (fin_fgh 2 m) s /\ marks (fin_fgh 2 m) w.
Proof.
  intros p r v s w i J b m F M A V.
  pose proof (square_budget m M) as U.
  unfold fit_plan in F. repeat rewrite andb_true_iff in F.
  destruct F as [[O L] [G R]]. apply Nat.leb_le in L.
  destruct J as [E T K|d q u E H S T D K].
  - split;[lia|]. split.
    + unfold after. rewrite E. unfold active_flags,inc_rank in A. rewrite E in A.
      eapply weaken_small;[|exact (small_run _ _ _ T b _ O A)]. lia.
    + eapply mark_up;[|exact (mark_join _ _ _ K _ V G)]. lia.
  - rewrite E in R. cbn [fit_recur] in R. apply andb_true_iff in R as [R W].
    apply Z.leb_le in R. pose proof (source_ok _ _ _ _ _ _ E A V) as X.
    assert (Q:q<=m) by nia.
    assert (B:m+4*(q*length (script p))<=fin_fgh 2 m) by nia.
    split;[exact B|]. split.
    + unfold after. rewrite E.
      exact (weaken_small _ _ _ _ B (small_reps _ _ _ _ T _ _ O A)).
    + pose proof (mark_change _ _ _ _ D _ V W) as Y.
      eapply mark_up;[|exact (mark_join _ _ _ K _ Y G)]. lia.
Qed.
