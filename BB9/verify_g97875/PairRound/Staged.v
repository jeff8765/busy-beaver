(** Checkpoints at which separate congruences have lost too many
    digits. Replaying the scaled derivatives to a checkpoint allows
    us to recover the joint congruence before continuing. *)
From PairRepair Require Cancellation.
From PairRound Require Export Validate.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque Nat.iter f big pulse Nat.pow evalR Z.pow Q0 factorM.

Definition prelude m u ps b :=
 forall w v c, boundary (layout m) w v c ->
 matches (outgoing m) v (state1 m) ->
 exists F d,history u (boundary_env w v (state1 m)) F /\
 executes ps c d /\ realizes F b d.
Lemma mute_history u E F : history u E F -> history u E (mute F).
Proof. intros [A B D]. constructor;assumption. Qed.
Lemma join_history u E F G : history u E F -> history u F G -> history u E G.
Proof.
 intros A [X Y Z0]. eapply (cat_muted _ _ _ _ A). constructor;assumption.
Qed.

Definition checkpoint m u q d ps :=
 match replay moving u (output_bank m) ps with
 | Some a=>refresh false (outgoing m) q d a
 | None=>None end.
Lemma checkpoint_ok m u q d ps b :
 contains prim (outgoing m)=true ->
 checkpoint m u q d ps=Some b -> prelude m u ps b.
Proof.
 intros C. unfold checkpoint.
 destruct (replay _ _ _ _) as [a|] eqn:D;[|discriminate].
 intros L w v c H M. pose proof (entry_ok _ _ _ _ _ _ H M) as A.
 destruct (replay_ok _ _ _ _ _ D _ _ certified_class A)
   as (F & e & P & X & R).
 pose proof (moving_ready _ _ _ _ certified_five P (ready_boundary _ _ _ _ M C)) as Q.
 exists (mute F),e. split;[apply mute_history;exact (progress_history _ _ _ _ P)|].
 split;[exact X|]. exact (refresh_ok false _ _ _ _ _ _ _ Q R L).
Qed.

Definition check_recovered m m' k ps q d n cut :=
 contains prim (outgoing m) && (1<?k)%N &&
 match checkpoint m (jump_route k) q d (firstn n ps) with
 | Some b=>good_arrival m' k (follow_focus (jump_route k) b (skipn n ps) cut k)
 | None=>false end.
Theorem recovered_sound m m' k ps q d n cut :
 check_recovered m m' k ps q d n cut=true -> bridge_contract m m' k ps.
Proof.
 unfold check_recovered. rewrite !andb_true_iff,N.ltb_lt.
 destruct (checkpoint _ _ _ _ _) as [b|] eqn:P;[|intros [_ A];discriminate].
 destruct (follow_focus _ _ _ _ _) as [a|] eqn:D;[|intros [_ A];discriminate].
 intros [[C L] B] w v c H M.
 destruct (checkpoint_ok _ _ _ _ _ _ C P w v c H M) as (E & e & T & U & I).
 destruct (follow_focus_ok _ _ _ _ _ _ _ _ certified_class I D)
   as (F & z & Y & X & R & V).
 destruct (arrival_read _ _ _ _ _ R B) as [W G].
 exists F,z. split;[exact (join_history _ _ _ _ T Y)|].
 split;[rewrite <- (firstn_skipn n ps);eapply executes_cat;eauto|].
 split;[exact V|]. split;[split;assumption|exact G].
Qed.

Definition revisit m u q d r g ps ts :=
 match replay moving u (output_bank m) ps with
 | Some a=>match refresh true (outgoing m) q d a with
   | Some h=>match replay moving u h ts with
     | Some z=>refresh false (outgoing m) r g z
     | None=>None end
   | None=>None end
 | None=>None end.
Lemma revisit_ok m u q d r g ps ts b :
 contains prim (outgoing m)=true ->
 revisit m u q d r g ps ts=Some b -> prelude m u (ps++ts) b.
Proof.
 intros C. unfold revisit.
 destruct (replay _ _ _ _) as [a|] eqn:D;[|discriminate].
 destruct (refresh _ _ _ _ _) as [h|] eqn:T;[|discriminate].
 destruct (replay moving u h ts) as [z|] eqn:I;[|discriminate].
 intros L w v c H M. pose proof (entry_ok _ _ _ _ _ _ H M) as A.
 destruct (replay_ok _ _ _ _ _ D _ _ certified_class A)
   as (E & e & P & X & R).
 pose proof (moving_ready _ _ _ _ certified_five P (ready_boundary _ _ _ _ M C)) as Q.
 assert (K:realizes (raised E) h e) by exact (refresh_ok true _ _ _ _ _ _ _ Q R T).
 destruct (replay_ok _ _ _ _ _ I _ _ certified_class K)
   as (F & f & Y & U & V).
 pose proof (second_ready _ _ _ _ _ _ _ certified_five (proj1 A) M C P Y) as W.
 exists (mute F),f. split.
 - apply mute_history. exact (cat_raised _ _ _ _ (progress_history _ _ _ _ P)
                                            (progress_history _ _ _ _ Y)).
 - split;[eapply executes_cat;eauto|]. exact (refresh_ok false _ _ _ _ _ _ _ W V L).
Qed.
Print Assumptions recovered_sound.
Print Assumptions revisit_ok.

(** At a single late plan the top interval terms cancel. The
    backward equality certified by exit_at supplies the missing
    positive interval before the last part of the replay. *)
Definition after_repair k n u b ps :=
 let j:=k+n+1 in
 match Cancellation.exit_at k n u b (firstn j ps) with
 | Some a=>replay dormant u a (skipn j ps)
 | None=>None end.
Lemma after_repair_ok k n u b ps t :
 after_repair k n u b ps=Some t -> passage dormant u b ps t.
Proof.
 unfold after_repair. cbn zeta.
 destruct (Cancellation.exit_at _ _ _ _ _) as [a|] eqn:H;[|discriminate].
 intros D. rewrite <- (firstn_skipn (k+n+1) ps).
 eapply passage_join;[apply (Cancellation.exit_at_ok _ _ _ _ _ _ H)|exact (replay_ok _ _ _ _ _ D)].
Qed.
Definition no_request : schedule := fun _=>skip.
Definition check_last m ps q d r g l h k n :=
 contains prim (outgoing m) &&
 let ts:=skipn l ps in
 match revisit m no_request q d r g (firstn l ps) (firstn h ts) with
 | Some b=>good_exit (after_repair k n no_request b (skipn h ts))
 | None=>false end.
Theorem last_sound m ps q d r g l h k n :
 check_last m ps q d r g l h k n=true -> exit_contract m ps.
Proof.
 unfold check_last. cbn zeta. rewrite andb_true_iff.
 destruct (revisit _ _ _ _ _ _ _ _) as [b|] eqn:D;[|intros [_ A];discriminate].
 destruct (after_repair _ _ _ _ _) as [t|] eqn:J;[|intros [_ A];discriminate].
 intros [C V] w v c H M.
 destruct (revisit_ok _ _ _ _ _ _ _ _ _ C D w v c H M) as (E & e & P & X & R).
 destruct (after_repair_ok _ _ _ _ _ _ J _ _ certified_class R)
   as (F & y & Y & U & G).
 exists y. split.
 - rewrite <- (firstn_skipn l ps).
   rewrite <- (firstn_skipn h (skipn l ps)),app_assoc.
   eapply executes_cat;eauto.
 - eapply exit_large; [exact (join_history _ _ _ _ P (progress_history _ _ _ _ Y))
                     |reflexivity|exact (proj2 (bd_bound _ _ _ _ H))|exact G|exact V].
Qed.
Print Assumptions last_sound.
