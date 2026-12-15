(** A larger lower bound by tracking the first entries through a parity-sensitive carry.
    We count ones, with the same FGH and arrow conventions as HStatement. *)
From H7 Require Export HStatement.
Set Default Goal Selector "!".
Open Scope nat_scope.

Local Transparent arrow.
Lemma triple_start : arrow 3 2 3=arrow 1 2 16.
Proof. reflexivity. Qed.
Local Opaque arrow.

Definition beats n x := 4*arrow 3 2 n+4<=x.
Lemma start_g2 : forall x, 7<=x -> beats 3 (gain 2 x).
Proof.
  intros x X.
  pose proof (gain_mono 2 ltac:(lia) 7 x ltac:(lia) X) as H.
  apply Nat.le_trans with (m:=gain 2 7);[|exact H].
  rewrite (gain_s 1 7) by lia. change ((7-1)/2) with 3. rewrite iter_s.
  pose proof (iter_gain _ (gain_grows 1 ltac:(lia)) 2).
  pose proof (gain_mono 1 ltac:(lia) (4*17) (Nat.iter 2 (gain 1) 7) ltac:(lia) ltac:(lia)).
  pose proof (gain_arrows 1 ltac:(lia) 17 ltac:(lia)) as Y.
  rewrite (ar_s 0 16),ar0_double in Y.
  pose proof (ar_nonzero 1 16 ltac:(lia)). rewrite triple_start. lia.
Qed.
Lemma up_g2 : forall n x, 1<=n -> beats n x -> beats (S n) (gain 2 x).
Proof.
  intros n x N. unfold beats. intros X. rewrite (ar_s 2 n).
  pose proof (ar_nonzero 3 n N). pose proof (gain_arrows 2 ltac:(lia) (arrow 3 2 n) ltac:(lia)).
  pose proof (gain_mono 2 ltac:(lia) (4*arrow 3 2 n) x ltac:(lia) ltac:(lia)). lia.
Qed.

Lemma pair_last : forall k v, k>=1 -> prep k v -> 4<=pen v ->
   gain k (lastv v)<=lastv (lev k (lev k v)).
Proof.
  intros k v K P L. pose proof (lev_strong k v K P L).
  pose proof (lev_pen k v K P).
  rewrite (desc k (all_spec k K) _ (all_valid k v P) ltac:(lia)). lia.
Qed.
Lemma pair_keep : forall k v i, k>=1 -> prep k v -> 4<=pen v ->
    lastv v<=lastv (Nat.iter (2*i) (lev k) v).
Proof.
  intros k v i K. revert v. induction i;intros v P L.
  - apply Nat.le_refl.
  - replace (2*S i) with (2*i+2) by lia. rewrite iter_plus.
    pose proof (all_valid k v P) as P1. pose proof (lev_pen k _ K P1).
    pose proof (IHi _ (all_valid k _ P1) ltac:(lia)) as U.
    pose proof (pair_last k v K P L). pose proof (pv _ _ P) as [_ [Qp _]].
    pose proof (gain_grows k K (lastv v) Qp).
    eapply Nat.le_trans;[|exact U]. lia.
Qed.
Lemma lev1_special : forall x, lev 1 [x;3]=[gain 1 x;24].
Proof.
  intros x. rewrite lev_s,low_val. unfold result.
  change (gain 1 x::lower (lev 0) 1 []=[gain 1 x;24]).
  unfold lower. rewrite !iter_s,!lev_0. reflexivity.
Qed.
Lemma odd_lower : forall x, 3<=x -> S x<=lastv (lower (lev 1) 22 [x]).
Proof.
  intros x X. unfold lower. rewrite iter_r.
  change (S x<=lastv (Nat.iter (2*11) (lev 1) (lev 1 [x;3]))).
  assert (P:prep 1 [x;3]) by (split;[reflexivity|constructor;[lia|constructor;[lia|constructor]]]).
  pose proof (lev_pen 1 _ ltac:(lia) P).
  eapply Nat.le_trans;[|apply pair_keep;[lia|apply all_valid;exact P|lia]].
  rewrite lev1_special. change (S x<=gain 1 x). pose proof (gain_grows 1 ltac:(lia) x X). lia.
Qed.
Lemma twice_special : forall x, 3<=x -> pen (lower (lev 1) 1 [x])>=8 /\
                        lastv (lower (lev 1) 1 [x])=23.
Proof.
  intros x X. unfold lower.
  change (pen (lev 1 (lev 1 [x;3]))>=8 /\ lastv (lev 1 (lev 1 [x;3]))=23).
  assert (P:prep 1 [x;3]) by (split;[reflexivity|constructor;[lia|constructor;[lia|constructor]]]).
  split;[apply lev_pen;[lia|apply all_valid;exact P]|].
  rewrite lev1_special,lev_s. reflexivity.
Qed.
Lemma split_pair : forall u:vec, prep 1 u -> exists q p,u=[q;p].
Proof.
  intros [|q [|p [|a us]]] [N L];cbn in N;try lia. eauto.
Qed.
Lemma split_triple : forall u:vec, prep 2 u -> exists q p a,u=[q;p;a].
Proof.
  intros [|q [|p [|a [|x us]]]] [N L];cbn in N;try lia. eauto.
Qed.

Lemma start_third : forall x, 3<=x -> pen (lev 2 [x;3;3])=23 /\
    gain 2 x<=lastv (lev 2 [x;3;3]).
Proof.
  intros x X.
  assert (P:prep 1 [3;3]) by (split;[reflexivity|repeat constructor]).
  destruct (all_lower 1 x [3] X P) as [U [Y _]].
  destruct (split_pair _ U) as [q [p E0]]. rewrite lev_s,E0.
  rewrite E0 in U,Y. pose proof (ph _ _ _ Y) as [A0 _].
  pose proof (pstep 0 q p [] U) as [_ [L _]].
  change (lastv (lower (lev 1) 1 [p])=23 /\ gain 2 x<=Nat.pred q).
  split;[exact (proj2 (twice_special p L))|lia].
Qed.
Lemma second_third : forall x, 3<=x ->
    lastv (lev 2 (lev 2 [x;3;3]))=22 /\
    high (S (gain 2 (lastv (lev 2 [x;3;3])))) (tl (lev 2 (lev 2 [x;3;3]))).
Proof.
  intros x X. pose proof (proj1 (start_third x X)).
  assert (P:prep 2 [x;3;3]) by
      (split;[reflexivity|constructor;[exact X|repeat constructor]]).
  pose proof (all_valid 2 _ P) as L. pose proof (all_spec 2 ltac:(lia)) as S0.
  split;[rewrite (desc 2 S0 _ L ltac:(lia));lia|exact (long 2 S0 _ L ltac:(lia))].
Qed.
Lemma odd_reset : forall p y, 4<=p -> 3<=y ->
    y<=lastv (lev 2 (lev 2 [22;p;y])).
Proof.
  intros p y P Y.
  assert (V:prep 2 [22;p;y]) by
      (split;[reflexivity|constructor;[lia|constructor;[lia|constructor;[lia|constructor]]]]).
  pose proof (lev_pen 2 _ ltac:(lia) V).
  rewrite (desc 2 (all_spec 2 ltac:(lia)) _ (all_valid 2 _ V) ltac:(lia)).
  rewrite lev_s. unfold result. rewrite (proj2 (Nat.eqb_neq p 3) ltac:(lia)).
  change (y<=Nat.pred (lastv (lower (lev 1) 22 [y]))). pose proof (odd_lower y Y). lia.
Qed.
Lemma four_third : forall x, 3<=x -> beats 3 x ->
    beats 5 (lastv (Nat.iter 4 (lev 2) [x;3;3])).
Proof.
  intros x X T.
  assert (V:prep 2 [x;3;3]) by
      (split;[reflexivity|constructor;[exact X|repeat constructor]]).
  destruct (start_third x X) as [_ B0].
  pose proof (up_g2 3 x ltac:(lia) T) as B1.
  assert (D:beats 4 (lastv (lev 2 [x;3;3]))) by (unfold beats in *;lia).
  pose proof (up_g2 4 _ ltac:(lia) D) as B2.
  destruct (second_third x X) as [L H].
  pose proof (all_valid _ _ (all_valid _ _ V)) as V2.
  pose proof (lev_pen 2 _ ltac:(lia) (all_valid _ _ V)) as W.
  change (beats 5 (lastv (lev 2 (lev 2 (lev 2 (lev 2 [x;3;3])))))).
  destruct (split_triple _ V2) as [q [p [y E0]]].
  rewrite E0 in L,H,W |- *. change (q=22) in L. subst q.
  change (8<=p) in W. cbn [tl] in H.
  apply ph in H as [_ H]. apply ph in H as [H _].
  pose proof (odd_reset p y ltac:(lia) ltac:(unfold beats in B2;lia)).
  unfold beats in *. lia.
Qed.

Lemma climb_third : forall i x, 3<=x -> beats 3 x ->
    beats (i+5) (lastv (Nat.iter (2*i+4) (lev 2) [x;3;3])).
Proof.
  intros i x X T. induction i.
  - exact (four_third x X T).
  - assert (V:prep 2 [x;3;3]) by
      (split;[reflexivity|constructor;[exact X|repeat constructor]]).
    replace (2*S i+4) with (S (S (2*i+4))) by lia.
    rewrite !iter_s.
    pose proof (valid_n 2 (2*i+4) _ V) as L.
    assert (U:8<=pen (Nat.iter (2*i+4) (lev 2) [x;3;3])).
    { replace (2*i+4) with (S (2*i+3)) by lia. rewrite iter_s.
      apply lev_pen;[lia|apply valid_n;exact V]. }
    pose proof (pair_last 2 _ ltac:(lia) L ltac:(lia)).
    pose proof (up_g2 (i+5) _ ltac:(lia) IHi).
    replace (S i+5) with (S (i+5)) by lia. unfold beats in *. lia.
Qed.
Lemma origin_vec : exists p x, lev 2 (incr 1 [10;3])=[23;p;x] /\
    8<=p /\ 3<=x /\ beats 3 x.
Proof.
  unfold incr. rewrite lev1_special.
  change (exists p x, lev 2 [gain 1 10;24;3]=[23;p;x] /\ 8<=p /\ 3<=x /\ beats 3 x).
  assert (P:prep 1 [3;3]) by (split;[reflexivity|repeat constructor]).
  pose proof (gain_grows 1 ltac:(lia) 10 ltac:(lia)) as X.
  destruct (all_lower 1 (gain 1 10) [3] ltac:(lia) P) as [U [Y _]].
  destruct (split_pair _ U) as [p [x E0]]. rewrite E0 in Y.
  apply ph in Y as [P0 Y]. apply ph in Y as [Y _].
  pose proof (start_g2 (gain 1 10) ltac:(lia)) as J.
  exists p,x. rewrite lev_s,E0. split;[reflexivity|].
  pose proof (ar_nonzero 3 3 ltac:(lia)).
  unfold beats in *. split;[lia|split;lia].
Qed.
Lemma first_fifteen :
  4*arrow 3 2 15+3<=factor 4 (incr 3 (incr 2 (incr 1 [10;3]))).
Proof.
  rewrite (incr_last 3 _ ltac:(lia) (incr_valid _ _ (incr_valid _ _ pre10))).
  unfold incr at 1. destruct origin_vec as [p [x [E0 [P [X J]]]]].
  rewrite E0. change (4*arrow 3 2 15+3<=Nat.pred (pen (lev 3 [23;p;x;3]))).
  rewrite lev_s. unfold result. rewrite (proj2 (Nat.eqb_neq p 3) ltac:(lia)).
  change (4*arrow 3 2 15+3<=Nat.pred (lastv (Nat.iter 24 (lev 2) [x;3;3]))).
  pose proof (climb_third 10 x X J) as B0.
  change (4*arrow 3 2 15+4<=lastv (Nat.iter 24 (lev 2) [x;3;3])) in B0. lia.
Qed.

Definition big_seed := arrow 5 2 (2*arrow 3 2 15).
Definition boosted := omega (omega (omega big_seed)).
Lemma arrow_double : forall n x, 1<=n -> 4*n+3<=x ->
  4*arrow 5 2 (2*n)+4<=gain 5 x.
Proof.
  intros n x L X. rewrite (gain_s 4 x) by lia.
  pose proof (arrow_loops 4 ltac:(lia) (gain_arrows 4 ltac:(lia)) (2*n) ltac:(lia)).
  pose proof (half_info x ltac:(lia)) as [_ [U V]].
  pose proof (iter_ge _ (gain_grows 4 ltac:(lia)) (2*n) ((x-1)/2) ltac:(lia)). lia.
Qed.
Lemma boosted_first : 4*big_seed+4<=key initial.
Proof.
  pose proof (second_factor 4 _ ltac:(lia)
      (incr_valid _ _ (incr_valid _ _ (incr_valid _ _ pre10)))) as K.
  unfold key,initial,levels. cbn [rk digits]. rewrite !build_s,build_0.
  eapply Nat.le_trans;[|exact K].
  unfold big_seed. apply arrow_double;[pose proof (ar_nonzero 3 15 ltac:(lia));lia|exact first_fifteen].
Qed.
Lemma main_more : forall p x, tall p -> rk p=6 -> 2<=x -> 4*x+4<=key p ->
    4*omega (omega (omega x))+4<=score3 p.
Proof.
  intros p x T K X0 P.
  pose proof (jump1_div _ T K) as D1.
  pose proof (proj2 (jump_reach _ 3 T ltac:(lia) ltac:(lia) D1)) as T1.
  pose proof (jump2_div _ T K T1) as D2.
  pose proof (proj2 (jump_reach _ 3 T1 ltac:(lia) ltac:(lia) D2)) as T2.
  pose proof (jump3_div _ T K T1 T2) as D3.
  pose proof (proj2 (jump_reach _ 4 T2 ltac:(lia) ltac:(lia) D3)) as T3.
  pose proof (omega_steep _ X0) as X1.
  pose proof (omega_steep (omega x) ltac:(lia)) as X2.
  pose proof (jump_large p 3 _ T ltac:(lia) X0 P D1 T1) as B1.
  pose proof (jump_large _ 3 (omega x) T1 ltac:(lia) ltac:(lia) B1 D2 T2) as B2.
  unfold score3. apply last_score;[exact T3|lia|rewrite jump_rk;lia].
Qed.
Lemma seed_size : 2<=big_seed.
Proof.
  unfold big_seed. apply ar_nonzero. pose proof (ar_nonzero 3 15 ltac:(lia)). lia.
Qed.
Lemma ar_next : forall k x, 1<=x -> arrow k 2 x<arrow k 2 (S x).
Proof.
  intros [|k] x X.
  - rewrite (ar0_double x),(ar0_double (S x)). lia.
  - rewrite (ar_s k x).
    pose proof (ar_nonzero (S k) x X).
    pose proof (arrow_count k (arrow (S k) 2 x) ltac:(lia)) as U. lia.
Qed.
Lemma ar_strict : forall k x y, 1<=x -> x<y -> arrow k 2 x<arrow k 2 y.
Proof.
  intros k x y X Y. induction Y;[apply ar_next;exact X|].
  eapply Nat.lt_trans;[exact IHY|apply ar_next;lia].
Qed.
Lemma om_strict : forall x y, 2<=x -> x<y -> omega x<omega y.
Proof.
  intros x y X Y. unfold omega. pose proof (strict_f x x y X ltac:(lia)).
  pose proof (f_index x y y ltac:(lia) ltac:(lia)). lia.
Qed.
Theorem strict_upgrade : claimed<boosted.
Proof.
  unfold claimed,boosted.
  pose proof seed_at_least as B0.
  pose proof (omega_steep seed B0).
  pose proof (omega_steep (omega seed) ltac:(lia)).
  do 3 (apply om_strict;[lia|]).
  unfold seed,tower9,big_seed. apply ar_strict;
    [pose proof (ar_nonzero 3 9 ltac:(lia));lia|].
  pose proof (ar_strict 3 9 15 ltac:(lia) ltac:(lia)). lia.
Qed.
Theorem stronger :
   forall s, s=h_str \/ s=hp_str ->
   halts (parse s) c0 /\
   forall c n, c0 -[parse s]->* c -> halted (parse s) c -> ones c n ->
     n=hscore /\ 4*omega (omega (omega (arrow 5 2 (2*arrow 3 2 15))))+4 <= n.
Proof.
  intros s H. destruct (december s H) as [A0 B0]. split;[exact A0|].
  intros c n R0 U Y. destruct (B0 c n R0 U Y) as [-> _]. split;[reflexivity|].
  exact (main_more _ _ initial_tall eq_refl seed_size boosted_first).
Qed.
Print Assumptions strict_upgrade.
Print Assumptions stronger.
