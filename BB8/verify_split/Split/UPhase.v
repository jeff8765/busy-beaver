(** Two budgets per plan. One iteration of F2 pays for all small
    entries and the number of passes. One iteration of F_(D-1) pays
    for all the other entries while the level stays less than D-5. *)
From Split Require Export UJobs UHigh.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Local Opaque f fin_fgh Nat.iter.

Lemma flat_run : forall p q r s, times (follows p) q r s -> forallb fit_op p=true ->
    exists a, length a=q*length p /\ forallb fit_op a=true /\ follows a r s.
Proof.
  intros p q r s J F. induction J as [r|q r u s P J I].
  - exists []. split;[reflexivity|]. split;[reflexivity|constructor].
  - destruct I as [a [L [M K]]]. exists (p++a).
    rewrite length_app,L,forallb_app,F,M. split;[reflexivity|]. split;[reflexivity|].
    eapply follows_cat;eassumption.
Qed.
Lemma job_high : forall p r v s w i, job p r v s w i -> fit_plan p=true ->
   forall d t, length (vec r)+i+4<=d -> i<=t -> 100<=t -> full t r ->
    full (fin_fgh (S d) t) s.
Proof.
  intros p r v s w i J F d t D B N K.
  unfold fit_plan in F. repeat rewrite andb_true_iff in F.
  destruct F as [[O _] _].
  assert (E:exists a, length a=i /\ forallb fit_op a=true /\ follows a r s).
  { destruct J.
    - exists (script p). auto.
    - exact (flat_run _ _ _ _ H2 O). }
  destruct E as [a [L [M A]]]. subst i.
  eapply full_raise;[|exact (high_run _ _ _ A t (length (vec r)) d N ltac:(lia) M
       ltac:(lia) (all_fit _ _ _ D) K)].
  apply several;lia.
Qed.

Definition account (b:flags) (m t:nat) (r:regs) (v:list Z) (k:nat) :=
  100<=m /\ k<=m /\ small b m r /\ marks m v /\ full t r.

Lemma restart : forall b m t r v k, account b m t r v k -> m<=t ->
   account tight t t r v k.
Proof.
  intros b m t r v k [M [K [A [V T]]]] L.
  split;[lia|]. split;[lia|]. split.
  - apply full_small;[unfold small in A;lia|lia|exact T].
  - split;[eapply mark_up;eassumption|exact T].
Qed.

Lemma one_job : forall p r v s w i, job p r v s w i ->
   forall b m t k d, fit_plan p=true -> fin_fgh 2 m+6<=d -> d<=t ->
   account (active_flags b p) m t r v k ->
   account (after b p) (fin_fgh 2 m) (fin_fgh (d-1) t) s w (k+i).
Proof.
  intros p r v s w i J b m t k d F D H [M [K [A [V T]]]].
  destruct (job_bound _ _ _ _ _ _ J b m F M A V) as [I [B W]].
  split;[lia|]. split;[lia|]. split;[exact B|]. split;[exact W|].
  replace (d-1) with (S (d-2)) by lia.
  apply (job_high _ _ _ _ _ _ J F);[unfold small in A;lia|lia|lia|exact T].
Qed.
