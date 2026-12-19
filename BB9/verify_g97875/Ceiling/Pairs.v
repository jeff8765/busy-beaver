(** Finite-level upper estimate for the same counter, before any of
    the unbounded diagonal rounds.  No run-time estimate is used. *)
From G12 Require Export GAdmissible.
From GCert Require Export Range Fgh.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Local Opaque f evalR Nat.iter big fin_fgh.

Lemma many_times : forall j n, 2<=j -> 4<=n -> 16*n<=fin_fgh j n.
Proof.
  intros j n J N. eapply Nat.le_trans;[|apply (f_index 2);lia].
  rewrite f2_pow,Nat.mul_comm. apply Nat.mul_le_mono_l.
  apply (Nat.pow_le_mono_r 2 4 n);lia.
Qed.

Lemma many_steps : forall j x n m, 2<=x -> n<=m ->
    Nat.iter n (fin_fgh j) x<=Nat.iter m (fin_fgh j) x.
Proof.
  intros j x n m X U. pose proof (it_mono _ (steep_f j) n m x X U). lia.
Qed.

Lemma finite_two : forall j n, 2<=j -> 100<=n ->
    Nat.iter (2*(n+2)) (fin_fgh j) n <= fin_fgh (S j) (fin_fgh (S j) n).
Proof.
  intros j n J N. pose proof (many_times (S j) n ltac:(lia) ltac:(lia)).
  rewrite f_iter at 1.
  change (Nat.iter (2*(n+2)) (fin_fgh j) n <=
    Nat.iter (fin_fgh (S j) n) (fin_fgh j) (Nat.iter n (fin_fgh j) n)).
  rewrite <-itplus. apply many_steps;lia.
Qed.

Definition bound_two j := forall v m, 100<=m -> below m v ->
    below (fin_fgh (S j) (fin_fgh (S j) m)) (f j v).

Lemma level_one_two : bound_two 1.
Proof.
  intros v m M V. rewrite fpos by lia. rewrite eval_one,big1.
  pose proof (below_hd4 m _ ltac:(lia) V) as H.
  pose proof (below_hd4 m _ ltac:(lia) (below_tl _ _ V)) as T.
  eapply below_cut;[apply Nat.lt_le_incl,steep_f;
    pose proof (steep_f 2 m ltac:(lia));lia|].
  pose proof (steep_f 2 m ltac:(lia)) as D.
  constructor; [lia|]. constructor;[|constructor].
  rewrite f2_pow.
  pose proof (Nat.pow_nonzero 2 (hd 4 v) ltac:(lia)).
  pose proof (Nat.pow_le_mono_r 2 (hd 4 v) m ltac:(lia) H).
  nia.
Qed.

Lemma below_iter : forall j, bound_two j -> forall n v m,
    100<=m -> below m v ->
    below (Nat.iter (2*n) (fin_fgh (S j)) m) (Nat.iter n (f j) v).
Proof.
  intros j B n. induction n;intros v m M V.
  - rewrite it0. exact V.
  - replace (2*S n) with (S (S (2*n))) by lia.
    rewrite !its. apply B;[|apply IHn;assumption].
    pose proof (it_up _ (steep_f (S j)) (2*n) m ltac:(lia));lia.
Qed.

Lemma one_budget : forall j, 1<=j -> bound_two j -> forall v m h,
    100<=m -> below m v -> hd 4 v<=h ->
    below (Nat.iter (2*(h+2)) (fin_fgh (S j)) m) (f (S j) v).
Proof.
  intros j J B v m h M V H. rewrite fpos by lia. rewrite evalR_succ.
  constructor.
  - pose proof (below_hd4 m _ ltac:(lia) (below_tl _ _ V)).
    pose proof (it_up _ (steep_f (S j)) (2*(h+2)) m ltac:(lia)). lia.
  - rewrite <-fpos by lia.
    change (below (Nat.iter (2*(h+2)) (fin_fgh (S j)) m)
        (Nat.iter (hd 4 v+1) (f j) (f j (tl (tl v))))).
    rewrite <-itr. eapply below_cut;[|apply (below_iter j B _ _ m);[exact M|apply below_tl,below_tl,V]].
    apply many_steps;lia.
Qed.

Lemma bound_all : forall j, 1<=j -> bound_two j.
Proof.
  intros j J. induction J;[apply level_one_two|].
  intros v n N V. eapply below_cut;[apply finite_two;lia|].
  apply one_budget;[exact J|exact IHJ|exact N|exact V|apply below_hd4;[lia|exact V]].
Qed.
