(** Recheck the concrete entry and seven literal turns. The very
    large evaluator calls between turns preserve width backwards. *)
From UMeter Require Export Compute Debit.
From UFive Require Export Finish.
From Coq Require Import List.
Import ListNotations.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque evalR f.
Lemma zero_bound : within 0 unmarked.
Proof. intro i. apply Nat.le_refl. Qed.
Lemma openingWalk : forall n w, runToF n = Some w ->
    way (n*per 0) (E,tape0) (pl blank (render unmarked w) {{F}}> blank).
Proof.
  intros n w H. unfold runToF in H.
  destruct (walk n gblank) as [[l r [] []]|] eqn:U; try discriminate.
  destruct (noRight r) eqn:V; [|discriminate]. injection H as <-.
  pose proof (walk_price _ _ _ blank _ _ zero_bound U) as J.
  assert (E0 : readCursor unmarked blank gblank = (E,tape0)).
  { unfold gblank. cbn [readCursor leftStack tq].
    rewrite (noRight_blank unmarked (repeat (rbit false) 160) eq_refl). reflexivity. }
  rewrite E0 in J.
  cbn [readCursor tq] in J. rewrite (noRight_blank _ _ V),left_render in J.
  rewrite strip_ok. unfold rev'. rewrite <-rev_alt. exact J.
Qed.
Theorem openingTape :
    way (2019*per 0) (E,tape0) (TT (pl (pl blank prefixE) (xr 2 ++ Y)) 4 2 [4;4;4;4] 12).
Proof.
  pose proof (openingWalk _ _ entry_2019) as J. rewrite literal_word in J.
  unfold TT. unfold startWord in J. rewrite !pl_cat in J |- *. exact J.
Qed.

Definition leafFee := 512*per 0.
Definition budgetTurn l m := compact_turns leafFee (pl blank l) (pl blank m).
Lemma seekFee fuel c dst :
 seek fuel c=Some dst -> forall out,
 way (fuel*per 0) (readCursor unmarked out c) (pl blank (render unmarked dst) {{F}}> out).
Proof.
 revert c. induction fuel as [|n IH];intros c H out;[discriminate|].
 cbn [seek] in H. destruct (exitWord c) as [w|] eqn:E0.
 - injection H as <-. rewrite (exit_ok unmarked out c w E0). constructor.
 - destruct (cross c) as [d|] eqn:T; [|discriminate].
   rewrite Nat.mul_succ_l,Nat.add_comm.
   eapply join;[apply cross_price;[apply zero_bound|exact T]|apply IH,H].
Qed.
Lemma leafFee_ok l m :
 sweepFuel 512 (map bit l)=Some (map bit m) -> budgetTurn l m.
Proof.
 intros H out.
 pose proof (seekFee _ _ _ H out) as J.
 cbn [readCursor rightStack tq] in J. rewrite left_render in J.
 unfold rev' in J. rewrite <-rev_alt,rev_involutive,!literal_word in J. exact J.
Qed.
Local Ltac price_leaf := apply leafFee_ok; vm_compute; reflexivity.
Lemma bill01 : budgetTurn leaf0 (leaf1 ++ xr 0).
Proof. price_leaf. Qed.
Lemma bill12 : budgetTurn leaf1 (leaf2 ++ xr 0).
Proof. price_leaf. Qed.
Lemma bill23 : budgetTurn (leaf2++W) (leaf3 ++ xr 2).
Proof. price_leaf. Qed.
Lemma bill34 : budgetTurn leaf3 (leaf4 ++ xr 2).
Proof. price_leaf. Qed.
Lemma bill45 : budgetTurn leaf4 (leaf5 ++ xr 3).
Proof. price_leaf. Qed.
Lemma bill56 : budgetTurn leaf5 (leaf6 ++ xr 1).
Proof. price_leaf. Qed.
Lemma bill67 : budgetTurn leaf6 (commonLeft ++ xr 0).
Proof. price_leaf. Qed.

Lemma valid_4444 : valid [4;4;4;4].
Proof. repeat constructor. Qed.

Fixpoint fee n := match n with
| O=>2019*per 0 | S m=>fee m+leafFee end.
Local Opaque per leafFee.
Definition entryAt n l h z v := valid v /\ way (fee n) Eblank (DD (pl blank l) h z v).
Lemma entry_fold : forall n l z a v, entryAt n l 0 z (a::v) -> v<>[] ->
    entryAt n (l++W) a z v.
Proof.
  intros n l z a v [[A V] R0] H. split.
  - destruct v as [|x v]; [contradiction|].
    inversion V as [|b t J K]; subst. split; [exact (good_weaken 2 4 _ ltac:(lia) J)|exact K].
  - rewrite DD_cons in R0 by (intros T;contradiction).
    rewrite pl_cat. exact R0.
Qed.
Lemma entry_even : forall n l m x h z v, entryAt n l h z v ->
    0<h -> Nat.even h=true -> budgetTurn l (m++rep X x) ->
    entryAt (S n) m (h-2+x) (negb z) (if z then v++[4] else v).
Proof.
  intros n l m x h z v [V R0] H I T. split.
  - destruct z; [apply valid_pad_any,V|exact V].
  - assert (K : good 2 h).
    { split; [exact I|]. apply Nat.even_spec in I. destruct I as [k J]. lia. }
    unfold budgetTurn in T. rename T into U. rewrite pl_cat in U.
    cbn [fee]. eapply join; [exact R0|].
    rewrite <- DD_shift. apply compact_even_pass; [exact K|apply valid_ready,V|exact U].
Qed.
Lemma entry_pos : forall n l m x h v, entryAt n l h false v ->
    Nat.odd h=true -> budgetTurn l (m++rep X x) ->
    entryAt (S n) m (h-1+x) false (f (vlevel false v) v).
Proof.
  intros n l m x h v [V R0] H T. split; [apply f_valid,V|].
  unfold budgetTurn in T. rename T into U. rewrite pl_cat in U.
  cbn [fee]. eapply join; [exact R0|]. rewrite <- DD_shift.
  apply compact_positive_pass; [exact H|exact V| |exact U].
  unfold vlevel. destruct v; [contradiction|cbn [length];lia].
Qed.

Lemma marked_prefix : pl blank prefixE<>blank.
Proof. unfold prefixE. repeat rewrite pl_cat. apply compact_marked_cat,compact_marked_cat.
 cbn [X pl tb]. apply nonblank. right. apply nonblank. left. reflexivity.
Qed.
Theorem entry_start : entryAt 0 leaf0 3 false after2.
Proof.
  split.
  - apply (iter_invariant valid); [apply f_valid|apply originalV_valid].
  - eapply append_free; [exact openingTape|].
    eapply prepend.
    + apply compact_eval_all; [lia|apply valid_input,valid_4444|exact good12].
    + unfold leaf0. rewrite (pl_cat prefixE Y).
      exact (compact_consume_XY 2 (compact_positive_pass 2) (pl blank prefixE)
               2 3 originalV marked_prefix eq_refl originalV_valid originalV_len).
Qed.

Theorem entry_two : entryAt 2 leaf2 0 true thirdV.
Proof.
  pose proof (entry_pos _ _ _ 0 _ _ entry_start eq_refl bill01) as J.
  unfold vlevel in J. rewrite after2_len in J.
  exact (entry_even _ _ _ 0 _ _ _ J ltac:(lia) eq_refl bill12).
Qed.

(** Abstract over the vector before the first fold. No reduction of its
    entries, or even of their binary representations, is performed. *)
Lemma entry_rest : forall w, length w=3 -> entryAt 2 leaf2 0 true w ->
    entryAt 7 commonLeft (hd 0 w) false (f 3 (f 3 (tl w++[4;4]))).
Proof.
  intros [|a w] L H; [discriminate|]. cbn [hd tl].
  assert (K : good 2 a) by exact (proj1 (proj1 H)).
  destruct K as [Ea A]. cbn [length] in L.
  assert (N : w<>[]) by (intro C0;rewrite C0 in L;discriminate).
  pose proof (entry_fold _ _ _ _ _ H N) as H2.
  pose proof (entry_even _ _ _ 2 _ _ _ H2 ltac:(lia) Ea bill23) as H3.
  replace (a-2+2) with a in H3 by lia.
  pose proof (entry_even _ _ _ 2 _ _ _ H3 ltac:(lia) Ea bill34) as H4.
  replace (a-2+2) with a in H4 by lia.
  pose proof (entry_even _ _ _ 3 _ _ _ H4 ltac:(lia) Ea bill45) as H5.
  replace (a-2+3) with (a+1) in H5 by lia.
  cbn [negb] in H5. rewrite <-app_assoc in H5.
  assert (O1 : Nat.odd (a+1)=true).
  { apply Nat.even_spec in Ea. destruct Ea as [k ->]. apply Nat.odd_spec. exists k. lia. }
  pose proof (entry_pos _ _ _ 1 _ _ H5 O1 bill56) as H6.
  replace (a+1-1+1) with (a+1) in H6 by lia.
  assert (J : vlevel false (w++[4;4])=3).
  { unfold vlevel. rewrite length_app. cbn [length]. lia. }
  change (entryAt 6 leaf6 (a+1) false (f (vlevel false (w++[4;4])) (w++[4;4]))) in H6.
  rewrite J in H6.
  pose proof (entry_pos _ _ _ 0 _ _ H6 O1 bill67) as H7.
  unfold vlevel in H7. rewrite f_length in H7.
  replace (a+1-1+0) with a in H7 by lia. exact H7.
Qed.
Theorem entry_end : entryAt 7 commonLeft commonA false commonV.
Proof. exact (entry_rest thirdV thirdV_len entry_two). Qed.

Theorem through_start : way (fee 7) Eblank checkpoint.
Proof. exact (proj2 entry_end). Qed.
Print Assumptions through_start.
