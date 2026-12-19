(** From the 2019-step entry, first consume the two Xs before the five
    four-blocks, then perform the seven returns to the ledger frontier. *)
From USeven Require Export GPath GBlank.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque evalR f.

Definition leaf0 := prefixE ++ Y.
Definition leaf1 := rep P 3 ++ X ++ [false] ++ X ++ Zb.
Definition leaf2 := rep P 3 ++ X ++ Y ++ Y ++ X ++ X ++ Zb.
Definition leaf3 := rep P 3 ++ rep Zb 5.
Definition leaf4 := rep P 3 ++ X ++ X ++ [false] ++ X ++ rep Zb 3.
Definition leaf5 := rep P 3 ++ X ++ Y ++ Y ++ Y ++ X ++ X ++ X ++ [false].
Definition leaf6 := rep P 3 ++ X ++ Y ++ X ++ X ++ Y ++ Y ++ [false].

Local Ltac verify_leaf := apply (literal_turn 512); vm_compute; reflexivity.
Lemma leaf01 : Turn leaf0 (leaf1 ++ xr 0).
Proof. verify_leaf. Qed.
Lemma leaf12 : Turn leaf1 (leaf2 ++ xr 0).
Proof. verify_leaf. Qed.
Lemma leaf23 : Turn (leaf2++W) (leaf3 ++ xr 2).
Proof. verify_leaf. Qed.
Lemma leaf34 : Turn leaf3 (leaf4 ++ xr 2).
Proof. verify_leaf. Qed.
Lemma leaf45 : Turn leaf4 (leaf5 ++ xr 3).
Proof. verify_leaf. Qed.
Lemma leaf56 : Turn leaf5 (leaf6 ++ xr 1).
Proof. verify_leaf. Qed.
Lemma leaf67 : Turn leaf6 (commonLeft ++ xr 0).
Proof. verify_leaf. Qed.

Lemma valid_4444 : valid [4;4;4;4].
Proof. repeat constructor. Qed.
Lemma originalV_valid : valid originalV.
Proof. apply evalR_valid; [apply valid_4444|apply good12]. Qed.
Lemma originalV_len : length originalV=3.
Proof. exact (evalR_length 2 [4;4;4;4] 12). Qed.
Definition after2 := Nat.iter 2 (f 2) originalV.
Lemma after2_len : length after2=3.
Proof. exact (f_length 2 (f 2 originalV)). Qed.
Lemma thirdV_len : length thirdV=3.
Proof. exact (f_length 2 after2). Qed.

Theorem initial_path : path leaf0 3 false after2.
Proof.
  split.
  - apply (iter_invariant valid); [apply f_valid|apply originalV_valid].
  - eapply evstep_trans; [exact blank_to_T|].
    eapply evstep_trans.
    + apply eval_all; [lia|apply valid_input,valid_4444|exact good12].
    + unfold leaf0. rewrite (pl_cat prefixE Y).
      exact (consume_XY 2 (positive_pass 2) (pl blank prefixE)
               2 3 originalV eq_refl originalV_valid originalV_len).
Qed.

Theorem first_fold : path leaf2 0 true thirdV.
Proof.
  pose proof (path_pos _ _ 0 _ _ initial_path eq_refl leaf01) as J.
  unfold vlevel in J. rewrite after2_len in J.
  exact (path_even _ _ 0 _ _ _ J ltac:(lia) eq_refl leaf12).
Qed.

(** Abstract over the vector before the first fold. No reduction of its
    entries, or even of their binary representations, is performed. *)
Lemma enter_after_fold : forall w, length w=3 -> path leaf2 0 true w ->
    path commonLeft (hd 0 w) false (f 3 (f 3 (tl w++[4;4]))).
Proof.
  intros [|a w] L H; [discriminate|]. cbn [hd tl].
  assert (K : good 2 a) by exact (proj1 (proj1 H)).
  destruct K as [Ea A]. cbn [length] in L.
  assert (N : w<>[]) by (intro C0;rewrite C0 in L;discriminate).
  pose proof (path_fold _ _ _ _ H N) as H2.
  pose proof (path_even _ _ 2 _ _ _ H2 ltac:(lia) Ea leaf23) as H3.
  replace (a-2+2) with a in H3 by lia.
  pose proof (path_even _ _ 2 _ _ _ H3 ltac:(lia) Ea leaf34) as H4.
  replace (a-2+2) with a in H4 by lia.
  pose proof (path_even _ _ 3 _ _ _ H4 ltac:(lia) Ea leaf45) as H5.
  replace (a-2+3) with (a+1) in H5 by lia.
  cbn [negb] in H5. rewrite <-app_assoc in H5.
  assert (O1 : Nat.odd (a+1)=true).
  { apply Nat.even_spec in Ea. destruct Ea as [k ->]. apply Nat.odd_spec. exists k. lia. }
  pose proof (path_pos _ _ 1 _ _ H5 O1 leaf56) as H6.
  replace (a+1-1+1) with (a+1) in H6 by lia.
  assert (J : vlevel false (w++[4;4])=3).
  { unfold vlevel. rewrite length_app. cbn [length]. lia. }
  change (path leaf6 (a+1) false (f (vlevel false (w++[4;4])) (w++[4;4]))) in H6.
  rewrite J in H6.
  pose proof (path_pos _ _ 0 _ _ H6 O1 leaf67) as H7.
  unfold vlevel in H7. rewrite f_length in H7.
  replace (a+1-1+0) with a in H7 by lia. exact H7.
Qed.
Theorem common_path : path commonLeft commonA false commonV.
Proof. exact (enter_after_fold thirdV thirdV_len first_fold). Qed.
Theorem live_sound : forall l h z v, live l h z v ->
    valid v /\ Eblank ==> DD (pl blank l) h z v.
Proof. exact (path_of_live common_path). Qed.
Theorem common_valid : valid commonV.
Proof. exact (proj1 common_path). Qed.
Theorem common_length : length commonV = 4.
Proof. exact (f_length 3 (f 3 (tl thirdV++[4;4]))). Qed.
