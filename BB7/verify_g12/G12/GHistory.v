(** The first G fold occurs before any large regular call. The second
    exponent in commonV is retained by the following zero-tail reset.
    Build a separate budget for precisely this one new variable. *)
From G12 Require Export GReturn.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition gexp := hd 0 (tl commonV).
Definition ghistory : history :=
  fun i x => initialH i x \/ (i=1 /\ x=gexp).

Lemma pulse_margin : forall x, 9<=x -> margin 100<=pulse x.
Proof.
  intros x H. pose proof (Nat.pow_le_mono_r 2 9 x ltac:(lia) H) as P0.
  change (512<=2^x) in P0. pose proof depth_bounds. unfold margin,pulse. lia.
Qed.
Local Opaque f evalR Nat.iter pulse.
Lemma tail_margin : forall w, valid w -> length w=3 ->
    margin 100<=hd 4 (f 3 (tl (f 2 w)++[4;4])).
Proof.
  intros w V L0. destruct (valid_input _ V) as [[E0 W0] _].
  apply Nat.even_spec in E0. destruct E0 as [k K].
  assert (U : tl (tl (tl w))=[]) by
    (destruct w as [|a [|b [|c [|d w]]]]; try discriminate;reflexivity).
  rewrite (f_positive 2), (evalR_two w k K), U by lia.
  rewrite (f_positive 3),evalR_succ by lia.
  change (margin 100<=Nat.iter (S k) pulse 2+2-2).
  rewrite Nat.add_sub. destruct k as [|k]; [lia|].
  rewrite !Nat.iter_succ. apply pulse_margin.
  pose proof (pulse_iters k 2 ltac:(lia)).
  pose proof (pulse_grow (Nat.iter k pulse 2) ltac:(lia)). lia.
Qed.
Lemma gexp_low : big 3 (margin 100)<=gexp.
Proof.
  destruct prep_ok as [_ V].
  pose proof (big_tail 3 ltac:(lia) _ (valid_ok2 _ (f_valid 3 _ V))) as G0.
  assert (N:tl commonV<>[]).
  { pose proof common_length. destruct commonV as [|a [|b v]]; [| |discriminate];
    cbn [length] in *; lia. }
  pose proof (above_hd _ _ N G0) as Y.
  assert (A:margin 100<=hd 4 (f 3 (tl thirdV++[4;4]))).
  { apply (tail_margin after2).
    - apply (iter_invariant valid); [apply f_valid|exact originalV_valid].
    - exact after2_len. }
  pose proof (big_inc 3 ltac:(lia) (margin 100) _ ltac:(pose proof (margin_lb 100);lia) A).
  unfold gexp. lia.
Qed.
Lemma gexp_high : gexp<=big 4 100.
Proof. exact (second_cap _ _ (proj2 common_upper)). Qed.
Lemma commonA_small : commonA<=top 2 100.
Proof.
  assert (T:below 12 [4;4;4;4]) by repeat constructor.
  assert (U:below (Nat.iter 8 (big 2) 12) thirdV).
  { exact (ceiling_iter 2 ltac:(lia) (cap 2 ltac:(lia)) 4 _ 12 ltac:(lia) T). }
  assert (V:commonA<=Nat.iter 8 (big 2) 12).
  { unfold commonA. destruct thirdV; [apply Nat.le_0_l|inversion U;assumption]. }
  eapply Nat.le_trans; [exact V|].
  change (Nat.iter 8 (big 2) 12<=Nat.iter (8+92) (big 2) 6).
  rewrite itplus. apply iter_both; [apply big_grows;lia|apply big_inc;lia|lia| |lia].
  pose proof (it6 _ (big_grows 2 ltac:(lia)) 92). lia.
Qed.
Lemma gexp_separation : gap commonA<=gexp.
Proof.
  eapply Nat.le_trans; [exact (gap_inc _ _ commonA_small)|].
  eapply Nat.le_trans; [exact (up_gap 2 3 100 ltac:(lia) ltac:(lia))|exact gexp_low].
Qed.

Local Opaque commonV commonA.
Lemma g_budget : budget ghistory 4 100 1.
Proof.
  assert (G0:gexp<=top 4 100) by
    (unfold gexp;exact (second_cap _ _ (proj2 initial_upper))).
  constructor; [lia|lia| | | |].
  - unfold ordered,ghistory,initialH.
    intros i x j y [[-> ->]|[-> ->]] [[-> ->]|[-> ->]] H; try lia.
    exact gexp_separation.
  - intros i x [[-> _]|[-> _]]; lia.
  - intros i x [[_ ->]|[_ ->]]; [exact (proj1 initial_upper)|exact G0].
  - intros i x [[_ ->]|[-> _]] H; [|lia].
    eapply Nat.le_trans; [exact gexp_separation|].
    eapply Nat.le_trans; [exact gexp_high|].
    apply big_inc;[lia|lia|pose proof (margin_lb 100);lia].
Qed.
Lemma sub_g : sub initialH ghistory.
Proof. intros i x H. now left. Qed.
Local Transparent commonV gexp.
Lemma g_raised : raised ghistory 1 3 4 gexp.
Proof.
  constructor.
  - right. split; reflexivity.
  - lia.
  - pose proof gexp_separation. pose proof (gap_large commonA). split; lia.
  - exact (GResidue.second_residue 3 (f 3 (tl thirdV++[4;4])) ltac:(lia)
             (f_valid 3 _ (proj2 prep_ok)) (f_length 3 _)).
Qed.
Definition gpad n := commonV++repeat 4 (S n).
Lemma gpad_frame : forall n, frame ghistory 4 100 1 3 (gpad n).
Proof.
  intros n. assert (I:frame ghistory 4 100 1 3 commonV).
  { constructor; [exact g_budget|exact (flower initial_frame)|
        exact (fupper initial_frame)|exact common_valid]. }
  unfold gpad. generalize (S n). intro k. induction k as [|k J].
  - rewrite app_nil_r. exact I.
  - cbn [repeat]. rewrite repeat_cons,app_assoc. apply frame_push,J.
Qed.
Print Assumptions g_raised.
