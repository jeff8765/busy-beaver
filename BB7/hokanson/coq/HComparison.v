(** Direct comparison with the score expressions in BB7.KFun and BB7.KBound.
    No dependency on the Kropitz tape proofs. See HBridge for that link. *)
From BB7 Require KFun KBound.
From H7 Require Export HStatement.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition covered (f : nat->nat) (j : nat) :=
  forall x b, x+4<=b -> f x+4<=fin_fgh j b.

Lemma iter_covered : forall f j, covered f j ->
  forall n b, 4<=b -> Defs.iter n f 0+4<=Nat.iter n (fin_fgh j) b.
Proof.
  intros f j H n b B0. induction n.
  - exact B0.
  - rewrite iter_s. apply H. exact IHn.
Qed.
Lemma next_covered : forall f j, covered f j ->
   covered (fun x=>Defs.iter (x+2) f 0) (S j).
Proof.
  intros f j H x b B0. rewrite f_iter.
  pose proof (iter_covered f j H (x+2) b ltac:(lia)) as C0.
  pose proof (it_mono _ (steep_f j) (x+2) b b ltac:(lia) ltac:(lia)). lia.
Qed.
Lemma G_covered : forall k, covered (KFun.G k) (k+2).
Proof.
  induction k;intros x b B0.
  - rewrite KFun.G_0. apply (next_covered KFun.g0 1);[|exact B0].
    intros y d L. unfold KFun.g0. rewrite f1_double. lia.
  - rewrite KFun.G_S. exact (next_covered _ _ IHk x b B0).
Qed.
Lemma round_bound : forall k n b, 8<=b -> k+3<=b -> n+1<=b ->
  32*(Defs.iter n (KFun.G k) 0+4+b)<=omega b.
Proof.
  intros k n b B0 K N. set (x:=Nat.iter n (fin_fgh (k+2)) b).
  pose proof (iter_covered _ _ (G_covered k) n b ltac:(lia)) as R. fold x in R.
  pose proof (it_up _ (steep_f (k+2)) n b ltac:(lia)) as Y. fold x in Y.
  pose proof (f2_big (k+2) x ltac:(lia) ltac:(lia)) as Z.
  pose proof (it_mono _ (steep_f (k+2)) (S n) b b ltac:(lia) ltac:(lia)) as U.
  rewrite iter_s in U. fold x in U.
  pose proof (f_index (S (k+2)) b b ltac:(lia) ltac:(lia)) as I.
  rewrite f_iter in I. unfold omega. lia.
Qed.
Theorem k_short : forall x, 8<=x ->
    KFun.sigmaK1 < omega (omega (omega x)).
Proof.
  intros x L.
  pose proof (round_bound 1 2 x L ltac:(lia) ltac:(lia)) as U.
  change (32*(KFun.W0+4+x)<=omega x) in U.
  assert (A:KFun.A1+3<=omega x) by (unfold KFun.A1;lia).
  pose proof (round_bound KFun.A1 4 (omega x) ltac:(lia) A ltac:(lia)) as V.
  change (32*(KFun.W1+4+omega x)<=omega (omega x)) in V.
  assert (B0:KFun.A2+3<=omega (omega x)) by (unfold KFun.A2;lia).
  pose proof (round_bound KFun.A2 (KFun.W0+2) (omega (omega x))
                 ltac:(lia) B0 ltac:(lia)) as W.
  change (32*(KFun.Xh+4+omega (omega x))<=omega (omega (omega x))) in W.
  unfold KFun.sigmaK1. lia.
Qed.
Theorem k_vs_claimed : KFun.sigmaK1 < claimed.
Proof.
  apply k_short. pose proof (arrow_count 3 9 ltac:(lia)) as A0.
  change (9+1<=tower9) in A0. pose proof (arrow_count 5 tower9 ltac:(lia)) as A1.
  change (tower9+1<=seed) in A1. lia.
Qed.
Lemma k_omega : forall x, KBound.fin_fgh x x=omega x.
Proof. reflexivity. Qed.
Theorem c_vs_k : cscore + 1 < KFun.sigmaK1.
Proof.
  pose proof (short_upper 9 ltac:(lia)) as U.
  change (cscore<fin_fgh 15 50) in U.
  pose proof KBound.W0_ge as W.
  pose proof (diagonal_50 KFun.W0 15 ltac:(lia) ltac:(lia) ltac:(lia)).
  pose proof (omega_steep KFun.W0 ltac:(lia)).
  pose proof (omega_steep (omega KFun.W0) ltac:(lia)).
  pose proof KBound.fgh_bound as KB. rewrite !k_omega in KB. lia.
Qed.
Theorem standings :
   bscore<cscore /\ cscore<KFun.sigmaK1-1 /\
   KFun.sigmaK1<claimed /\ claimed<hscore.
Proof.
  split;[exact b_vs_c|]. split;[pose proof c_vs_k;lia|].
  split;[exact k_vs_claimed|exact h_lower].
Qed.
Print Assumptions standings.
