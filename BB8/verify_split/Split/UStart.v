(** Literal prefix from the blank tape, followed by the first seven
    left-word turns. The evaluator between consecutive turns is free. *)
From Split Require Export UZero.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Local Opaque f evalR Nat.iter.

Lemma walk_fee : forall fuel v out c d, walk fuel c = Some d ->
    way (turn_fee fuel (span v c)) (readCursor v out c) (readCursor v out d).
Proof.
  induction fuel as [|n I];intros v out c d H.
  - injection H as <-. constructor.
  - cbn [walk] in H. destruct (cross c) as [e|] eqn:J;[|discriminate].
    eapply way_more;[exact (join _ _ _ (cross_fee v out _ _ J) _ _ (I v out _ _ H))|].
    pose proof (growth_cross v _ _ J). unfold turn_fee. rewrite Nat.mul_succ_l.
    apply Nat.add_le_mono;[lia|apply Nat.mul_le_mono_l;lia].
Qed.
Lemma to_F : forall n w, runToF n=Some w ->
   way (turn_fee n 160) (E,tape0) (pl blank (render unmarked w) {{F}}> blank).
Proof.
  intros n w H. unfold runToF in H.
  destruct (walk n gblank) as [[l r [] []]|] eqn:U; try discriminate.
  destruct (noRight r) eqn:V;[|discriminate]. injection H as <-.
  pose proof (walk_fee _ unmarked blank _ _ U) as J.
  assert (E0 : readCursor unmarked blank gblank = (E,tape0)).
  { unfold gblank. cbn [readCursor leftStack tq].
    rewrite (noRight_blank unmarked (repeat (rbit false) 160) eq_refl). reflexivity. }
  rewrite E0 in J. change (span unmarked gblank) with 160 in J.
  cbn [readCursor tq] in J. rewrite (noRight_blank _ _ V),left_render in J.
  rewrite strip_ok. unfold rev'. rewrite <-rev_alt. exact J.
Qed.
Definition cost0 := turn_fee 2019 160.
Definition unit0 := turn_fee 512 128.
Definition start_cost := cost0+7*unit0.
Lemma price_literal : forall x y, length x<=128 ->
    sweepFuel 512 (map bit x) = Some (map bit y) -> paid_turn unit0 x y.
Proof.
  intros x y L T. pose proof (turn_priced 512 unmarked _ _ T) as A.
  rewrite !literal_word in A. intro r. eapply way_more;[exact (A r)|].
  unfold unit0,turn_fee. apply Nat.mul_le_mono_l,Nat.mul_le_mono_r. lia.
Qed.
Local Opaque unit0.
Local Ltac priced_leaf := apply price_literal;[apply Nat.leb_le|];vm_compute;reflexivity.
Lemma early01 : paid_turn unit0 leaf0 (leaf1 ++ xr 0).
Proof. priced_leaf. Qed.
Lemma early12 : paid_turn unit0 leaf1 (leaf2 ++ xr 0).
Proof. priced_leaf. Qed.
Lemma early23 : paid_turn unit0 (leaf2++W) (leaf3 ++ xr 2).
Proof. priced_leaf. Qed.
Lemma early34 : paid_turn unit0 leaf3 (leaf4 ++ xr 2).
Proof. priced_leaf. Qed.
Lemma early45 : paid_turn unit0 leaf4 (leaf5 ++ xr 3).
Proof. priced_leaf. Qed.
Lemma early56 : paid_turn unit0 leaf5 (leaf6 ++ xr 1).
Proof. priced_leaf. Qed.
Lemma early67 : paid_turn unit0 leaf6 (commonLeft ++ xr 0).
Proof. priced_leaf. Qed.

Lemma blank_fee : way cost0 (E,tape0) (TT (pl (pl blank prefixE) (xr 2 ++ Y)) 4 2 [4;4;4;4] 12).
Proof.
  unfold cost0. pose proof (to_F _ _ entry_2019) as J. rewrite literal_word in J.
  unfold TT. unfold startWord in J. rewrite !pl_cat in J |- *. exact J.
Qed.
Local Opaque cost0.
Lemma initial_fee : reachable cost0 leaf0 3 false after2.
Proof.
  split.
  - apply (iter_invariant valid);[apply f_valid|apply originalV_valid].
  - eapply append_free;[exact blank_fee|]. eapply prepend.
    + apply compact_eval_all;[lia|apply valid_input,valid_4444|exact good12].
    + unfold leaf0. rewrite (pl_cat prefixE Y).
      assert (M:pl blank prefixE<>blank).
      { unfold prefixE. rewrite !pl_cat. apply compact_marked_cat,compact_marked_cat,
          compact_marked_cat. change (pl blank (P++rep P 2)<>blank).
        rewrite pl_cat. apply compact_marked_cat. cbn [P X Zb pl app tb]. has_mark. }
      exact (compact_consume_XY 2 (compact_positive_pass 2) (pl blank prefixE)
               2 3 originalV M eq_refl originalV_valid originalV_len).
Qed.
Lemma early_fold : reachable (cost0+unit0+unit0) leaf2 0 true thirdV.
Proof.
  pose proof (step_pos _ _ _ _ 0 _ _ initial_fee eq_refl early01) as J.
  unfold vlevel in J. rewrite after2_len in J.
  exact (step_even _ _ _ _ 0 _ _ _ J ltac:(lia) eq_refl early12).
Qed.
Lemma enter_fee : forall w, length w=3 -> reachable (cost0+unit0+unit0) leaf2 0 true w ->
    reachable start_cost commonLeft (hd 0 w) false (f 3 (f 3 (tl w++[4;4]))).
Proof.
  intros [|a w] L H; [discriminate|]. cbn [hd tl].
  assert (K : good 2 a) by exact (proj1 (proj1 H)).
  destruct K as [Ea A]. cbn [length] in L.
  assert (N : w<>[]) by (intro C0;rewrite C0 in L;discriminate).
  pose proof (step_fold _ _ _ _ _ H N) as H2.
  pose proof (step_even _ _ _ _ 2 _ _ _ H2 ltac:(lia) Ea early23) as H3.
  replace (a-2+2) with a in H3 by lia.
  pose proof (step_even _ _ _ _ 2 _ _ _ H3 ltac:(lia) Ea early34) as H4.
  replace (a-2+2) with a in H4 by lia.
  pose proof (step_even _ _ _ _ 3 _ _ _ H4 ltac:(lia) Ea early45) as H5.
  replace (a-2+3) with (a+1) in H5 by lia.
  cbn [negb] in H5. rewrite <-app_assoc in H5.
  assert (O1 : Nat.odd (a+1)=true).
  { apply Nat.even_spec in Ea. destruct Ea as [k ->]. apply Nat.odd_spec. exists k. lia. }
  pose proof (step_pos _ _ _ _ 1 _ _ H5 O1 early56) as H6.
  replace (a+1-1+1) with (a+1) in H6 by lia.
  assert (J : vlevel false (w++[4;4])=3).
  { unfold vlevel. rewrite length_app. cbn [length]. lia. }
  change (reachable (cost0+unit0+unit0+unit0+unit0+unit0+unit0) leaf6 (a+1) false (f (vlevel false (w++[4;4])) (w++[4;4]))) in H6.
  rewrite J in H6.
  pose proof (step_pos _ _ _ _ 0 _ _ H6 O1 early67) as H7.
  unfold vlevel in H7. rewrite f_length in H7.
  replace (a+1-1+0) with a in H7 by lia.
  eapply reachable_more;[|exact H7]. unfold start_cost. lia.
Qed.
Theorem common_fee : reachable start_cost commonLeft commonA false commonV.
Proof. exact (enter_fee thirdV thirdV_len early_fold). Qed.
