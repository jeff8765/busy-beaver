(** The lengths in a checkpoint list are relative to the preceding
    checkpoint. The checker tests every requested precision against
    the actual rows of the transported matrix. *)
From PairCross Require Export Many.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque Nat.iter f big pulse Nat.pow evalR Z.pow Q0 factorM.
Definition stops := list (nat*prec*prec).
Fixpoint checkpoints m u b ps (qs:stops) :=
 match qs with
 | []=>Some (b,ps)
 | (l,p,d)::xs=>
    match replay moving u b (firstn l ps) with
    | None=>None
    | Some a=>match refresh true (outgoing m) p d a with
              | None=>None
              | Some t=>checkpoints m u t (skipn l ps) xs
              end
    end
 end.
Lemma checkpoints_ok m u w v qs :
 healthy (boundary_env w v (state1 m)) -> matches (outgoing m) v (state1 m) ->
 contains prim (outgoing m)=true ->
 forall n E b c ps z ts,
 length qs<n<=8 ->
 prepared u w v (state1 m) n E -> realizes E b c ->
 checkpoints m u b ps qs=Some (z,ts) ->
 exists F e done, history u (boundary_env w v (state1 m)) F /\
        ps=done++ts /\ executes done c e /\ realizes F z e.
Proof.
 intros A B C. induction qs as [|[[l p] d] xs IH];
   intros n E b c ps z ts L P R H.
 - cbn [checkpoints] in H. inversion H;subst z ts.
   exists E,c,(@nil plan). split;[exact (proj1 P)|].
   split;[reflexivity|]. split;[apply ex_nil|exact R].
 - cbn [length] in L. destruct n as [|n];[lia|].
   cbn [checkpoints] in H.
   destruct (replay _ _ _ _) as [a|] eqn:D;[|discriminate].
   destruct (refresh _ _ _ _ _) as [t|] eqn:J;[|discriminate].
   destruct (replay_ok _ _ _ _ _ D _ _ certified_class R)
     as (G & g & T & X & V).
   pose proof (prepare_forward _ _ _ _ _ _ _ (proj2 L) P T) as K.
   pose proof (prepare_ready _ _ _ _ (S n) _ _ A B C ltac:(lia) K) as W.
   assert (Y:realizes (raised G) t g) by exact (refresh_ok true _ _ _ _ _ _ _ W V J).
   destruct (IH n (raised G) t g (skipn l ps) z ts ltac:(lia)
                (prepare_again _ _ _ _ _ _ K) Y H)
     as (F & e & ds & U & S0 & Z0 & Q).
   exists F,e,(firstn l ps++ds). split;[exact U|]. split.
   + rewrite <-app_assoc,<-S0,firstn_skipn. reflexivity.
   + split;[eapply executes_cat;eauto|exact Q].
Qed.
Lemma run_stops m u qs ps z ts :
 (length qs<?8)=true -> contains prim (outgoing m)=true ->
 checkpoints m u (output_bank m) ps qs=Some (z,ts) ->
 forall w v c,boundary (layout m) w v c -> matches (outgoing m) v (state1 m) ->
 exists F e done, history u (boundary_env w v (state1 m)) F /\
        ps=done++ts /\ executes done c e /\ realizes F z e.
Proof.
 intros L C H w v c A B. apply Nat.ltb_lt in L.
 pose proof (entry_ok _ _ _ _ _ _ A B) as R.
 eapply (checkpoints_ok m u w v qs (proj1 R) B C 8 (boundary_env w v (state1 m)) (output_bank m) c ps z ts);
   [lia|apply prepare_start;exact (proj1 R)|exact R|exact H].
Qed.

Definition many_bridge m m' k ps qs cut :=
 (length qs<?8) && contains prim (outgoing m) && (1<?k)%N &&
 match checkpoints m (jump_route k) (output_bank m) ps qs with
 | Some (b,ts)=>good_arrival m' k (follow_focus (jump_route k) b ts cut k)
 | None=>false end.
Theorem many_bridge_ok m m' k ps qs cut :
 many_bridge m m' k ps qs cut=true -> bridge_contract m m' k ps.
Proof.
 unfold many_bridge. rewrite !andb_true_iff,N.ltb_lt.
 destruct (checkpoints _ _ _ _ _) as [[b ts]|] eqn:P;[|intros [_ A];discriminate].
 destruct (follow_focus _ _ _ _ _) as [a|] eqn:D;[|intros [_ A];discriminate].
 intros [[[N0 C] L] B] w v c H M.
 destruct (run_stops _ _ _ _ _ _ N0 C P w v c H M) as (E & e & ds & T & J & U & I0).
 destruct (follow_focus_ok _ _ _ _ _ _ _ _ certified_class I0 D)
  as (F & z & Y & X & R & V).
 destruct (arrival_read _ _ _ _ _ R B) as [W G].
 exists F,z. split;[exact (join_history _ _ _ _ T Y)|]. split.
 - rewrite J. eapply executes_cat;eauto.
 - split;[exact V|]. split;[split;assumption|exact G].
Qed.
Definition many_exit m ps qs :=
 (length qs<?8) && contains prim (outgoing m) &&
 match checkpoints m no_request (output_bank m) ps qs with
 | Some (b,ts)=>good_exit (replay dormant no_request b ts)
 | None=>false end.
Theorem many_exit_ok m ps qs :
 many_exit m ps qs=true -> exit_contract m ps.
Proof.
 unfold many_exit. rewrite !andb_true_iff.
 destruct (checkpoints _ _ _ _ _) as [[b ts]|] eqn:D;[|intros [_ A];discriminate].
 destruct (replay _ _ _ _) as [t|] eqn:J;[|intros [_ A];discriminate].
 intros [[L C] V] w v c H M.
 destruct (run_stops _ _ _ _ _ _ L C D w v c H M) as (E & e & ds & P & K & X & R).
 destruct (replay_ok _ _ _ _ _ J _ _ certified_class R)
   as (F & y & Y & U & G).
 exists y. split.
 - rewrite K. eapply executes_cat;eauto.
 - eapply exit_large;[exact (join_history _ _ _ _ P (progress_history _ _ _ _ Y))
                     |reflexivity|exact (proj2 (bd_bound _ _ _ _ H))|exact G|exact V].
Qed.
Print Assumptions many_bridge_ok.
Print Assumptions many_exit_ok.
