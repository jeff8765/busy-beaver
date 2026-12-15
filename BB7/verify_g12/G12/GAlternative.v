(** The same tape arguments with a variable blank entry. This allows a
    shorter prefix of P blocks before the common counter evolution. *)
From G12 Require Export GResult.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque evalR f.

Section PathFrom.
Variable origin : config.

Definition from_path l h z v := valid v /\ origin ==> DD (pl blank l) h z v.

Lemma from_fold : forall l z a v, from_path l 0 z (a::v) -> v<>[] ->
    from_path (l++W) a z v.
Proof.
  intros l z a v [[A V] R0] H. split.
  - destruct v as [|x v]; [contradiction|].
    inversion V as [|b t J K]; subst. split; [exact (good_weaken 2 4 _ ltac:(lia) J)|exact K].
  - rewrite DD_cons in R0 by (intros T;contradiction).
    rewrite pl_cat. exact R0.
Qed.
Lemma from_even : forall l m x h z v, from_path l h z v ->
    0<h -> Nat.even h=true -> Turn l (m++rep X x) ->
    from_path m (h-2+x) (negb z) (if z then v++[4] else v).
Proof.
  intros l m x h z v [V R0] H I T. split.
  - destruct z; [apply valid_pad_any,V|exact V].
  - assert (K : good 2 h).
    { split; [exact I|]. apply Nat.even_spec in I. destruct I as [k J]. lia. }
    pose proof (Turn_ok _ _ T) as U. rewrite pl_cat in U.
    eapply evstep_trans; [exact R0|].
    rewrite <- DD_shift. apply even_pass; [exact K|apply valid_ready,V|exact U].
Qed.
Lemma from_pos : forall l m x h v, from_path l h false v ->
    Nat.odd h=true -> Turn l (m++rep X x) ->
    from_path m (h-1+x) false (f (vlevel false v) v).
Proof.
  intros l m x h v [V R0] H T. split; [apply f_valid,V|].
  pose proof (Turn_ok _ _ T) as U. rewrite pl_cat in U.
  eapply evstep_trans; [exact R0|]. rewrite <- DD_shift.
  apply positive_pass; [exact H|exact V| |exact U].
  unfold vlevel. destruct v; [contradiction|cbn [length];lia].
Qed.
Lemma from_zero : forall l m h a v, from_path l h true (a::v) ->
    Nat.odd h=true -> Turn l m ->
    from_path (m++Y) (a-1) false (Nat.iter (h+1) (f (length v)) (v++[4])).
Proof.
  intros l m h a v [V R0] H T. split.
  - apply (iter_invariant valid); [apply f_valid|apply valid_pad,V].
  - rewrite pl_cat. eapply evstep_trans; [exact R0|].
    apply zero_pass; [exact H|exact V|apply Turn_ok,T].
Qed.

Definition from_held (w:bits) (r:regs) :=
  from_path w (remH r) (flag r) (vec r).
Lemma from_one : forall i a b r s,
    strip_step i a b -> pulse_step i r s -> from_held a r -> from_held b s.
Proof.
  intros i a b r s P0 K J. destruct P0; inversion K; subst;
    unfold from_held in J |- *; cbn [remH flag vec] in J |- *.
  - eapply from_even; eassumption.
  - eapply from_pos; eassumption.
  - eapply from_zero; eassumption.
  - eapply from_fold; eassumption.
Qed.
End PathFrom.

Definition entry_prefix k := rep P k ++ X ++ Y ++ Y.
Definition entry_word k :=
  entry_prefix k ++ xr 2 ++ Y ++ xr 4 ++ pairsBody 2 [4;4;4;4] 12.
Definition common k := rep P k ++ X ++ Y ++ X ++ X ++ X ++ Zb.
Definition seek_entry q n :=
  match walk n (Cursor [] (repeat (rbit false) 160) true q) with
  | Some (Cursor l r true gF) =>
      if noRight r then Some (strip (rev' l)) else None
  | _ => None
  end.
Lemma seek_entry_ok : forall q n w, seek_entry q n = Some (map bit w) ->
    (tq q,tape0) ==> pl blank w {{F}}> blank.
Proof.
  intros q n w H. unfold seek_entry in H.
  destruct (walk n (Cursor [] (repeat (rbit false) 160) true q))
    as [[l r [] []]|] eqn:U; try discriminate.
  destruct (noRight r) eqn:V; [|discriminate]. injection H as K.
  pose proof (walk_ok _ unmarked blank _ _ U) as J.
  cbn [readCursor leftStack] in J.
  rewrite (noRight_blank unmarked (repeat (rbit false) 160) eq_refl),
          (noRight_blank _ _ V),left_render in J.
  rewrite <-(literal_word unmarked w),<-K,strip_ok.
  unfold rev'. rewrite <-rev_alt. exact J.
Qed.

Definition front0 k := entry_prefix k ++ Y.

Definition front1 k := rep P k ++ X ++ [false] ++ X ++ Zb.
Definition front2 k := rep P k ++ X ++ Y ++ Y ++ X ++ X ++ Zb.
Definition front3 k := rep P k ++ rep Zb 5.
Definition front4 k := rep P k ++ X ++ X ++ [false] ++ X ++ rep Zb 3.
Definition front5 k := rep P k ++ X ++ Y ++ Y ++ Y ++ X ++ X ++ X ++ [false].
Definition front6 k := rep P k ++ X ++ Y ++ X ++ X ++ Y ++ Y ++ [false].

Local Ltac verify_leaf :=
  intros [|[|[|[|k]]]] K0; try lia; apply (literal_turn 512); vm_compute; reflexivity.
Lemma front01 : forall k, 1<=k<=3 -> Turn (front0 k) ((front1 k) ++ xr 0).
Proof. verify_leaf. Qed.
Lemma front12 : forall k, 1<=k<=3 -> Turn (front1 k) ((front2 k) ++ xr 0).
Proof. verify_leaf. Qed.
Lemma front23 : forall k, 1<=k<=3 -> Turn ((front2 k)++W) ((front3 k) ++ xr 2).
Proof. verify_leaf. Qed.
Lemma front34 : forall k, 1<=k<=3 -> Turn (front3 k) ((front4 k) ++ xr 2).
Proof. verify_leaf. Qed.
Lemma front45 : forall k, 1<=k<=3 -> Turn (front4 k) ((front5 k) ++ xr 3).
Proof. verify_leaf. Qed.
Lemma front56 : forall k, 1<=k<=3 -> Turn (front5 k) ((front6 k) ++ xr 1).
Proof. verify_leaf. Qed.
Lemma front67 : forall k, 1<=k<=3 -> Turn (front6 k) ((common k) ++ xr 0).
Proof. verify_leaf. Qed.

Section Entries.
Variable k : nat.
Hypothesis K0 : 1<=k<=3.
Variable origin : config.
Hypothesis entry : origin ==> pl blank (entry_word k) {{F}}> blank.
Lemma blank_to_entry :
    origin ==> TT (pl (pl blank (entry_prefix k)) (xr 2 ++ Y)) 4 2 [4;4;4;4] 12.
Proof. pose proof entry as R0. unfold TT. unfold entry_word in R0. rewrite !pl_cat in R0 |- *. exact R0. Qed.

Theorem alt_initial_path : from_path origin (front0 k) 3 false after2.
Proof.
  split.
  - apply (iter_invariant valid); [apply f_valid|apply originalV_valid].
  - eapply evstep_trans; [exact blank_to_entry|].
    eapply evstep_trans.
    + apply eval_all; [lia|apply valid_input,valid_4444|exact good12].
    + unfold front0. rewrite (pl_cat (entry_prefix k) Y).
      exact (consume_XY 2 (positive_pass 2) (pl blank (entry_prefix k))
               2 3 originalV eq_refl originalV_valid originalV_len).
Qed.

Theorem alt_first_fold : from_path origin (front2 k) 0 true thirdV.
Proof.
  pose proof (from_pos origin _ _ 0 _ _ alt_initial_path eq_refl (front01 k K0)) as J.
  unfold vlevel in J. rewrite after2_len in J.
  exact (from_even origin _ _ 0 _ _ _ J ltac:(lia) eq_refl (front12 k K0)).
Qed.

(** Abstract over the vector before the first fold. No reduction of its
    entries, or even of their binary representations, is performed. *)
Lemma alt_enter_after_fold : forall w, length w=3 -> from_path origin (front2 k) 0 true w ->
    from_path origin (common k) (hd 0 w) false (f 3 (f 3 (tl w++[4;4]))).
Proof.
  intros [|a w] L H; [discriminate|]. cbn [hd tl].
  assert (K : good 2 a) by exact (proj1 (proj1 H)).
  destruct K as [Ea A]. cbn [length] in L.
  assert (N : w<>[]) by (intro C0;rewrite C0 in L;discriminate).
  pose proof (from_fold origin _ _ _ _ H N) as H2.
  pose proof (from_even origin _ _ 2 _ _ _ H2 ltac:(lia) Ea (front23 k K0)) as H3.
  replace (a-2+2) with a in H3 by lia.
  pose proof (from_even origin _ _ 2 _ _ _ H3 ltac:(lia) Ea (front34 k K0)) as H4.
  replace (a-2+2) with a in H4 by lia.
  pose proof (from_even origin _ _ 3 _ _ _ H4 ltac:(lia) Ea (front45 k K0)) as H5.
  replace (a-2+3) with (a+1) in H5 by lia.
  cbn [negb] in H5. rewrite <-app_assoc in H5.
  assert (O1 : Nat.odd (a+1)=true).
  { apply Nat.even_spec in Ea. destruct Ea as [e ->]. apply Nat.odd_spec. exists e. lia. }
  pose proof (from_pos origin _ _ 1 _ _ H5 O1 (front56 k K0)) as H6.
  replace (a+1-1+1) with (a+1) in H6 by lia.
  assert (J : vlevel false (w++[4;4])=3).
  { unfold vlevel. rewrite length_app. cbn [length]. lia. }
  change (from_path origin (front6 k) (a+1) false (f (vlevel false (w++[4;4])) (w++[4;4]))) in H6.
  rewrite J in H6.
  pose proof (from_pos origin _ _ 0 _ _ H6 O1 (front67 k K0)) as H7.
  unfold vlevel in H7. rewrite f_length in H7.
  replace (a+1-1+0) with a in H7 by lia. exact H7.
Qed.
Theorem alt_common_path : from_path origin (common k) commonA false commonV.
Proof. exact (alt_enter_after_fold thirdV thirdV_len alt_first_fold). Qed.

End Entries.

Definition Fblank : config := (F,tape0).
Definition Gblank : config := (G,tape0).
Lemma from_F : from_path Fblank (common 2) commonA false commonV.
Proof.
  apply alt_common_path; [lia|]. apply (seek_entry_ok gF 1912). vm_compute. reflexivity.
Qed.
Lemma from_G : from_path Gblank (common 1) commonA false commonV.
Proof.
  apply alt_common_path; [lia|]. apply (seek_entry_ok gG 1815). vm_compute. reflexivity.
Qed.
Print Assumptions from_F.
Print Assumptions from_G.
