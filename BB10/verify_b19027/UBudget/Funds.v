(** Two scales for a stretch of the certified path.  The left-hand
    counters and the vector length can remain small while vector entries
    increase through many applications at a bounded level. *)
From UCeiling Require Export Pairs.
From G12 Require Export GCounter.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque f evalR big fin_fgh omega Nat.iter Nat.pow.

Definition batchBound := 2^26.
Lemma batchMin : 100 <= batchBound.
Proof.
  eapply Nat.le_trans with (m:=2^7).
  - change (100<=128). lia.
  - unfold batchBound. apply Nat.pow_le_mono_r; lia.
Qed.
Global Opaque batchBound.

Lemma up_f k m x : 2<=x -> x<=Nat.iter m (fin_fgh k) x.
Proof. intro X. pose proof (it_up _ (steep_f k) m x X). lia. Qed.

Lemma grow_f k x : 2<=x -> x<=fin_fgh k x.
Proof. intro X. pose proof (steep_f k _ X). lia. Qed.

Lemma pay_all k m x : 2<=x -> m<=x ->
  Nat.iter m (fin_fgh k) x<=fin_fgh (S k) x.
Proof. intros X M. rewrite f_iter. apply many_steps; assumption. Qed.

Lemma pad_f k l x : 2<=x -> k<=l -> fin_fgh k x<=fin_fgh l x.
Proof. apply f_index. Qed.

Lemma exp_margin n : 8<=n -> 16*n<=2^n.
Proof.
  intros H. induction H.
  - change (128<=256). lia.
  - rewrite Nat.pow_succ_r by lia. lia.
Qed.
Lemma square_budget n : 100<=n -> 16*n*n<=fin_fgh 2 n.
Proof.
  intro H. rewrite f2_pow, (Nat.mul_comm n (2^n)). apply Nat.mul_le_mono_r.
  apply exp_margin. lia.
Qed.

(** The previous upper estimate for f_j assumed positive level. *)
Lemma all_levels j v x : 100<=x -> below x v ->
  below (fin_fgh (S j) (fin_fgh (S j) x)) (f j v).
Proof.
  intros H V. destruct j as [|j].
  - rewrite !f1_double. change (below (2*(2*x)) [2*hd 0 v+6]).
    constructor; [destruct v as [|a t];cbn [hd];[lia|inversion V;lia]|constructor].
  - apply bound_all;[lia|assumption|assumption].
Qed.

Lemma repeats_f j n v x : 100<=x -> below x v ->
  below (Nat.iter (2*n) (fin_fgh (S j)) x) (Nat.iter n (f j) v).
Proof.
  intros X V. induction n.
  - rewrite !it0. exact V.
  - replace (2*S n) with (S (S (2*n))) by lia.
    rewrite !its. apply all_levels;[|assumption].
    pose proof (up_f (S j) (2*n) x ltac:(lia)). lia.
Qed.

Definition stepF J := S (S (S J)).
Definition planF J := S (stepF J).
Definition groupF J := S (planF J).
Definition ceiling b := fin_fgh 3 b.

Lemma run_level J j n v x : j<=J -> 100<=x -> n<=x+1 -> below x v ->
  below (fin_fgh (stepF J) x) (Nat.iter n (f j) v).
Proof.
  intros L X N V. eapply below_cut;[|exact (repeats_f j n v x X V)].
  pose proof (many_times (S (S j)) x ltac:(lia) ltac:(lia)) as G.
  eapply Nat.le_trans with (m:=fin_fgh (S (S j)) (fin_fgh (S (S j)) x)).
  - rewrite f_iter at 1.
    change (Nat.iter (2*n) (fin_fgh (S j)) x <=
      Nat.iter (fin_fgh (S (S j)) x) (fin_fgh (S j))
        (Nat.iter x (fin_fgh (S j)) x)).
    rewrite <-itplus. apply many_steps;lia.
  - eapply Nat.le_trans with (m:=fin_fgh (S (S (S j))) x).
    + rewrite (f_iter (S (S j)) x).
      pose proof (pay_all (S (S j)) 2 x ltac:(lia) ltac:(lia)) as A.
      rewrite (f_iter (S (S j)) x) in A. exact A.
    + apply f_index; unfold stepF;lia.
Qed.

Lemma reserve_four r x : 4<=r -> r<x ->
  fin_fgh 4 (fin_fgh r x)<=omega x.
Proof.
  intros R L. pose proof (steep_f r x ltac:(lia)).
  eapply Nat.le_trans;[apply (f_index 4 r);lia|].
  eapply Nat.le_trans with (m:=fin_fgh (S r) x).
  - exact (pay_all r 2 x ltac:(lia) ltac:(lia)).
  - change (fin_fgh (S r) x<=fin_fgh x x). apply f_index;lia.
Qed.
Lemma fit_ceiling b x : 100<=b -> fin_fgh 4 b<=x ->
  4<=groupF (ceiling b)<x.
Proof.
  intros B X. pose proof (it_mono _ (steep_f 3) 1 b b ltac:(lia) ltac:(lia)) as D.
  change (fin_fgh 3 b+(b-1)<=fin_fgh 4 b) in D.
  unfold groupF,planF,stepF,ceiling. lia.
Qed.
Print Assumptions run_level.
Print Assumptions fit_ceiling.
