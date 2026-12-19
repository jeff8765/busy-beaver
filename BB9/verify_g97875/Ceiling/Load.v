(** The preparation uses exactly six folds. All later uses of large
    vectors in the proof are on abstract variables. *)
From Bank Require Export BSeed.
From Ceiling Require Export Spend.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque f big evalR omega Nat.iter fin_fgh Nat.pow stage.

Lemma clock_first : cap (Nat.iter 2 omega 273) v1.
Proof.
  rewrite its. apply stage_cap.
  - exact (Nat.le_refl 2).
  - change (cap (omega 273) [632;154;4]).
    pose proof (times16 273 ltac:(lia)).
    split; [lia|]. split;[cbn [length];lia|].
    constructor;[lia|]. constructor;[lia|]. constructor;[lia|constructor].
Qed.

Lemma six_sizes u (S1:checkpoint long false u 39 1) x :
    cap x u -> cap (Nat.iter 5 omega x) (v6 u).
Proof.
  intros V. pose proof (level_eq S1).
  pose proof (level_eq (phase2 u S1)).
  pose proof (level_eq (phase3 u S1)).
  pose proof (level_eq (phase4 u S1)).
  pose proof (level_eq (phase5 u S1)).
  pose proof (proj1 (j2_form u S1)). pose proof (proj1 (j3_form u S1)).
  pose proof (proj1 (j4_form u S1)). pose proof (proj1 (j5_form u S1)).
  rewrite !its,it0. unfold v6. apply stage_cap;[lia|].
  unfold v5. apply stage_cap;[lia|].
  unfold v4. apply stage_cap;[lia|].
  unfold v3. apply stage_cap;[lia|].
  unfold v2. apply stage_cap;[lia|exact V].
Qed.

Lemma fill_cap x j a w :
    100<=x -> a<=x -> j+8<=x -> 1<=j -> below x w ->
    cap (omega x) (finish (f j w) a).
Proof.
  intros X H L D V. apply cap_finish; [exact X|exact H|rewrite f_length;lia|].
  exact (iter_f_cap j 1 x w X D ltac:(lia) ltac:(lia) V).
Qed.

Lemma load_station x v :
    cap x v -> path short 0 true v -> 38<=level v ->
    first v=4*(first v/4) ->
    exists k, 2*k+3<=omega x /\ station k (omega x).
Proof.
  intros M R D A.
  assert (K:first v<=x) by exact (cap_head x v M).
  destruct M as [X [L V]].
  destruct v as [|a [|b t]];[unfold level in D;cbn in D;lia|unfold level in D;cbn in D;lia|].
  change (a=4*(a/4)) in A. change (a<=x) in K.
  pose proof (proj1 (proj1 R)) as G0.
  pose proof (path_fold _ _ _ _ R ltac:(discriminate)) as P0.
  destruct short_make as [r [T1 T2]].
  pose proof (path_even _ _ _ _ _ _ P0 ltac:(destruct G0;lia) (proj1 G0) T1) as N.
  replace (a-2+3) with (a+1) in N by (destruct G0;lia).
  set (w:=(b::t)++[4]) in *.
  set (j:=level (a::b::t)) in *.
  assert (E:j+8<=x) by (unfold j,level;lia).
  assert (J:length w=j+1).
  { unfold w,j,level. rewrite length_app. cbn [length]. lia. }
  pose proof (positive j _ _ _ _ _ N J (tail_ones _ G0) T2) as U.
  replace (a+1-1+0) with a in U by lia.
  pose proof (second_big j w ltac:(lia) (proj1 N)) as Q0.
  pose proof (big_exp j 2 ltac:(lia) ltac:(lia)) as Q1.
  pose proof (f_length j w) as F0.
  assert (B0:below x w) by (apply cap_pad; [lia|exact (below_tl _ _ V)]).
  pose proof (fill_cap x j a w X K E ltac:(lia) B0) as C0.
  destruct (f j w) as [|p [|q u]];try (cbn [length] in F0;lia).
  cbn [length] in F0. cbn [hd tl] in Q0.
  rewrite A in U.
  pose proof (make_pairs (a/4) 1 (p::q::u) U) as H0.
  change (path (bank (1+2*(a/4)) []) 0 false
                (p::q::(u++repeat 4 (a/4)))) in H0.
  pose proof (path_fold _ _ _ _ H0 ltac:(discriminate)) as S0.
  unfold bank in S0. rewrite app_nil_r in S0.
  exists (1+2*(a/4)). split;[pose proof (times16 _ X);lia|].
  exists p,q,(u++repeat 4 (a/4)). split;[exact S0|].
  split;[exact (proj1 (proj1 H0))|].
  split;[split;[exact (proj1 (proj1 (proj1 S0)))|lia]|].
  split;[rewrite length_app;lia|].
  split;[exact (cap_head _ _ C0)|exact (cap_tl _ _ C0)].
Qed.

Theorem count_blocks : exists k, 2*k+3<=Nat.iter 8 omega 273 /\
    station k (Nat.iter 8 omega 273).
Proof.
  pose proof (six_sizes v1 phase1 _ clock_first) as C0.
  rewrite <-itplus in C0.
  assert (D:38<=level (v6 v1)).
  { rewrite (level_eq (phase6 v1 phase1)). exact (j6_min v1 phase1). }
  cbn [Nat.add] in C0. rewrite (its).
  exact (load_station (Nat.iter 7 omega 273) (v6 v1) C0 (reached (phase6 v1 phase1)) D (whole v1 phase1)).
Qed.
