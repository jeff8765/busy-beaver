(** Convert the sequence of concrete counter boundaries into the
    growth and execution hypotheses of the four- and five-round bounds. *)
From PairRepair Require Export Rise.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque Nat.iter f big pulse Nat.pow evalR factorM Q0 raw.

Lemma times_chain ps n (a:nat->registers) :
  (forall i, i<n -> executes ps (a i) (a (S i))) ->
  times (executes ps) n (a 0) (a n).
Proof.
  revert a. induction n as [|n IH]; intros a H.
  - constructor.
  - eapply ti_cons;[apply (H 0);lia|].
    apply (IH (fun i=>a (S i))). intros i L. apply H. lia.
Qed.

Theorem growth_chain ps n (a:nat->(registers*values)%type) :
  (forall i, i<n ->
      executes ps (fst (a i)) (fst (a (S i))) /\
      grows_once (size (snd (a i))) (size (snd (a (S i))))) ->
  times (executes ps) n (fst (a 0)) (fst (a n)) /\
  grows_by_returns n (fun i=>size (snd (a i))).
Proof.
  intros H. split.
  - exact (times_chain ps n (fun i=>fst (a i)) (fun i L=>proj1 (H i L))).
  - intros i L. exact (proj2 (H i L)).
Qed.

Theorem growth_first x j v n (a:nat->nat) :
  source x j v -> first_j j -> K j v=44*n+106 -> raw j v<a 0 ->
  grows_by_returns n a -> witness 537 44 106 n a.
Proof.
  intros H (r & L & T) D B G.
  exists j,0,r,v. split; [pose proof (src_level H);lia|].
  split; [exact (src_input H)|]. split; [exact (src_head H)|].
  split; [exact L|]. split; [exact T|]. split; [exact D|].
  split;assumption.
Qed.

Theorem growth_next x j v low loss off n (a:nat->nat) :
  source x j v -> low+2<=j -> K j v=loss*n+off -> raw j v<a 0 ->
  grows_by_returns n a -> restart loss off low n a.
Proof.
  intros H L D B G. exists j,0,v. split;[exact L|].
  split;[exact (src_input H)|]. split;[exact (src_head H)|].
  split;[exact D|]. split;assumption.
Qed.
Print Assumptions growth_chain.
Print Assumptions growth_first.
Print Assumptions growth_next.
