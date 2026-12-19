From PairRepair Require Import OneMarker.
From PairRound Require Export Staged.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque Nat.iter f big pulse Nat.pow evalR Z.pow Q0 factorM.
Definition after_marker k n u b ps :=
 let j:=k+n+1 in
 match Cancellation.restore_at one_marker k n u b (firstn j ps) with
 | Some a=>replay dormant u a (skipn j ps)
 | None=>None end.
Lemma after_marker_ok k n u b ps t :
 after_marker k n u b ps=Some t -> passage dormant u b ps t.
Proof.
 unfold after_marker. cbn zeta.
 destruct (Cancellation.restore_at one_marker _ _ _ _ _) as [a|] eqn:H;[|discriminate].
 intros D. rewrite <- (firstn_skipn (k+n+1) ps).
 eapply passage_join;[apply (Cancellation.restore_at_ok one_marker _ _ _ _ _ _ H)|exact (replay_ok _ _ _ _ _ D)].
Qed.

Definition check_fifth m ps q d r g l h k n :=
 contains prim (outgoing m) &&
 let ts:=skipn l ps in
 match revisit m no_request q d r g (firstn l ps) (firstn h ts) with
 | Some b=>good_exit (after_marker k n no_request b (skipn h ts))
 | None=>false end.
Theorem fifth_sound m ps q d r g l h k n :
 check_fifth m ps q d r g l h k n=true -> exit_contract m ps.
Proof.
 unfold check_fifth. cbn zeta. rewrite andb_true_iff.
 destruct (revisit _ _ _ _ _ _ _ _) as [b|] eqn:D;[|intros [_ A];discriminate].
 destruct (after_marker _ _ _ _ _) as [t|] eqn:J;[|intros [_ A];discriminate].
 intros [C V] w v c H M.
 destruct (revisit_ok _ _ _ _ _ _ _ _ _ C D w v c H M) as (E & e & P & X & R).
 destruct (after_marker_ok _ _ _ _ _ _ J _ _ certified_class R)
   as (F & y & Y & U & G).
 exists y. split.
 - rewrite <- (firstn_skipn l ps).
   rewrite <- (firstn_skipn h (skipn l ps)),app_assoc.
   eapply executes_cat;eauto.
 - eapply exit_large; [exact (join_history _ _ _ _ P (progress_history _ _ _ _ Y))
                     |reflexivity|exact (proj2 (bd_bound _ _ _ _ H))|exact G|exact V].
Qed.
Print Assumptions fifth_sound.
