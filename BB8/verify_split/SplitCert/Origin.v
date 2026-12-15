(** Initialization of the budget at the common entry. *)
From SplitCert Require Export Surge.
Set Default Goal Selector "!".
Open Scope nat_scope.
Definition initialH : history := fun i x => i=0 /\ x=commonA.
Lemma initial_upper : commonA<=top 4 100 /\ below (top 4 100) commonV.
Proof.
 assert (D:big 4 100<=top 4 100).
 { change (big 4 100<=top 4 (S 99)). rewrite top_s.
   apply big_inc;[lia|lia|]. pose proof (top_lb 4 99 ltac:(lia));lia. }
 destruct common_upper as [A V]. split;[lia|exact (below_cut _ _ _ D V)].
Qed.
Lemma initial_budget : budget initialH 4 100 0.
Proof.
 constructor; [lia|lia| | | |].
 - intros i x j y [-> _] [-> _] T;lia.
 - intros i x [-> _];lia.
 - intros i x [_ ->]. apply initial_upper.
 - intros. lia.
Qed.
Lemma big3_2 : margin (100+2)<=big 3 2.
Proof.
 rewrite big2 by lia. change (margin (100+2)<=big (S 1) 6-2).
 rewrite bigS by lia.
 change (margin (100+2)<=big 1 (big 1 (big 1 6))-2-2).
 pose proof (big_grows 1 ltac:(lia) 6 ltac:(lia)).
 pose proof (big_grows 1 ltac:(lia) (big 1 6) ltac:(lia)).
 pose proof (big_grows 1 ltac:(lia) (big 1 (big 1 6)) ltac:(lia)).
 pose proof depth_bounds. unfold margin. lia.
Qed.
Lemma prep_ok : fat (tl thirdV++[4;4]) 2 /\ valid (tl thirdV++[4;4]).
Proof.
 assert (L:length thirdV=3) by (unfold thirdV;rewrite f_length;reflexivity).
 assert (V:valid thirdV).
 { unfold thirdV,originalV. apply f_valid,f_valid,f_valid,evalR_valid;[|apply good12].
   split;[split;[reflexivity|lia]|]. repeat (constructor;[apply good4|]);constructor. }
 destruct thirdV as [|a [|b [|c w]]]; cbn [length] in L;try lia.
 destruct V as [_ R]. inversion R as [|? ? Hb R1];subst.
 inversion R1 as [|? ? Hc R2];subst. destruct w;[|cbn [length] in L;lia].
 cbn [tl app]. split.
 - split;[cbn;lia|]. split;[apply Nat.le_trans with 4;[lia|exact (proj2 Hb)]|].
   constructor;[exact (proj2 Hc)|constructor;[lia|constructor;[lia|constructor]]].
 - split;[apply (good_weaken 2 4);[lia|assumption]|].
   constructor;[assumption|constructor;[apply good4|constructor;[apply good4|constructor]]].
Qed.
Lemma initial_frame : frame initialH 4 100 0 3 commonV.
Proof.
 destruct prep_ok as [F V].
 constructor.
 - apply initial_budget.
 - apply front_from_fat with (big 3 2).
   + apply fat_pair;[lia|apply big_tail;lia|lia|exact F].
   + unfold commonV. rewrite f_length;lia.
   + apply big3_2.
 - apply initial_upper.
 - apply f_valid,f_valid;exact V.
Qed.
