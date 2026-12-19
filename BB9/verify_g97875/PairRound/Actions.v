(** Simultaneous response of the registers at the three centers. *)
From PairRound Require Export Control5.
Set Default Goal Selector "!".
Open Scope Z_scope.
Local Opaque Nat.iter f big pulse Nat.pow evalR Z.pow Q0 factorM.

Record responses m k v a (t:Z->Z) : Prop := Responses {
 response2 : transfer (2^e2 k) (deviation m v 0) a (t 0);
 response3 : transfer (3^e3 k) (deviation m v (hub3 k)) a (t (hub3 k));
 response5 : transfer (5^e5 k) (deviation m v (hub5 k)) a (t (hub5 k))
}.
Definition entered m k X v := responses m k v (inject m) (fun q=>X-q).
Definition returned m k v z := responses m k z (column m) (decisive m v).

Lemma from_focus m E v i k :
 focused E i -> coincides E (layout m) v (arrival m) ->
 horizon E i k -> entered m k (weight (table E) i) v.
Proof.
 intros P C H. constructor.
 - exact (arrival_ok _ _ _ _ _ _ P C (horizon2 _ _ _ H) (center_twice zero_center)).
 - exact (arrival_ok _ _ _ _ _ _ P C (horizon3 _ _ _ H) (center_twice (three_center k))).
 - exact (arrival_ok _ _ _ _ _ _ P C (horizon5 _ _ _ H) (center_twice (five_center k))).
Qed.

Lemma from_regular m k E w v z u :
 balanced m -> (k<=w 1%N)%nat ->
 progress moving u (boundary_env w v (state0 m)) E ->
 coincides E (layout m) z (cycle m) -> returned m k v z /\ (k<=current E)%nat.
Proof.
 intros B K P C.
 pose proof (progress_history _ _ _ _ P) as U.
 pose proof (beyond_entry _ _ _ k certified_five U K) as H.
 split.
 - constructor.
   + exact (cycle_ok _ _ _ _ _ _ _ _ B P C (horizon2 _ _ _ H) (center_twice zero_center)).
   + exact (cycle_ok _ _ _ _ _ _ _ _ B P C (horizon3 _ _ _ H) (center_twice (three_center k))).
   + exact (cycle_ok _ _ _ _ _ _ _ _ B P C (horizon5 _ _ _ H) (center_twice (five_center k))).
 - pose proof (hist_ext U) as T.
   pose proof (ext_ge T) as X. cbn [boundary_env upto] in X.
   unfold current. eapply Nat.le_trans with (table E 1%N).
   + rewrite (ext_eq T 1%N (N.le_refl _)). exact K.
   + eapply ord_le;[exact (hist_order U)|lia].
Qed.

Record policy m k X n (g:nat->values->Prop) : Prop := Policy {
  synchronized : balanced m;
  at_entry : forall v,entered m k X v -> g O v;
  regular_ready : forall i v,(i<n)%nat -> g i v -> matches (required m) v (state0 m);
  advance : forall i v z,(i<n)%nat -> g i v -> returned m k v z -> g (S i) z;
  exceptional_ready : forall v,g n v -> matches (outgoing m) v (state1 m)
}.
Arguments synchronized {_ _ _ _ _} _.
Arguments at_entry {_ _ _ _ _} _ _ _.
Arguments regular_ready {_ _ _ _ _} _ _ _ _ _.
Arguments advance {_ _ _ _ _} _ _ _ _ _ _ _.
Arguments exceptional_ready {_ _ _ _ _} _ _ _.
Print Assumptions from_regular.
