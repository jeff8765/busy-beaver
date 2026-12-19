(** The anchor accumulated before the large certificate starts.
    [tower n] is 2 tetrated to n, with tower 0 = 1. *)
From G12 Require Export GTwo.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition tower (n:nat) := Nat.iter n (Nat.pow 2) 1.
Definition seed := tower (tower 5).
Lemma tower_zero : tower 0 = 1.
Proof. reflexivity. Qed.
Lemma tower_s : forall n, tower (S n) = 2^tower n.
Proof. reflexivity. Qed.
Lemma tower3 : tower 3 = 16.
Proof. reflexivity. Qed.
Local Opaque tower.

Lemma pow_strict : forall x, x+1 <= 2^x.
Proof.
  induction x as [|x I]; [reflexivity|rewrite Nat.pow_succ_r'; lia].
Qed.
Lemma tower_inc : forall n, tower n + 1 <= tower (S n).
Proof. intros n. rewrite tower_s. apply pow_strict. Qed.
Lemma tower_lb : forall n, n+1 <= tower n.
Proof.
  induction n as [|n I]; [rewrite tower_zero;lia|pose proof (tower_inc n);lia].
Qed.
Lemma tower_mono : forall i j, i<=j -> tower i <= tower j.
Proof.
  intros i j H. induction H as [|j H I]; [lia|pose proof (tower_inc j);lia].
Qed.
Theorem seed_lb : 29 <= seed.
Proof.
  pose proof (Nat.pow_le_mono_r 2 5 (tower 3) ltac:(lia) ltac:(rewrite tower3;lia)) as K.
  rewrite <-(tower_s 3) in K. change (32 <= tower 4) in K.
  pose proof (tower_inc 4). pose proof (tower_lb (tower 5)). unfold seed. lia.
Qed.

Lemma pulse_over_tower : forall x n, tower n <= x ->
    16*tower (S n)+2 <= pulse x.
Proof.
  intros x n H. pose proof (Nat.pow_le_mono_r 2 (tower n) x ltac:(lia) H).
  pose proof (pow_strict x). rewrite tower_s. unfold pulse. lia.
Qed.
Lemma pulse4_eq : pulse 4=632.
Proof. reflexivity. Qed.
Lemma pulse_iter_zero : forall x, Nat.iter 0 pulse x = x.
Proof. reflexivity. Qed.
Local Opaque pulse Nat.iter f evalR.
Lemma three_pulses : 2*tower 5+2 <= Nat.iter 3 pulse 4.
Proof.
  rewrite !Nat.iter_succ,pulse_iter_zero.
  pose proof (pulse_over_tower (pulse 4) 3 ltac:(rewrite tower3,pulse4_eq;lia)).
  pose proof (pulse_over_tower (pulse (pulse 4)) 4 ltac:(lia)). lia.
Qed.
Lemma iter_ge_tower : forall n x, 1 <= x -> tower n <= Nat.iter n pulse x.
Proof.
  induction n as [|n I]; intros x H.
  - rewrite tower_zero,pulse_iter_zero. exact H.
  - rewrite Nat.iter_succ. pose proof (pulse_over_tower _ _ (I x H)). lia.
Qed.

Lemma lower_first : 2*tower 5 <= hd 0 (f 2 originalV).
Proof.
  assert (L:length originalV=2+1) by exact (evalR_length 2 [4;4;4;4] 12).
  assert (Q:second originalV = Nat.iter 3 pulse 4).
  { unfold originalV. rewrite (evalR_two [4;4;4;4] 2 eq_refl). reflexivity. }
  rewrite (f_head 2 originalV ltac:(lia) ltac:(lia)),Q. pose proof three_pulses. lia.
Qed.
Lemma finish_seed : forall w, valid w -> 2*tower 5 <= hd 0 w ->
    16*seed <= hd 0 (f 2 (f 2 w)).
Proof.
  intros w V H.
  assert (L : hd 0 w=hd 4 w) by (destruct w; [contradiction|reflexivity]).
  pose proof (valid_input w V) as G.
  pose proof (ginput_tl _ (ginput_tl _ G)) as [[_ X] _].
  destruct G as [[E _] _]. apply Nat.even_spec in E. destruct E as [k E].
  assert (K:tower 5<=k) by lia.
  rewrite (f_head 2 (f 2 w) ltac:(lia) ltac:(rewrite f_length;lia)).
  rewrite f_positive by lia. rewrite (evalR_two w k E). unfold second. cbn [hd tl].
  rewrite Nat.iter_succ.
  pose proof (iter_ge_tower k (hd 4 (tl (tl w))) ltac:(lia)) as T.
  pose proof (pulse_over_tower _ k T).
  pose proof (tower_mono (tower 5) (S k) ltac:(lia)).
  unfold seed. lia.
Qed.
Theorem seed_large : 16*seed <= commonA.
Proof.
  apply (finish_seed (f 2 originalV)); [|exact lower_first].
  apply f_valid,evalR_ready. repeat constructor.
Qed.
Print Assumptions seed_large.
