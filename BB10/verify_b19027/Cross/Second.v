(** Checkpoints at which separate congruences have lost too many
    digits. Replaying the scaled derivatives to a checkpoint allows
    us to recover the joint congruence before continuing. *)
From Round Require Import Validate Data.
From Tape Require Bridge2.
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

(** The second bridge uses the shared pulse center to recover 5-adic
    precision after the first 13200 plans. The derivative test above
    checks every register before the calculation continues. *)
Theorem bridge_two : bridge_contract m2 m3 3352 Bridge2.all_plans.
Proof.
 apply (recovered_sound m2 m3 3352 Bridge2.all_plans
        (Prec 420 124 330) (Prec 421 124 330) 13200 3479).
 vm_compute. reflexivity.
Qed.
Print Assumptions bridge_two.
