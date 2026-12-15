(** Apply the two budgets to the actual list of plans. The first plan
    has 50 elementary passes. Its four nontrivial calls all occur while
    the vector length is at most twelve. *)
From Split Require Export UBudget GRouteData.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Local Opaque commonA commonV Nat.iter omega fin_fgh.

Definition later := tl plans.
Definition initial := State commonA false commonV.
Definition ceiling172 := Nat.iter 172 omega (fin_fgh 20 100).

Theorem route_cost :
   length later=3172 /\ forallb fit_plan later=true /\ rises tight later=171.
Proof. vm_compute. split;[reflexivity|]. split;reflexivity. Qed.

Lemma seed_room : 4000<=fin_fgh 18 100 /\
   Nat.iter 3172 (fin_fgh 2) (fin_fgh 18 100)+6<=fin_fgh 20 100.
Proof.
  assert (N:4000<=fin_fgh 18 100).
  { pose proof (square_budget 100 ltac:(lia)).
    pose proof (f_index 2 18 100 ltac:(lia) ltac:(lia)). lia. }
  split;[exact N|].
  pose proof (several 2 3172 (fin_fgh 18 100) ltac:(lia) ltac:(lia)) as K.
  pose proof (f_index 3 18 (fin_fgh 18 100) ltac:(lia) ltac:(lia)).
  pose proof (two_iterations 18 100 ltac:(lia)).
  pose proof (many_times 19 (fin_fgh 19 100) ltac:(lia) ltac:(pose proof (steep_f 19 100 ltac:(lia));lia)).
  pose proof (two_iterations 19 100 ltac:(lia)). pose proof (steep_f 19 100 ltac:(lia)). lia.
Qed.

Lemma first_estimate : forall p r v i, job p initial [] r v i ->
    recur p=None -> length (script p)=50 -> forallb fit_op (script p)=true ->
    fits 4 16 (script p)=true -> forallb fit_glue (joins p)=true ->
    budget (fin_fgh 20 100) 3172 tight r v i.
Proof.
  intros p r v i J E L O F G.
  destruct J as [N T A|d q u N];[|rewrite E in N;discriminate].
  destruct boot_bound as [AH [AV AL]].
  assert (B:full (fin_fgh 5 100) initial) by (split;assumption).
  assert (K:length (vec initial)=4) by exact AL.
  assert (V:small (Flags false false) 4 initial).
  { unfold small. rewrite K. split;[lia|]. split;discriminate. }
  pose proof (small_run _ _ _ T _ _ O V) as W.
  unfold small in W. rewrite L in W. destruct W as [W _].
  pose proof (steep_f 5 100 ltac:(lia)) as Z.
  pose proof (high_run _ _ _ T (fin_fgh 5 100) 4 16 ltac:(exact (Nat.lt_le_incl _ _ Z))
               ltac:(lia) O ltac:(lia) F B) as R.
  rewrite L in R. rewrite L.
  destruct seed_room as [S H].
  assert (Y:full (fin_fgh 18 100) r).
  { eapply full_raise;[|exact R].
    eapply Nat.le_trans;[apply several;lia|].
    eapply Nat.le_trans;[|apply two_iterations;lia].
    apply f_mono;[lia|apply f_index;lia]. }
  refine (fresh_budget _ _ _ _ _ _ _ _ H).
  split;[lia|]. split;[lia|]. split;[apply full_small;[lia|lia|exact Y]|].
  split.
  - eapply mark_up;[|exact (mark_join _ _ _ A 0 (Forall_nil _) G)]. lia.
  - eapply full_raise;[|exact Y]. apply f_index;lia.
Qed.

Lemma uncons_log : forall p ps r v s w k, journal (p::ps) r v s w k ->
   exists u y i j, k=i+j /\ job p r v u y i /\ journal ps u y s w j.
Proof. intros p ps r v s w k T. inversion T;subst. do 4 eexists. eauto. Qed.
Theorem envelope : forall r v k,
   journal plans initial [] r v k -> limited ceiling172 r v k.
Proof.
  intros r v k C.
  change (journal (pass0000::later) initial [] r v k) in C.
  destruct (uncons_log _ _ _ _ _ _ _ C) as [u [y [i [j [-> [A B]]]]]].
  pose proof (first_estimate _ _ _ _ A eq_refl eq_refl eq_refl eq_refl eq_refl) as H.
  destruct route_cost as [L [F N]].
  rewrite <-L in H. pose proof (total_budget _ _ _ _ _ _ B _ _ _ F H) as V.
  rewrite N in V. exact V.
Qed.
Print Assumptions envelope.
