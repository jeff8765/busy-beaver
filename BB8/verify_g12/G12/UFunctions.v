(** Uniform finite bounds for calls to the vector recurrence. *)
From GCert Require Export Fgh Range.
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


Lemma several : forall j k n, 2<=n -> k<=n ->
    Nat.iter k (fin_fgh j) n<=fin_fgh (S j) n.
Proof. intros. rewrite f_iter. apply many_steps;lia. Qed.
Lemma any_iter : forall i j k n, 2<=n -> i<=j ->
    Nat.iter k (fin_fgh i) n<=Nat.iter k (fin_fgh j) n.
Proof.
  intros i j k n N Q. induction k;[rewrite !it0;lia|]. rewrite !its.
  pose proof (it_up _ (steep_f i) k n N).
  eapply Nat.le_trans;[apply f_index;[lia|exact Q]|apply f_mono;lia].
Qed.
Lemma first_iteration : forall j n k, 2<=n -> 1<=k ->
   fin_fgh j n<=Nat.iter k (fin_fgh j) n.
Proof. intros. change (Nat.iter 1 (fin_fgh j) n<=Nat.iter k (fin_fgh j) n). apply many_steps;lia. Qed.
Lemma two_iterations : forall j n, 2<=n ->
   fin_fgh j (fin_fgh j n)<=fin_fgh (S j) n.
Proof. intros. exact (several j 2 n H H). Qed.
Lemma same_bounds : forall j v m, 100<=m -> below m v ->
   below (fin_fgh (S (S j)) m) (f j v).
Proof.
  intros [|j] v m N V.
  - change (below (fin_fgh 2 m) [2*hd 0 v+6]).
    pose proof (below_hd4 m v ltac:(lia) V).
    pose proof (many_times 2 m ltac:(lia) ltac:(lia)).
    constructor;[destruct v;cbn [hd] in *;lia|constructor].
  - eapply below_cut;[apply two_iterations;lia|apply bound_all;[lia|assumption|assumption]].
Qed.
Lemma boot_bound :
   commonA<=fin_fgh 5 100 /\ below (fin_fgh 5 100) commonV /\ length commonV=4.
Proof.
  assert (H:below 100 [4;4;4;4]) by (repeat constructor).
  assert (T:below (Nat.iter 8 (fin_fgh 3) 100) thirdV).
  { exact (below_iter 2 (bound_all 2 ltac:(lia)) 4 _ 100 ltac:(lia) H). }
  pose proof (below_cut _ _ _ (several 3 8 100 ltac:(lia) ltac:(lia)) T) as L.
  pose proof (steep_f 4 100 ltac:(lia)) as V.
  split.
  - eapply Nat.le_trans;[|apply (f_index 4 5 100);lia].
    unfold commonA. pose proof (below_hd4 (fin_fgh 4 100) thirdV ltac:(lia) L).
    destruct thirdV;cbn [hd] in *;lia.
  - split;[|unfold commonV;rewrite f_length;reflexivity].
    assert (U:below (fin_fgh 4 100) (tl thirdV++[4;4])).
    { apply Forall_app. split;[apply below_tl;assumption|].
      constructor;[lia|]. constructor;[lia|constructor]. }
    pose proof (below_iter 3 (bound_all 3 ltac:(lia)) 2 _ (fin_fgh 4 100) ltac:(lia) U) as R.
    change (below (Nat.iter 4 (fin_fgh 4) (fin_fgh 4 100)) commonV) in R.
    rewrite <-itr in R. eapply below_cut;[|exact R]. apply several;lia.
Qed.
