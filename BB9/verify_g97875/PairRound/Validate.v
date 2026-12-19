(** Soundness of finite opening and ordinary-return checks. *)
From PairRound Require Export Assess.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque Nat.iter f big pulse Nat.pow evalR Z.pow Q0 factorM.

Lemma arrival_read m k E d b :
 realizes E b d -> good_arrival m k (Some b)=true ->
 (k<peak (layout m) (upto E))%N /\
 exists z,ready E (layout m) z d /\ coincides E (layout m) z (arrival m).
Proof.
 intros R. cbn [good_arrival]. rewrite andb_true_iff,N.ltb_lt.
 intros [L M]. split;[now rewrite (proj1 (proj2 R))|].
 exact (match_bank_ok _ _ _ _ _ R M).
Qed.

Definition check_first m ps cut :=
 good_arrival m 3898 (follow_focus first_route opening ps cut 3898).
Theorem first_sound m ps cut : check_first m ps cut=true -> first_contract m ps.
Proof.
 unfold check_first.
 destruct (follow_focus _ _ _ _ _) as [b|] eqn:D;[|discriminate].
 intros B. destruct (follow_focus_ok _ _ _ _ _ _ _ _ certified_class opening_ok D)
   as (F & d & H & X & R & P).
 exists F,d. split;[exact H|]. split;[exact X|]. split;[exact P|].
 exact (arrival_read _ _ _ _ _ R B).
Qed.

Definition check_regular m ps k :=
 good_regular m k (replay moving (jump_route k) (input_bank m) ps).
Theorem regular_sound m ps k :
 check_regular m ps k=true -> regular_contract m ps.
Proof.
 unfold check_regular. destruct (replay _ _ _ _) as [b|] eqn:D;[|discriminate].
 cbn [good_regular]. rewrite !andb_true_iff,N.ltb_lt,N.eqb_eq.
 intros [[L K] B] w v c H M.
 pose proof (entry_ok _ _ _ _ _ _ H M) as A.
 destruct (replay_ok _ _ _ _ _ D _ _ certified_class A)
   as (F & d & P & X & R).
 destruct (match_bank_ok _ _ _ _ _ R B) as (z & Y & C).
 exists F,d,z. split;[exact X|]. split;[exact Y|]. split;[exact C|].
 rewrite <- (proj1 (proj2 R)) in K. subst k. split;[|exact P].
 eapply history_step;[exact (progress_history _ _ _ _ P)|reflexivity| |exact L|exact (proj1 (C axB))].
 exact (proj2 (bd_bound _ _ _ _ H)).
Qed.

Theorem same_regular m m' ps :
 layout m=layout m' -> (forall i,cycle m i=cycle m' i) ->
 contains (required m') (required m)=true ->
 regular_contract m ps -> regular_contract m' ps.
Proof.
 intros L C P R w v c H M.
 rewrite <-L in H. unfold state0 in M. rewrite <-L in M.
 assert (A:matches (required m) v (state0 m)).
 { intro i. exact (fits_lose _ _ _ _ (M i) P). }
 destruct (R w v c H A) as (F & d & z & X & Y & Q & G & T).
 exists F,d,z. unfold state0. rewrite <-L.
 split;[exact X|]. split;[exact Y|]. split;[|split;assumption].
 intro i. rewrite <-C. exact (Q i).
Qed.

Definition check_bridge m m' k ps cut :=
 (1<?k)%N &&
 good_arrival m' k (follow_focus (jump_route k) (output_bank m) ps cut k).
Theorem bridge_sound m m' k ps cut :
 check_bridge m m' k ps cut=true -> bridge_contract m m' k ps.
Proof.
 unfold check_bridge. rewrite andb_true_iff,N.ltb_lt.
 destruct (follow_focus _ _ _ _ _) as [b|] eqn:D;[|intros [_ B];discriminate].
 intros [L B] w v c H M.
 destruct (follow_focus_ok _ _ _ _ _ _ _ _ certified_class (entry_ok _ _ _ _ _ _ H M) D)
   as (F & d & Y & X & R & P).
 destruct (arrival_read _ _ _ _ _ R B) as [U V].
 exists F,d. split;[exact Y|]. split;[exact X|]. split;[exact P|].
 split;[split;assumption|exact V].
Qed.
Print Assumptions first_sound.
Print Assumptions regular_sound.
Print Assumptions bridge_sound.
