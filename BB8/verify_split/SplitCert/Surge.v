From SplitCert Require Export Frame.
Set Default Goal Selector "!".
Open Scope nat_scope.

Lemma frame_many : forall H k r e d v q, frame H k r e d v -> 1<=d -> 1<=q ->
 exists K, sub H K /\ frame K k (r+2*q) e 3 (Nat.iter q (f k) v).
Proof.
 intros H k r e d v q A D L. induction L.
 - replace (r+2*1) with (r+2) by lia.
   eexists. split;[apply sub_record|]. exact (frame_f _ _ _ _ d _ A D).
 - destruct IHL as [K [C B]].
   eexists. split;[eapply sub_trans;[exact C|apply sub_record]|].
   rewrite its. replace (r+2*S m) with (r+2*m+2) by lia.
   exact (frame_f _ _ _ _ _ _ B ltac:(lia)).
Qed.
Lemma front_from_fat : forall r m v, fat v m -> 4<=length v -> margin (r+2)<=m -> front 3 r v.
Proof.
 intros r m v [_ [D T]] L Q. split;[lia|]. split;[pose proof (margin_up r (r+2) ltac:(lia));lia|].
 eapply above_cut;[apply Nat.add_le_mono_r;exact Q|].
 unfold above in *. clear -T. generalize 3. induction T;intros [|n];constructor;auto.
Qed.
Definition extra k r q := r+2*q+gap (top k r).
Lemma surge : forall k r q, 4<=k -> 2*r+2*depth+32<=q ->
 margin (extra k r q+2)<=top k ((q-1)/2).
Proof.
 intros k r q J Q. set (n:=(q-1)/2).
 pose proof (half (q-1)) as U. fold n in U.
 pose proof (gap_top k r (n-2) ltac:(lia) ltac:(lia)).
 pose proof (top_lb k (n-2) ltac:(lia)).
 replace n with (S (S (n-2))) by lia. rewrite !top_s.
 pose proof (big_grows k ltac:(lia) (top k (n-2)) ltac:(lia)).
 pose proof (big_grows k ltac:(lia) (big k (top k (n-2))) ltac:(lia)).
 unfold margin, extra. lia.
Qed.
Lemma budget_jump : forall H k r e q, budget H k r e ->
 budget H k (extra k r q) (S e).
Proof.
 intros H k r e q B. pose proof (blevel B) as J.
 pose proof (budget_enlarge H k r e k (extra k r q) B ltac:(lia) ltac:(unfold extra;lia)) as D.
 constructor.
 - assumption.
 - exact (bsize D).
 - exact (border B).
 - intros i x X. pose proof (brank B X);lia.
 - intros i x X. exact (btop D X).
 - intros i x X _. eapply Nat.le_trans;[apply gap_inc;exact (btop B X)|].
   pose proof (big_grows k ltac:(lia) (margin (extra k r q)) ltac:(pose proof (margin_lb (extra k r q));lia)).
   unfold extra,margin in *. lia.
Qed.
Lemma frame_jump : forall H k r e d v q,
 frame H k r e d v -> 1<=d -> 2*r+2*depth+32<=q ->
 frame H k (extra k r q) (S e) 3 (Nat.iter q (f k) v).
Proof.
 intros H k r e d v q A D Q.
 pose proof (fbudget A) as B. pose proof (blevel B) as J.
 destruct (frame_many H k r e d v q A D ltac:(lia)) as [K [C [B0 L U V]]].
 constructor.
 - apply budget_jump;assumption.
 - eapply front_from_fat;[|apply L|apply surge;lia].
   assert (I:Nat.iter q (f k) v=Nat.iter (q-1) (f k) (f k v)).
   { rewrite <-itr. f_equal. lia. }
   rewrite I.
   unfold top. apply fat_it; [lia|apply big_tail;lia|pose proof (half (q-1));lia|lia|].
   split;[rewrite f_length;lia|]. split.
   + rewrite first_f by lia. pose proof (front_second _ _ _ D (flower A)).
     pose proof (margin_lb (r+2));lia.
   + eapply above_cut;[|exact (f_floor _ _ _ _ J D (fvalid A) (flower A))].
     pose proof (margin_lb r). pose proof (big_grows k ltac:(lia) (margin r) ltac:(lia)). lia.
 - eapply below_cut; [|exact U]. apply top_up; unfold extra;lia.
 - exact V.
Qed.
