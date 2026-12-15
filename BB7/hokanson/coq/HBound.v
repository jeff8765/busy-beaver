(** The lower bound in the public December claim. *)
From H7 Require Export HRound HFast.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition tower9 := arrow 3 2 9.
Definition seed := arrow 5 2 tower9.
Definition claimed := omega (omega (omega seed)).

Lemma seed_at_least : 2<=seed.
Proof.
  pose proof (ar_nonzero 3 9 ltac:(lia)). unfold seed,tower9. apply ar_nonzero;lia.
Qed.
Lemma low_23 : 4*tower9+4<=gain 3 23.
Proof.
  unfold tower9.
  pose proof (arrow_loops 2 ltac:(lia) (gain_arrows 2 ltac:(lia)) 9 ltac:(lia)).
  pose proof (iter_ge _ (gain_grows 2 ltac:(lia)) 9 11 ltac:(lia)).
  rewrite (gain_s 2 23) by lia. change ((23-1)/2) with 11. lia.
Qed.
Lemma low_seed : 4*seed+4<=gain 5 (gain 3 23).
Proof.
  pose proof (ar_nonzero 3 9 ltac:(lia)). unfold tower9 in *.
  pose proof (gain_arrows 5 ltac:(lia) tower9 ltac:(unfold tower9;lia)).
  pose proof low_23. pose proof (gain_mono 5 ltac:(lia) (4*tower9) (gain 3 23)
      ltac:(unfold tower9;lia) ltac:(lia)).
  unfold seed. lia.
Qed.
Lemma last_incr : forall k v, prep k v -> lastv (incr k v) = factor k v.
Proof.
  intros k v P. unfold factor,incr. pose proof (pv _ _ (all_valid _ _ P)) as [N _].
  destruct (lev k v);[contradiction|reflexivity].
Qed.
Lemma second_factor : forall k v, k>=1 -> prep k v ->
    gain (S k) (factor k v) <= factor (S (S k)) (incr (S k) (incr k v)).
Proof.
  intros. rewrite <- last_incr by assumption.
  apply incr_bound;[lia|apply incr_valid;assumption|pose proof (incr_pen k _ H H0);lia].
Qed.
Lemma first_23 : factor 2 (incr 1 [10;3]) = 23.
Proof.
  rewrite (incr_last 1 [10;3] ltac:(lia) pre10),lev_s,low_val.
  unfold result. cbn [Nat.eqb tl pen lastv hd].
  unfold lower. rewrite !iter_s,!lev_0. reflexivity.
Qed.
Lemma initial_bound : 4*seed+4<=key initial.
Proof.
  pose proof (second_factor 2 _ ltac:(lia) (incr_valid _ _ pre10)) as J.
  rewrite first_23 in J.
  pose proof (second_factor 4 _ ltac:(lia)
    (incr_valid _ _ (incr_valid _ _ (incr_valid _ _ pre10)))) as K.
  eapply Nat.le_trans;[exact low_seed|].
  unfold key,initial,levels. cbn [rk digits]. rewrite !build_s,build_0.
  eapply Nat.le_trans;[|exact K]. apply gain_mono;[lia| |exact J].
  pose proof (gain_grows 3 ltac:(lia) 23 ltac:(lia)). lia.
Qed.

Lemma jump_large : forall p d x, tall p -> d<=4 -> 2<=x -> 4*x+4<=key p ->
       key p=2*amount p d+d -> tall (jump p d) ->
       4*omega x+4 <= key (jump p d).
Proof.
  intros p d x [L _] D0 X B C0 [_ [_ [E0 _]]].
  pose proof (jump_rk p d).
  pose proof (gain_diag (rk (jump p d)-1) ltac:(lia)).
  pose proof (omega_mono x (rk (jump p d)-1-1) X ltac:(lia)). lia.
Qed.
Lemma sum_ge : forall v, pen v<=total v.
Proof. intros [|x [|y v]];unfold pen,lastv;cbn;lia. Qed.
Lemma last_score : forall p x, tall p -> 2<=x -> x<=rk p ->
    4*omega x+4<=finish_score p.
Proof.
  intros p x [L [V _]] X Z.
  set (k:=rk p) in *. set (j:=S (S k)).
  pose proof (padd _ _ (padd _ _ (all_valid _ _ V))) as N.
  set (u:=endvec k (digits p)).
  change (prep j u) in N.
  pose proof (valid_n j 2 u N) as N2.
  pose proof (valid_n j 3 u N) as N3.
  pose proof (lev_pen j _ ltac:(unfold j;lia) N2) as Y.
  change (8<=pen (Nat.iter 3 (lev j) u)) in Y.
  pose proof (lev_strong j _ ltac:(unfold j;lia) N3 ltac:(lia)) as B.
  pose proof (pv _ _ N3) as [_ [T _]].
  pose proof (gain_mono j ltac:(unfold j;lia) 3 _ ltac:(lia) T).
  pose proof (gain_diag j ltac:(unfold j;lia)).
  pose proof (omega_mono x (j-1) X ltac:(unfold j;lia)).
  pose proof (sum_ge (lev j (Nat.iter 3 (lev j) u))).
  change (4*omega x+4<=6*S j+2*total (lev j (Nat.iter 3 (lev j) u))+2). lia.
Qed.

Theorem main_lower : forall p, tall p -> rk p=6 -> 4*seed+4<=key p ->
    4*claimed+4<=score3 p.
Proof.
  intros p T K P.
  pose proof (jump1_div _ T K) as D1.
  pose proof (proj2 (jump_reach _ 3 T ltac:(lia) ltac:(lia) D1)) as T1.
  pose proof (jump2_div _ T K T1) as D2.
  pose proof (proj2 (jump_reach _ 3 T1 ltac:(lia) ltac:(lia) D2)) as T2.
  pose proof (jump3_div _ T K T1 T2) as D3.
  pose proof (proj2 (jump_reach _ 4 T2 ltac:(lia) ltac:(lia) D3)) as T3.
  pose proof seed_at_least as X0.
  pose proof (omega_steep _ X0) as X1.
  pose proof (omega_steep (omega seed) ltac:(lia)) as X2.
  pose proof (jump_large p 3 _ T ltac:(lia) X0 P D1 T1) as B1.
  pose proof (jump_large _ 3 (omega seed) T1 ltac:(lia) ltac:(lia) B1 D2 T2) as B2.
  unfold claimed,score3. apply last_score;[exact T3|lia|rewrite jump_rk;lia].
Qed.
Theorem h_lower : claimed<hscore.
Proof.
  pose proof (main_lower _ initial_tall eq_refl initial_bound). unfold hscore. lia.
Qed.
