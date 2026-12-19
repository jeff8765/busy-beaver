(** A list of lengths specifies a partition of a program into groups.
    The empty final suffix check makes the partition cover the whole
    program.  A single application of omega suffices per group. *)
From UBudget Require Export Group.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque f evalR fin_fgh Nat.iter omega Nat.pow.

Lemma execute_cut n ps c d : executes ps c d ->
 exists b, executes (firstn n ps) c b /\ executes (skipn n ps) b d.
Proof.
 revert ps c d. induction n as [|n IH].
 - intros ps c d A. exists c. split;[constructor|assumption].
 - intros ps c d A. destruct A as [c|a ps c b d Q E].
   + exists c;split;constructor.
   + destruct (IH _ _ _ E) as (m & X & Y).
     exists m. split;[eapply ex_cons;[exact Q|exact X]|exact Y].
Qed.

Fixpoint partition_ok ns ps :=
 match ns with
 | []=>match ps with []=>true | _=>false end
 | n::ns=>group_ok (firstn n ps) && partition_ok ns (skipn n ps)
 end.
Lemma partition_budget ns ps c d x :
 partition_ok ns ps=true -> paid x c -> executes ps c d ->
 paid (Nat.iter (length ns) omega x) d.
Proof.
 revert ps c x. induction ns as [|n ns IH];intros ps c x U H E.
 - destruct ps;[|discriminate]. inversion E;subst. exact H.
 - cbn [partition_ok] in U. rewrite andb_true_iff in U.
   destruct U as [A B]. destruct (execute_cut n _ _ _ E) as (m & Y & Z).
   cbn [length]. rewrite itr.
   exact (IH _ m _ B (group_pay _ _ _ _ A H Y) Z).
Qed.

Definition one_ok a := fits_plan both a.
Definition route_ok ps := smallN (length ps) && forallb one_ok ps.
Lemma solo_budget a c d x :
 one_ok a=true -> paid x c -> applied a c d -> paid (omega x) d.
Proof.
 intros A H D. apply (group_pay [a] c d x);[|assumption|econstructor;[exact D|constructor]].
 unfold group_ok,one_ok in *. cbn [works]. rewrite A.
 reflexivity.
Qed.
Lemma list_budget ps c d x :
 forallb one_ok ps=true -> paid x c -> executes ps c d ->
 paid (Nat.iter (length ps) omega x) d.
Proof.
 intros V H E. revert x V H. induction E as [c|a ps c b d A E IH];intros x V H.
 - exact H.
 - cbn [forallb] in V. rewrite andb_true_iff in V. destruct V as [P Q].
   cbn [length]. rewrite itr. exact (IH _ Q (solo_budget _ _ _ _ P H A)).
Qed.

Lemma copies_budget ps q c d x :
 forallb one_ok ps=true -> paid x c -> times (executes ps) q c d ->
 paid (Nat.iter (q*length ps) omega x) d.
Proof.
 intros V H E. revert x H. induction E as [c|q c b d A E IH];intros x H.
 - exact H.
 - rewrite Nat.mul_succ_l,Nat.iter_add.
   exact (IH _ (list_budget _ _ _ _ V H A)).
Qed.
Print Assumptions partition_budget.
Print Assumptions copies_budget.
