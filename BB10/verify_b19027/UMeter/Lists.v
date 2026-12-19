(** A sequence of plans with one uniform width allowance per
    plan. The symbolic tape and the arithmetic transcript are
    joined only after the individual allowances are established. *)
From UMeter Require Export Loads.
From UReturn Require Import Growth.
From Coq Require Import List.
Import ListNotations.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque action_fee plan_fee Nat.iter omega f evalR fin_fgh Nat.pow.

Inductive billed (M:nat) : list plan -> registers -> registers -> Prop :=
| no_plans : forall c, billed M [] c c
| one_more : forall a ps c b d, ticket M a c b -> billed M ps b d ->
   billed M (a::ps) c d.
Lemma stack M ps qs c b d :
 billed M ps c b -> billed M qs b d -> billed M (ps++qs) c d.
Proof.
 intro T. induction T;intro U; [exact U|]. eapply one_more;[eassumption|auto].
Qed.
Theorem use_bill M k w ps t c d :
 checked mode140 k w ps t -> billed M ps c d -> register_ok c ->
 register_ok d /\ way (length ps*plan_fee M) (instantiate w c) (instantiate t d).
Proof.
 intro H. revert c d.
 remember mode140 as md in H. induction H as [w|i j w p t ps u C H IH];intros c d E V;inversion E;subst.
 - split; [assumption|constructor].
 - match goal with
   | P0:ticket _ _ _ _, E0:billed _ _ _ _ |- _ =>
     destruct (P0 _ _ _ C V) as [X L];
     destruct (IH _ _ E0 X) as [Y R];
     split; [exact Y|cbn [length];rewrite Nat.mul_succ_l,Nat.add_comm;eapply join;eassumption]
   end.
Qed.
Theorem use_many M k w ps q a b :
 checked mode140 k w ps w -> times (billed M ps) q a b -> register_ok a ->
 register_ok b /\ way (q*length ps*plan_fee M) (instantiate w a) (instantiate w b).
Proof.
 intros H E. induction E as [a|n a b c A E IH]; intro V.
 - split; [assumption|constructor].
 - destruct (use_bill _ _ _ _ _ _ _ H A V) as [X L].
   destruct (IH X) as [Y R]. split; [exact Y|].
   rewrite Nat.mul_succ_l,Nat.mul_add_distr_r,Nat.add_comm. eapply join;eassumption.
Qed.
Lemma small_group M ps c d p s J x :
 batchBound<=s -> Nat.iter (length ps) (fin_fgh 2) s<=J -> J<=x -> J<=M ->
 works p ps=true -> limited p s x c -> executes ps c d ->
 billed M ps c d.
Proof.
 intros B H L D V W E. revert p s x B H L V W.
 induction E as [c|a ps c b d A E IH];intros p s x B H L V W.
 - constructor.
 - cbn [length] in H. rewrite (itr (fin_fgh 2)) in H.
   cbn [works] in V. rewrite andb_true_iff in V. destruct V as [F G].
   pose proof batchMin as BM. pose proof (grow_f 2 s ltac:(lia)) as U.
   pose proof (up_f 2 (length ps) (fin_fgh 2 s) ltac:(lia)) as Y.
   pose proof (grow_f (planF J) x ltac:(lia)) as Z.
   pose proof (plan_budget p s J x a c b B ltac:(lia) L F W A) as C.
   eapply one_more.
   + exact (plan_ticket M p s x a c b B ltac:(lia) F W A).
   + exact (IH (mark_plan p a) (fin_fgh 2 s) (fin_fgh (planF J) x)
            ltac:(lia) H ltac:(lia) G C).
Qed.
Lemma full_group M ps c d x :
 group_ok ps=true -> paid x c -> executes ps c d -> x<=M -> billed M ps c d.
Proof.
 unfold group_ok. rewrite andb_true_iff. intros [S0 V] (b & B & H & T & W & G) E D.
 apply smallN_ok in S0. pose proof batchMin as BM.
 pose proof (fit_ceiling b x ltac:(lia) H) as R.
 assert (J:Funds.ceiling b<x) by (unfold groupF,planF,stepF in R;lia).
 assert (U:Nat.iter (length ps) (fin_fgh 2) b<=Funds.ceiling b).
 { exact (pay_all 2 (length ps) b ltac:(lia) ltac:(lia)). }
 pose proof (up_f 2 (length ps) b ltac:(lia)) as F.
 assert (C:limited both b x c).
 { split;[exact T|]. split;[eapply whole_up;[|exact W];lia|exact G]. }
 exact (small_group M ps c d both b (Funds.ceiling b) x B U ltac:(lia) ltac:(lia) V C E).
Qed.
Lemma before_omega n c x : paid x c -> x<=Nat.iter n omega x.
Proof.
 intro H. pose proof (proj1 (paid_whole _ _ H)).
 pose proof batchMin. pose proof (it_up _ omega_steep n x ltac:(lia)). lia.
Qed.
Lemma split_groups M ns ps c d x :
 partition_ok ns ps=true -> paid x c -> executes ps c d ->
 Nat.iter (length ns) omega x<=M ->
 billed M ps c d /\ length ps<=length ns*batchBound.
Proof.
 revert ps c x. induction ns as [|n ns IH];intros ps c x U H E L.
 - destruct ps;[|discriminate]. inversion E;subst. split;[constructor|cbn [length];lia].
 - cbn [partition_ok] in U. rewrite andb_true_iff in U.
   destruct U as [A B]. destruct (execute_cut n _ _ _ E) as (m & Y & Z).
   pose proof (before_omega (length (n::ns)) _ _ H) as C.
   pose proof (full_group M _ _ _ _ A H Y ltac:(lia)) as F.
   cbn [length] in L. rewrite itr in L.
   destruct (IH _ m _ B (group_pay _ _ _ _ A H Y) Z L) as [R T].
   split.
   + rewrite <-(firstn_skipn n ps). eapply stack;eassumption.
   + unfold group_ok in A. rewrite andb_true_iff in A.
     pose proof (smallN_ok _ (proj1 A)).
     rewrite <-(firstn_skipn n ps) at 1. rewrite length_app.
     cbn [length]. rewrite Nat.mul_succ_l. lia.
Qed.
Lemma tooled M ps c d x :
 forallb one_ok ps=true -> paid x c -> executes ps c d ->
 Nat.iter (length ps) omega x<=M -> billed M ps c d.
Proof.
 intros V H E. revert x V H. induction E as [c|a ps c b d A E IH];intros x V H L.
 - constructor.
 - cbn [forallb] in V. rewrite andb_true_iff in V. destruct V as [P Q].
   pose proof (before_omega (length (a::ps)) _ _ H).
   assert (G:group_ok [a]=true).
   { unfold group_ok,one_ok in *. cbn [works]. rewrite P. reflexivity. }
   pose proof (full_group M _ _ _ _ G H (ex_cons _ _ _ _ _ A (ex_nil b)) ltac:(lia)) as S.
   inversion S;subst. match goal with Y:billed _ [] _ _ |- _ => inversion Y;subst end.
   eapply one_more;[eassumption|].
     cbn [length] in L. rewrite itr in L.
     exact (IH _ Q (solo_budget _ _ _ _ P H A) L).
Qed.
Lemma repeated M ps q c d x :
 forallb one_ok ps=true -> paid x c -> times (executes ps) q c d ->
 Nat.iter (q*length ps) omega x<=M -> times (billed M ps) q c d.
Proof.
 intros V H E. revert x H. induction E as [c|q c b d A E IH];intros x H L.
 - constructor.
 - rewrite Nat.mul_succ_l,itplus in L.
   pose proof (list_budget _ _ _ _ V H A) as K.
   pose proof (before_omega (q*length ps) _ _ K).
   eapply ti_cons;[eapply tooled;eassumption || lia|exact (IH _ K L)].
Qed.
Print Assumptions split_groups.
Print Assumptions repeated.
