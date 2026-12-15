(** A zero-tail return is always followed here by the two positive
    returns with one and zero X's respectively. *)
From SplitCert Require Export Trail.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition reset := [oz;op1 1;op1 0].
Definition pairF k v := f k (f k v).
Definition seedF k h v := Nat.iter (h+1) (f k) (v++[4]).
Definition resetF k h v := pairF k (seedF k h v).
Lemma seed_length : forall k h v, length (seedF k h v)=k+1.
Proof.
 intros. unfold seedF. rewrite Nat.add_1_r,its. apply f_length.
Qed.
Lemma pair_length : forall k v, length (pairF k v)=k+1.
Proof. intros. unfold pairF. apply f_length. Qed.
Lemma reset_length : forall k h v, length (resetF k h v)=k+1.
Proof. intros. apply pair_length. Qed.
Lemma back_odd : forall a, good 2 a -> Nat.odd (a-1)=true.
Proof.
 intros [|[|a]] [E L];[lia|lia|].
 change (Nat.even a=true) in E.
 replace (S (S a)-1) with (S a) by lia. rewrite Nat.odd_succ. exact E.
Qed.
Lemma reset_run : forall k h a v, length v=k -> good 2 a -> Nat.odd h=true ->
 follows reset (State h true (a::v)) (State (a-2) false (resetF k h v)).
Proof.
 intros k h a v L G O. destruct G as [E A]. subst k. unfold reset.
 eapply fol_cons;[apply ps_zero;exact O|].
 eapply fol_cons;[apply ps_pos;apply back_odd;split;assumption|].
 fold (seedF (length v) h v).
 replace (a-1-1+1) with (a-1) by lia.
 eapply fol_cons;[apply ps_pos; apply back_odd;split;assumption|].
 unfold vlevel. rewrite !f_length,!seed_length.
 rewrite !Nat.add_sub.
 replace (a-1-1+0) with (a-2) by lia. apply fol_nil.
Qed.

Lemma frame_pair : forall H k r e d v,
 frame H k r e d v -> 1<=d -> length v=k+1 ->
 exists K, sub H K /\ frame K k (r+4) e 3 (pairF k v) /\ two K e k k (pairF k v).
Proof.
 intros H k r e d v T D L.
 pose proof (blevel (fbudget T)) as J.
 pose proof (frame_f H k r e d v T D) as A.
 pose proof (frame_f _ _ _ _ _ _ A ltac:(lia)) as B.
 replace (r+2+2) with (r+4) in B by lia.
 destruct (new_heads _ _ _ _ _ _ T D L) as [_ X].
 destruct (new_heads _ _ _ _ _ _ A ltac:(lia) (f_length k v)) as [Y _].
 unfold pairF. eexists. split; [|split;[exact B|]].
 - eapply sub_trans;[apply sub_record|apply sub_record].
 - split;[|exact Y]. rewrite carries by (rewrite ?f_length;lia).
   eapply raised_sub;[apply sub_record|exact X].
Qed.
Lemma reset_frame : forall H k r e d h a v,
 frame H k r e (S d) (a::v) -> 1<=d -> length v=k -> Nat.odd h=true ->
 exists K, sub H K /\ frame K k (r+2*(h+1)+4) e 3 (resetF k h v) /\
   two K e k k (resetF k h v) /\
   follows reset (State h true (a::v)) (State (a-2) false (resetF k h v)).
Proof.
 intros H k r e d h a v T D L O. pose proof (fvalid T) as [G _].
 pose proof (frame_push _ _ _ _ _ _ (frame_pop _ _ _ _ _ _ _ T)) as A.
 destruct (frame_many _ _ _ _ _ _ (h+1) A D ltac:(lia)) as [I [U B]].
 fold (seedF k h v) in B.
 destruct (frame_pair _ _ _ _ _ _ B ltac:(lia) (seed_length _ _ _)) as [K [V [R S]]].
 exists K. split;[eapply sub_trans;eassumption|].
 split;[exact R|]. split;[exact S|apply reset_run;assumption].
Qed.
Lemma reset_jump : forall H k r e d h a v,
 frame H k r e (S d) (a::v) -> 1<=d -> length v=k -> Nat.odd h=true ->
 2*r+2*depth+32<=h+1 ->
 exists K s, sub H K /\ frame K k s (S e) 3 (resetF k h v) /\
   two K (S e) k k (resetF k h v) /\
   follows reset (State h true (a::v)) (State (a-2) false (resetF k h v)).
Proof.
 intros H k r e d h a v T D L O Q. pose proof (fvalid T) as [G _].
 pose proof (frame_push _ _ _ _ _ _ (frame_pop _ _ _ _ _ _ _ T)) as A.
 pose proof (frame_jump _ _ _ _ _ _ _ A D Q) as B. fold (seedF k h v) in B.
 destruct (frame_pair _ _ _ _ _ _ B ltac:(lia) (seed_length _ _ _)) as [K [V [R S]]].
 exists K,(extra k r (h+1)+4). split;[exact V|].
 split;[exact R|]. split;[exact S|apply reset_run;assumption].
Qed.

Lemma three_lift : forall a v, 4<=a -> Nat.even a=true ->
 pulse_step (ov 3) (State (a-2) false v) (State (a-1) true v).
Proof.
 intros [|[|a]] v L E;try lia.
 replace (S (S a)-2) with a by lia.
 replace (S (S a)-1) with (a-2+3) by lia.
 apply ps_even;[lia|exact E].
Qed.
Lemma surge_room : forall a r x h, margin r<=a -> gap x<=a -> h<=2*x ->
 2*(r+2*(h+1)+4)+2*depth+32<=a-1+1.
Proof.
 intros. pose proof (gap_large x). unfold margin in *. lia.
Qed.
Definition double_reset := reset++ov 3::reset.
Lemma reset_twice : forall H k r e d h a v x,
 frame H k r e (S d) (a::v) -> 1<=d -> length v=k -> Nat.odd h=true ->
 gap x<=a -> h<=2*x ->
 exists K s w b, sub H K /\ frame K k s (S e) 3 w /\ two K (S e) k k w /\
   raised K e k 6 b /\ length w=k+1 /\
   follows double_reset (State h true (a::v)) (State (b-2) false w).
Proof.
 intros H k r e d h a v x T D L O G X.
 pose proof (fvalid T) as [A _]. destruct (flower T) as [_ [F _]]. change (margin r<=a) in F.
 pose proof (surge_room a r x h F G X) as U.
 destruct (reset_frame _ _ _ _ _ _ _ _ T D L O) as [I [R [B [[Y Z] M]]]].
 pose proof (reset_length k h v) as N.
 destruct (resetF k h v) as [|b w] eqn:V;[cbn in N;lia|].
 destruct (reset_jump _ _ _ _ 2 (a-1) b w B ltac:(lia)
   ltac:(cbn [length] in N;lia) (back_odd a A) U) as [K [s [R2 [B2 [Z2 M2]]]]].
 exists K,s,(resetF k (a-1) w),b. split;[eapply sub_trans;eassumption|].
 split;[exact B2|]. split;[exact Z2|]. split;[eapply raised_sub;[exact R2|exact Y]|].
 split;[apply reset_length|]. unfold double_reset. eapply follows_cat;[exact M|].
 eapply fol_cons;[apply three_lift;[pose proof (margin_lb r);lia|apply A]|exact M2].
Qed.
