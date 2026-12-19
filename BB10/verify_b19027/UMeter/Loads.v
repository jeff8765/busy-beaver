(** The marker sizes passed to a turn are bounded throughout one
    repeated body. Retained variables never exceed the corresponding
    source exponents. Rebased terms are handled by the same rule. *)
From UMeter Require Export Sweep.
From UBudget Require Export Path.
From Coq Require Import List.
Import ListNotations.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque per action_fee evalR f fin_fgh Nat.iter.
Lemma read_bound s a : light s a ->
 within s (fun i=>Z.to_nat (nth i a 0%Z)).
Proof.
 intro H. unfold within. induction H as [|x a T A0 IH];intros [|i];cbn [nth];try lia.
 exact (IH i).
Qed.
Lemma small_plans s g a b : aligned g a b -> safe a -> safe b -> light s a ->
 exists rho, within s (valuation rho) /\
   planMatches (oldPlan g) a rho /\ planMatches (newPlan g) b rho.
Proof.
 intro H. induction H as [|n g a b J I|n g a b J I|d g a b x J I];intros A B T.
 - exists ([]:list nat). split;[intros [];unfold valuation;cbn [nth];lia|].
   split;intros [];reflexivity.
 - destruct (I (proj2 (safe_uncons _ _ A)) B (Forall_inv_tail T)) as (rho & D & L & R).
   exists rho. split;[assumption|]. split; [|exact R]. intros [|i].
   + cbn [nth evalPlan oldPlan]. apply Nat2Z.id.
   + exact (L i).
 - destruct (I A (proj2 (safe_uncons _ _ B)) T) as (rho & D & L & R).
   exists rho. split;[assumption|]. split; [exact L|]. intros [|i].
   + cbn [nth evalPlan newPlan]. apply Nat2Z.id.
   + exact (R i).
 - destruct (safe_uncons _ _ A) as [X A'],(safe_uncons _ _ B) as [Y B'].
   destruct (I A' B' (Forall_inv_tail T)) as (rho & D & L & R).
   exists (Z.to_nat (Z.min x (x+d))::rho). split.
   { intros [|i];[pose proof (Forall_inv T);unfold valuation;cbn [nth];lia|exact (D i)]. }
   split; intros [|i].
   + cbn [oldPlan evalPlan nth]. lia.
   + cbn [oldPlan nth]. rewrite eval_bump. exact (L i).
   + cbn [newPlan evalPlan nth]. lia.
   + cbn [newPlan nth]. rewrite eval_bump. exact (R i).
Qed.

Lemma once_bill M k w os g t a b c d :
 check_word_route mode140 k w os None g t=true ->
 aligned g a b -> safe a -> safe b -> light M a ->
 follows os c d -> valid (vec c) ->
 valid (vec d) /\ way (length os*action_fee M) (dd (view w a) c) (dd (view t b) d).
Proof.
 intros H J A0 B0 V F K. unfold check_word_route in H.
 destruct (walk_count mode140 os w) as [[i p]|] eqn:U;[|discriminate].
 apply andb_true_iff in H as [L R0].
 rewrite <- (linkWord_ok _ _ _ _ _ R0 J A0 B0).
 exact (walk_bill M _ _ _ _ _ _ _ (read_bound _ _ V) U F K).
Qed.
Lemma shifts_ok ds : forallb smallZ ds=true -> forallb small_glue (map shift ds)=true.
Proof. induction ds as [|z ds H];[trivial|]. cbn [forallb map small_glue]. rewrite !andb_true_iff. intuition. Qed.
Lemma many_bill M s k w os ds g t q a b u c d :
 check_word_route mode140 k w os (Some ds) g t=true ->
 adjusted q ds a b -> aligned g b u -> safe a -> safe b -> safe u ->
 forallb smallZ ds=true -> light s a -> s+q*batchBound<=M ->
 times (follows os) q c d -> valid (vec c) ->
 valid (vec d) /\ way (q*(length os*action_fee M)) (dd (view w a) c) (dd (view t u) d).
Proof.
 intros H J K A0 B0 C0 S0' V P E Y. unfold check_word_route in H.
 destruct (walk_count mode140 os (rebase (oldPlan (map shift ds)) w))
    as [[i z]|] eqn:U; [|discriminate].
 repeat rewrite andb_true_iff in H. destruct H as [[[L O] N] R0].
 rewrite <- (linkWord_ok _ _ _ _ _ R0 K B0 C0).
 clear K C0 u L O. revert a s J A0 V P.
 induction E as [c|q c j d F E IH];intros a s J A0 V P.
 - rewrite (adjusted_zero _ _ _ J). split;[exact Y|constructor].
 - destruct (adjusted_split _ _ _ _ J A0 B0) as (h & D0 & D1 & D2).
   assert (Z0:light M a) by (eapply light_up;[|exact V];lia).
   destruct (small_plans M _ _ _ D0 A0 D2 Z0) as (rho & V0 & L0 & R1).
   assert (K:valid (vec j) /\ way (length os*action_fee M) (dd (view w a) c) (dd (view w h) j)).
   { apply sameWord_ok in N. rewrite (rebase_ok _ _ _ L0),(rebase_ok _ _ _ R1).
     rewrite <- (packWord_ok (valuation rho) (rebase (newPlan (map shift ds)) w)),
             <-N,packWord_ok.
     exact (walk_bill _ _ _ _ _ _ _ _ V0 U F Y). }
   destruct K as [J0 W0].
   pose proof (aligned_light _ _ _ _ D0 (shifts_ok _ S0') V) as L.
   destruct (IH J0 h (s+batchBound) D1 D2 L ltac:(rewrite Nat.mul_succ_l in P;lia)) as [G W1].
   split;[exact G|]. rewrite Nat.mul_succ_l,Nat.add_comm. eapply join;eassumption.
Qed.

Definition plan_fee M := M*(M*action_fee M).
Definition ticket M p a b := forall i w t,
 check_plan mode140 i w p t=true -> register_ok a ->
 register_ok b /\ way (plan_fee M) (instantiate w a) (instantiate t b).
Lemma plan_ticket M p s x f0 c d :
 batchBound<=s -> fin_fgh 2 s<=M -> fits_plan p f0=true ->
 limited p s x c -> applied f0 c d -> ticket M f0 c d.
Proof.
 intros B J F L D i w t H V.
 unfold fits_plan in F. rewrite !andb_true_iff in F.
 destruct F as [[[C A] U] R]. apply smallN_ok in C.
 pose proof batchMin as BM. pose proof (grow_f 2 s ltac:(lia)).
 destruct L as (T & _ & W).
 destruct D as [c d a b G K N X Y|r q c d a b u G K N O X Y Z0];
    unfold check_plan in H;rewrite G in H,R; cbn [counters amounts] in T,W.
 - destruct (once_bill M _ _ _ _ _ _ _ _ _ H N X Y (light_up s M a ltac:(lia) W) K V) as [L Q].
   split;[exact L|]. eapply way_more;[exact Q|].
   unfold plan_fee. eapply Nat.le_trans with (1*(M*action_fee M)).
   + rewrite Nat.mul_1_l. apply Nat.mul_le_mono_r;lia.
   + apply Nat.mul_le_mono_r;lia.
 - rewrite andb_true_iff in R. destruct R as [F R].
   pose proof (count_ok p s r _ _ _ _ _ _ R T W Y K N) as Q.
   destruct (room_many _ _ _ B C Q) as [_ [_ P]].
   destruct (many_bill M s _ _ _ _ _ _ _ _ _ _ _ _ H N O X Y Z0 F W ltac:(lia) K V) as [L J0].
   split;[exact L|]. eapply way_more;[exact J0|].
   unfold plan_fee. apply Nat.mul_le_mono;[lia|apply Nat.mul_le_mono_r;lia].
Qed.
Print Assumptions plan_ticket.
