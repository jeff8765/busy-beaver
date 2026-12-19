(** The one- and two-pair evaluators admit explicit formulas. Only
    [pulse] iterates in these formulas need modular arithmetic. *)
From G12 Require Export GAdmissible.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition pulse x := 40*2^x-8.
Definition second (w:list nat) := hd 0 (tl w).
Lemma empty_iters : forall n x,
    Nat.iter n emptyF [x] = [(x+6)*2^n-6].
Proof.
  induction n as [|n I]; intros x.
  - rewrite Nat.pow_0_r. change ([x] = [(x+6)*1-6]). f_equal. lia.
  - rewrite Nat.iter_succ,I,Nat.pow_succ_r'. unfold emptyF. cbn [hd].
    f_equal. pose proof (Nat.pow_nonzero 2 n ltac:(lia)). nia.
Qed.
Lemma evalR_one : forall w, evalR 1 w 12 =
    [hd 4 (tl w)-2;pulse (hd 4 w)+2].
Proof.
  intros w. rewrite evalR_succ.
  change (Nat.iter (hd 4 w+1) (f 0) (evalR 0 (tl (tl w)) 12))
    with (Nat.iter (hd 4 w+1) emptyF [14]).
  rewrite empty_iters,Nat.add_1_r,Nat.pow_succ_r'.
  unfold pulse. f_equal. f_equal. pose proof (Nat.pow_nonzero 2 (hd 4 w) ltac:(lia)). lia.
Qed.
Lemma one_pair : forall x y,
    f 1 [x;y+2] = [y;pulse x+2].
Proof.
  intros x y. unfold f. rewrite evalR_one. cbn [hd tl]. rewrite Nat.add_sub. reflexivity.
Qed.
Lemma one_pairs : forall k x y, Nat.iter (2*k) (f 1) [x;y+2] =
    [Nat.iter k pulse x;Nat.iter k pulse y+2].
Proof.
  induction k as [|k I]; intros x y; [reflexivity|].
  replace (2*S k) with (S (S (2*k))) by lia.
  rewrite !Nat.iter_succ,I,!one_pair. reflexivity.
Qed.
Lemma evalR_two : forall w k, hd 4 w=2*k ->
    evalR 2 w 12 =
    [hd 4 (tl w)-2;
     Nat.iter (S k) pulse (hd 4 (tl (tl w)));
     Nat.iter (S k) pulse (hd 4 (tl (tl (tl w)))-2)+2].
Proof.
  intros w k H. rewrite evalR_succ,H,evalR_one,Nat.add_1_r,Nat.iter_succ,one_pairs,one_pair.
  rewrite <-Nat.iter_succ_r. reflexivity.
Qed.

Lemma pulse_grow : forall x, 2<=x -> x+100<=pulse x /\ 152<=pulse x.
Proof.
  intros x X. assert (H : x+2<=2^x).
  { induction X as [|x X I]; [cbn;lia|rewrite Nat.pow_succ_r';lia]. }
  unfold pulse. lia.
Qed.
Lemma pulse_iters : forall n x, 2<=x -> x+100*n<=Nat.iter n pulse x.
Proof.
  induction n as [|n I]; intros x H.
  - cbn. lia.
  - specialize (I x H). rewrite Nat.iter_succ.
    pose proof (pulse_grow (Nat.iter n pulse x) ltac:(lia)). lia.
Qed.
Lemma two_large : forall w, ginput w -> 294<=second (evalR 2 w 12).
Proof.
  intros w H. pose proof (ginput_tl _ (ginput_tl _ H)) as [[_ K] _].
  destruct H as [[E U0] _]. apply Nat.even_spec in E. destruct E as [k E].
  rewrite (evalR_two w k E). unfold second. cbn [hd tl].
  rewrite Nat.iter_succ. pose proof (pulse_iters k _ K).
  pose proof (Nat.pow_le_mono_r 2 6 (Nat.iter k pulse (hd 4 (tl (tl w))))
      ltac:(lia) ltac:(destruct k;[cbn in E;lia|lia])) as Big.
  replace (2^6) with 64 in Big by reflexivity. unfold pulse at 1. lia.
Qed.

Lemma f_positive : forall j w, 0<j -> f j w = evalR j w 12.
Proof. intros [|j] w J; [lia|reflexivity]. Qed.
Lemma f_head : forall j w, 0<j -> 2<=length w ->
    hd 0 (f j w) = second w-2.
Proof.
  intros [|j] [|a [|b w]] H L; try (cbn [length] in L;lia); reflexivity.
Qed.
Lemma evalR_ready : forall j w, ginput w -> valid (evalR j w 12).
Proof.
  intros j w H. pose proof (evalR_margin j w 12 H good12) as V.
  eapply gmarg_valid; [| |exact V];lia.
Qed.
Lemma iter_f_valid : forall j n w, valid w -> valid (Nat.iter n (f j) w).
Proof. intros j. apply (iter_invariant valid),f_valid. Qed.
Lemma iter_f_length : forall j n w, length w=j+1 -> length (Nat.iter n (f j) w)=j+1.
Proof.
  intros j. apply (iter_invariant (fun w=>length w=j+1)). intros. apply f_length.
Qed.
Lemma high_two_input : forall w n, ginput w -> 0<n ->
    292<=hd 0 (Nat.iter n (f 2) (evalR 2 w 12)).
Proof.
  intros w [|n] W N; [lia|]. rewrite Nat.iter_succ.
  assert (L : length (Nat.iter n (f 2) (evalR 2 w 12))=2+1).
  { apply iter_f_length,evalR_length. }
  rewrite f_head by lia.
  assert (H : 294<=second (Nat.iter n (f 2) (evalR 2 w 12))).
  { destruct n as [|n]; [apply two_large,W|].
    rewrite Nat.iter_succ,f_positive by lia. apply two_large.
    apply valid_input,iter_f_valid,evalR_ready,W. }
  lia.
Qed.
Lemma second_nested : forall w, ginput w -> 284<=hd 0 w ->
    exists x, 2<=x /\ second (f 2 w) = pulse (Nat.iter 142 pulse x).
Proof.
  intros w H X. pose proof (ginput_tl _ (ginput_tl _ H)) as [[_ K] _].
  assert (U : hd 0 w=hd 4 w) by (destruct w; [cbn [hd] in X;lia|reflexivity]).
  destruct H as [[E U0] _]. apply Nat.even_spec in E. destruct E as [k E].
  exists (Nat.iter (k-142) pulse (hd 4 (tl (tl w)))).
  split.
  - pose proof (pulse_iters (k-142) _ K). lia.
  - rewrite f_positive by lia. rewrite (evalR_two w k E).
    unfold second. cbn [hd tl]. rewrite Nat.iter_succ,<-Nat.iter_add.
    replace (142+(k-142)) with k by lia. reflexivity.
Qed.
