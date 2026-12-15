(** Finite-level upper estimate for the same counter, before any of
    the unbounded diagonal rounds.  No run-time estimate is used. *)
From G12 Require Export ZBracket.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Local Opaque f evalR Nat.iter big fin_fgh pulse.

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

Lemma level_budget : forall j v m h, 2<=j -> 100<=m -> below m v -> hd 4 v<=h ->
    below (Nat.iter (2*(h+2)) (fin_fgh j) m) (f j v).
Proof.
  intros [|j] v m h J;[lia|]. apply one_budget;[lia|apply bound_all;lia].
Qed.

Lemma head_bounded : forall j v m, 1<=j -> 4<=m -> below m v -> hd 4 (f j v)<=m.
Proof.
  intros j v m J M V. rewrite fpos by lia.
  destruct j;[lia|]. rewrite evalR_succ. cbn [hd].
  pose proof (below_hd4 _ _ M (below_tl _ _ V));lia.
Qed.

Lemma eighth : forall n, 8*(n/8)<=n /\ n<=8*(n/8)+7.
Proof.
  intro n. pose proof (Nat.div_mod n 8 ltac:(lia)).
  pose proof (Nat.mod_upper_bound n 8 ltac:(lia)). lia.
Qed.

Lemma spare_step : forall j n k, 2<=j -> 800<=n -> k<n ->
    Nat.iter k (fin_fgh j) n <= fin_fgh (S j) n / 8.
Proof.
  intros j n k J N K. rewrite f_iter.
  pose proof (many_steps j n (S k) n ltac:(lia) K) as B. rewrite its in B.
  pose proof (it_up _ (steep_f j) k n ltac:(lia)).
  pose proof (many_times j (Nat.iter k (fin_fgh j) n) J ltac:(lia)).
  pose proof (eighth (Nat.iter n (fin_fgh j) n)). lia.
Qed.

Lemma pair_budget : forall j n v, 2<=j -> 800<=n -> below (n/8) v ->
    below (fin_fgh (S j) n/8) (f j (f j v)).
Proof.
  intros j n v J N V. pose proof (eighth n).
  pose proof (level_budget j v (n/8) (n/8) J ltac:(lia) V
    (below_hd4 (n/8) _ ltac:(lia) V)) as K.
  pose proof (it_up _ (steep_f j) (2*(n/8+2)) (n/8) ltac:(lia)).
  eapply below_cut;[|apply (level_budget j _ (Nat.iter (2*(n/8+2)) (fin_fgh j) (n/8)) (n/8) J ltac:(lia) K
                          (head_bounded j v (n/8) ltac:(lia) ltac:(lia) V))].
  - rewrite <-itplus.
    eapply Nat.le_trans;[apply (it_base _ (steep_f j) (f_mono j) _ _ n);lia|].
    apply spare_step;lia.
Qed.

Lemma single_budget : forall j n v, 2<=j -> 800<=n ->
    hd 4 v<=n/8 -> below (fin_fgh j n) v ->
    below (fin_fgh (S j) n/8) (f j v).
Proof.
  intros j n v J N H V. pose proof (eighth n).
  pose proof (steep_f j n ltac:(lia)).
  eapply below_cut;[|apply (level_budget j v (fin_fgh j n) (n/8) J ltac:(lia) V H)].
  rewrite <-itr. apply spare_step;lia.
Qed.


Local Transparent pulse.
Lemma at_second : forall n x, x<=4 ->
   8*(Nat.iter (S (S n)) pulse x+2)+1000 <= Nat.iter (S (S n)) (fin_fgh 2) 8.
Proof.
  assert (L : forall a b, a<=b -> 1000<=b -> 8*(pulse a+2)+1000<=fin_fgh 2 b).
  { intros a b A B. rewrite f2_pow. unfold pulse.
    pose proof (Nat.pow_le_mono_r 2 a b ltac:(lia) A).
    pose proof (Nat.pow_le_mono_r 2 2 b ltac:(lia) ltac:(lia)).
    change (2^2) with 4 in *. nia. }
  induction n;intros x X.
  - rewrite !its,!it0. apply L.
    + rewrite f2_pow. unfold pulse.
      pose proof (Nat.pow_le_mono_r 2 x 4 ltac:(lia) X).
      change (2^4) with 16 in *. change (2^8) with 256. lia.
    + rewrite f2_pow. change (2^8) with 256. lia.
  - rewrite (its pulse), (its (fin_fgh 2)). specialize (IHn x X). apply L;lia.
Qed.
Local Opaque pulse.

Lemma initial_cap : 800<=fin_fgh 3 8 /\ below (fin_fgh 3 8/8) initial.
Proof.
  unfold initial. rewrite (evalR_two [14;4;4;4] 7 eq_refl). cbn [hd tl].
  change (4-2) with 2. pose proof (at_second 6 2 ltac:(lia)) as X.
  pose proof (at_second 6 4 ltac:(lia)) as Y.
  rewrite f_iter. pose proof (eighth (Nat.iter 8 (fin_fgh 2) 8)).
  split;[lia|]. constructor;[lia|]. constructor;[lia|]. constructor;[lia|constructor].
Qed.

Lemma half_swell : forall j n v, 1<=j -> 800<=n -> below (n/8) v ->
    hd 4 (f (S j) v) <= n/8 /\ below (fin_fgh (S (S j)) n / 8) (f (S j) v).
Proof.
  intros j n v J N V. pose proof (eighth n).
  split;[apply head_bounded;[lia|lia|exact V]|].
  apply single_budget;[lia|exact N|apply below_hd4;[lia|exact V]|].
  eapply below_cut;[|exact V]. pose proof (steep_f (S j) n ltac:(lia)). lia.
Qed.

Lemma two_then_three : forall j n v, 2<=j -> 800<=n -> below (n/8) v ->
    below (fin_fgh (S (S j)) n/8) (swell j (f j v)).
Proof.
  intros j n v J N V. destruct j;[lia|].
  destruct (half_swell j n v ltac:(lia) N V) as [H B].
  unfold swell. replace (S j+1) with (S (S j)) by lia. unfold below at 1. apply Forall_app. split.
  - apply single_budget;[lia|exact N| |].
    + pose proof (f_length (S j) v) as Len.
      destruct (f (S j) v);[cbn in Len;lia|exact H].
    + apply Forall_app. split.
      * eapply below_cut;[|exact B]. pose proof (eighth (fin_fgh (S (S j)) n));lia.
      * constructor;[pose proof (steep_f (S (S j)) n ltac:(lia));lia|constructor].
  - pose proof (eighth (fin_fgh (S (S (S j))) n)).
    pose proof (steep_f (S (S (S j))) n ltac:(lia)).
    constructor;[lia|]. constructor;[lia|constructor].
Qed.

Lemma prep_high_cap : forall j n v, 2<=j -> 800<=n -> below (n/8) v ->
    below (fin_fgh (S (S (S j))) n/8) (f (S (S j)) (swell (j-1) v)).
Proof.
  intros j n v J N V.
  unfold swell. replace (j-1+1) with j by lia.
  pose proof (eighth n) as E.
  assert (B:below (n/8) (v++[4])).
  { apply Forall_app;split;[exact V|constructor;[lia|constructor]]. }
  destruct j;[lia|].
  destruct (half_swell j n _ ltac:(lia) N B) as [H A].
  apply single_budget;[lia|exact N| |].
  - pose proof (f_length (S j) (v++[4])) as Len.
    destruct (f (S j) (v++[4]));[cbn in Len;lia|exact H].
  - apply Forall_app;split.
    + eapply below_cut;[|exact A].
      pose proof (eighth (fin_fgh (S (S j)) n)).
      pose proof (f_index (S (S j)) (S (S (S j))) n ltac:(lia) ltac:(lia));lia.
    + pose proof (steep_f (S (S (S j))) n ltac:(lia)).
      constructor;[lia|]. constructor;[lia|constructor].
Qed.


Lemma scale_arg : forall j n, 800<=n -> 800<=fin_fgh j n.
Proof. intros. pose proof (steep_f j n ltac:(lia));lia. Qed.

Theorem rounds_high : rounds<scale 8.
Proof.
  destruct initial_cap as [C0 V0].
  pose proof (pair_budget 2 _ _ ltac:(lia) C0 V0) as V1.
  pose proof (scale_arg 3 _ C0) as C1.
  pose proof (two_then_three 2 _ _ ltac:(lia) C1 V1) as V2.
  pose proof (scale_arg 4 _ C1) as C2.
  pose proof (pair_budget 5 _ _ ltac:(lia) C2 V2) as V3.
  pose proof (scale_arg 6 _ C2) as C3.
  pose proof (pair_budget 5 _ _ ltac:(lia) C3 V3) as V4.
  pose proof (scale_arg 6 _ C3) as C4.
  pose proof (prep_high_cap 6 _ _ ltac:(lia) C4 V4) as V5.
  pose proof (scale_arg 9 _ C4) as C5.
  pose proof (pair_budget 8 _ _ ltac:(lia) C5 V5) as V6.
  pose proof (scale_arg 9 _ C5) as C6.
  change (800<=scale 8) in C6.
  pose proof (eighth (scale 8)) as E.
  pose proof (head_bounded 8 _ (scale 8/8) ltac:(lia) ltac:(lia) V6) as H.
  assert (A:valid (pump 5 (pump 2 loaded))).
  { apply four_valid,swell_valid,four_valid,swell_valid. exact (proj1 enter_cycle). }
  change (hd 4 (pump 5 (pump 2 loaded))<=scale 8/8) in H.
  rewrite (hd4 _ A) in H. fold source in H. pose proof source_split. lia.
Qed.

Theorem countdown_scale : scale 7<rounds<scale 8 /\
   exists time score, run_Z champion time score /\
      diagonal (scale 7) < diagonal rounds /\ diagonal rounds < score /\ score < time.
Proof.
  split;[split;[apply rounds_low|apply rounds_high]|].
  destruct exact_rounds_Z as [n [c [R [V [W _]]]]].
  exists n,c. split;[exact R|]. split;[|lia].
  unfold diagonal.
  pose proof (scale_floor 7 ltac:(lia)).
  pose proof rounds_low.
  pose proof (it_base _ omega_steep omega_mono (scale 7) (scale 7) rounds ltac:(lia) ltac:(lia)).
  pose proof (it_mono _ omega_steep (scale 7) rounds rounds ltac:(lia) ltac:(lia)). lia.
Qed.
Print scale.
Check countdown_scale.
Print Assumptions countdown_scale.


(** Simpler corollaries of the two adjacent input bounds. *)
Lemma inner_low : 100 <= fin_fgh 6 (fin_fgh 6 (fin_fgh 4 (fin_fgh 3 (fin_fgh 3 7)))).
Proof.
  pose proof (many_times 3 7 ltac:(lia) ltac:(lia)).
  pose proof (steep_f 3 (fin_fgh 3 7) ltac:(lia)).
  pose proof (steep_f 4 (fin_fgh 3 (fin_fgh 3 7)) ltac:(lia)).
  pose proof (steep_f 6 (fin_fgh 4 (fin_fgh 3 (fin_fgh 3 7))) ltac:(lia)).
  pose proof (steep_f 6 (fin_fgh 6 (fin_fgh 4 (fin_fgh 3 (fin_fgh 3 7)))) ltac:(lia)). lia.
Qed.
Lemma compact_floor : fin_fgh 9 (fin_fgh 9 100)<=scale 7.
Proof.
  unfold scale. apply f_mono;[pose proof (steep_f 9 100 ltac:(lia));lia|].
  apply f_mono;[lia|apply inner_low].
Qed.

Lemma push_step : forall j x y, j<=6 -> 2<=x -> x<=y ->
    fin_fgh j x <= fin_fgh 6 y.
Proof.
  intros. eapply Nat.le_trans;[apply (f_index j 6);lia|apply f_mono;lia].
Qed.
Lemma inner_high : fin_fgh 6 (fin_fgh 6 (fin_fgh 4 (fin_fgh 3 (fin_fgh 3 8))))
   <= fin_fgh 9 3.
Proof.
  pose proof (f_index 2 8 3 ltac:(lia) ltac:(lia)) as I.
  rewrite f2_pow in I. change (24<=fin_fgh 8 3) in I.
  pose proof (steep_f 3 8 ltac:(lia)).
  pose proof (steep_f 3 (fin_fgh 3 8) ltac:(lia)).
  pose proof (steep_f 4 (fin_fgh 3 (fin_fgh 3 8)) ltac:(lia)).
  pose proof (steep_f 6 (fin_fgh 4 (fin_fgh 3 (fin_fgh 3 8))) ltac:(lia)).
  assert (U:fin_fgh 7 (fin_fgh 8 3) <= fin_fgh 9 3).
  { pose proof (f_index 7 8 (fin_fgh 8 3) ltac:(lia) ltac:(lia)).
    pose proof (steep_f 8 (fin_fgh 8 3) ltac:(lia)).
    pose proof (steep_f 8 (fin_fgh 8 (fin_fgh 8 3)) ltac:(lia)).
    rewrite (f_iter 8 3),!its,it0. lia. }
  eapply Nat.le_trans;[|exact U].
  rewrite (f_iter 6 (fin_fgh 8 3)).
  eapply Nat.le_trans;[|apply (many_steps 6 _ 5);lia].
  rewrite !its,it0.
  do 4 (apply push_step;[lia|lia|]).
  apply push_step;lia.
Qed.
Theorem level_ten : fin_fgh 10 2 < rounds < fin_fgh 10 3.
Proof.
  split.
  - eapply Nat.le_lt_trans;[|apply rounds_low].
    eapply Nat.le_trans;[|apply compact_floor].
    rewrite f_iter,!its,it0. apply f_mono;[pose proof (steep_f 9 2 ltac:(lia));lia|].
    apply f_mono;lia.
  - eapply Nat.lt_le_trans;[apply rounds_high|].
    rewrite (f_iter 9 3),!its,it0. unfold scale.
    pose proof (steep_f 3 8 ltac:(lia)).
    pose proof (steep_f 3 (fin_fgh 3 8) ltac:(lia)).
    pose proof (steep_f 4 (fin_fgh 3 (fin_fgh 3 8)) ltac:(lia)).
    pose proof (steep_f 6 (fin_fgh 4 (fin_fgh 3 (fin_fgh 3 8))) ltac:(lia)).
    pose proof (steep_f 6 (fin_fgh 6 (fin_fgh 4 (fin_fgh 3 (fin_fgh 3 8)))) ltac:(lia)).
    pose proof (steep_f 9 (fin_fgh 6 (fin_fgh 6 (fin_fgh 4 (fin_fgh 3 (fin_fgh 3 8))))) ltac:(lia)).
    apply f_mono;[lia|]. apply f_mono;[lia|apply inner_high].
Qed.
Theorem explicit_nine :
   exists time score, run_Z champion time score /\
     Nat.iter (fin_fgh 9 (fin_fgh 9 100)) (fun n=>fin_fgh n n)
              (fin_fgh 9 (fin_fgh 9 100)) < score /\ score<time.
Proof.
  destruct sharp_lower as [n [c [R [B T]]]].
  pose proof (steep_f 9 100 ltac:(lia)).
  pose proof (steep_f 9 (fin_fgh 9 100) ltac:(lia)).
  pose proof (diagonal_up _ _ ltac:(exact (Nat.le_trans 2 101 (fin_fgh 9 (fin_fgh 9 100)) ltac:(lia) ltac:(lia))) compact_floor) as A.
  exists n,c. split;[exact R|]. split;[exact (Nat.le_lt_trans _ _ _ A B)|exact T].
Qed.
Print Assumptions level_ten.
Print Assumptions explicit_nine.
