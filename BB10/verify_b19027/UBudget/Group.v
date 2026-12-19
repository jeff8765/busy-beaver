(** One application of omega pays for an entire group of plans.
    Inside a group the power of level two only sees lengths, small
    counters and the word. The other bound covers every vector entry. *)
From UBudget Require Export Plan.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque f evalR fin_fgh Nat.iter omega Nat.pow.

Fixpoint works p ps :=
 match ps with
 | [] => true
 | a::t => fits_plan p a && works (mark_plan p a) t
 end.
Definition final_marks p ps := fold_left mark_plan ps p.
Definition group_ok ps := smallN (length ps) && works both ps.

Definition paid x c :=
 exists b, batchBound<=b /\ fin_fgh 4 b<=x /\ limited both b b c.
Lemma paid_up x y c : x<=y -> paid x c -> paid y c.
Proof. intros L (b & B & H & K). exists b. split;[exact B|]. split;[lia|exact K]. Qed.
Lemma paid_whole x c : paid x c -> batchBound<=x /\ limited both x x c.
Proof.
 intros (b & B & H & T & W & L).
 pose proof batchMin. pose proof (grow_f 4 b ltac:(lia)).
 split;[lia|]. split;[eapply track_up;[|exact T];lia|].
 split;[eapply whole_up;[|exact W];lia|eapply light_up;[|exact L];lia].
Qed.

Lemma group_run ps c d p s J x :
 batchBound<=s -> Nat.iter (length ps) (fin_fgh 2) s<=J -> J<=x ->
 works p ps=true -> limited p s x c -> executes ps c d ->
 limited (final_marks p ps) (Nat.iter (length ps) (fin_fgh 2) s)
    (Nat.iter (length ps) (fin_fgh (planF J)) x) d.
Proof.
 intros B H L V W E. revert p s x B H L V W.
 induction E as [c|a ps c b d A E IH];intros p s x B H L V W.
 - exact W.
 - cbn [length] in H |- *. rewrite (itr (fin_fgh 2)) in H |- *. rewrite (itr (fin_fgh (planF J))).
   cbn [works] in V. rewrite andb_true_iff in V. destruct V as [F G].
   pose proof batchMin as BM. pose proof (grow_f 2 s ltac:(lia)) as U.
   pose proof (up_f 2 (length ps) (fin_fgh 2 s) ltac:(lia)) as Y.
   pose proof (grow_f (planF J) x ltac:(lia)) as Z.
   pose proof (plan_budget p s J x a c b B ltac:(lia) L F W A) as C.
   exact (IH (mark_plan p a) (fin_fgh 2 s) (fin_fgh (planF J) x)
            ltac:(lia) H ltac:(lia) G C).
Qed.

Lemma group_pay ps c d x :
 group_ok ps=true -> paid x c -> executes ps c d -> paid (omega x) d.
Proof.
 unfold group_ok. rewrite andb_true_iff. intros [S0 V] (b & B & H & T & W & G) E.
 apply smallN_ok in S0. pose proof batchMin as BM.
 pose proof (fit_ceiling b x ltac:(lia) H) as R.
 assert (J:ceiling b<x) by (unfold groupF,planF,stepF in R;lia).
 assert (U:Nat.iter (length ps) (fin_fgh 2) b<=ceiling b).
 { exact (pay_all 2 (length ps) b ltac:(lia) ltac:(lia)). }
 pose proof (up_f 2 (length ps) b ltac:(lia)) as F.
 assert (C:limited both b x c).
 { split;[exact T|]. split;[eapply whole_up;[|exact W];lia|exact G]. }
 destruct (group_run ps c d both b (ceiling b) x B U ltac:(lia) V C E)
   as [A [D M]].
 pose proof (grow_f (groupF (ceiling b)) x ltac:(lia)) as Q.
 pose proof (pay_all (planF (ceiling b)) (length ps) x ltac:(lia) ltac:(lia)) as P.
 change (Nat.iter (length ps) (fin_fgh (planF (ceiling b))) x<=
        fin_fgh (groupF (ceiling b)) x) in P.
 pose proof (whole_up _ _ _ P D) as Y.
 exists (fin_fgh (groupF (ceiling b)) x). split;[lia|].
 split;[apply reserve_four;lia|]. split.
 - eapply track_recover;[| |exact A|exact Y];lia.
 - split;[exact Y|]. eapply light_up;[|exact M];lia.
Qed.
Print Assumptions group_pay.
