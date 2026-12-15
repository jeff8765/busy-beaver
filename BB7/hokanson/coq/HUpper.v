(** An upper bound for the two short branches, giving a strict score ordering. *)
From H7 Require Export HBound.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition fits (b:nat) (v:vec) :=
  8<=b /\ Forall (fun x=>2*x+2<=b) v.

Lemma fit_more : forall v b c, fits b v -> b<=c -> fits c v.
Proof.
  intros v b c [B0 N] T. split;[lia|induction N;constructor;auto;lia].
Qed.
Lemma fit_tail : forall b v, fits b v -> fits b (tl v).
Proof. intros b [|x v] [M N];split;auto. inversion N;subst;auto. Qed.
Lemma fit_hd : forall b v, fits b v -> 2*lastv v+2<=b.
Proof. intros b [|x v] [M N];[cbn;lia|inversion N;exact H1]. Qed.
Lemma fit_cons : forall b v a, 2*a+2<=b -> fits b v -> fits b (a::v).
Proof. intros b v a L [M N]. split;[lia|constructor;assumption]. Qed.
Lemma fit3 : forall b v, fits b v -> fits b (v @+ 3).
Proof. intros b v [M N]. split;[lia|apply Forall_app;split;[exact N|constructor;[lia|constructor]]]. Qed.

Definition size_step k := forall b v, fits b v ->
    fits (fin_fgh (k+2) b) (lev k v).
Lemma fit_iter : forall k, size_step k -> forall b v i, fits b v ->
   fits (Nat.iter i (fin_fgh (k+2)) b) (Nat.iter i (lev k) v).
Proof. intros k H b v i N. induction i;[exact N|rewrite !iter_s;apply H;exact IHi]. Qed.
Lemma f2_big : forall k x, 2<=k -> 8<=x -> 64*x<=fin_fgh k x.
Proof.
  intros k x K X. pose proof (f_index 2 k x ltac:(lia) K) as Y.
  rewrite f2_pow in Y. pose proof (Nat.pow_le_mono_r 2 6 x ltac:(lia) ltac:(lia)) as Z.
  change (2^6) with 64 in Z. nia.
Qed.
Lemma extra_it : forall k, size_step k ->
  forall b u, fits b u -> fits (Nat.iter 2 (fin_fgh (k+2)) b) (lower (lev k) 1 (tl u)).
Proof. intros. apply fit_iter;[assumption|apply fit3,fit_tail;assumption]. Qed.
Lemma all_size : forall k, size_step k.
Proof.
  induction k;intros b v N;pose proof (fit_hd b v N) as Qp;pose proof (proj1 N) as X.
  - rewrite lev_0. pose proof (f2_big 2 b ltac:(lia) X).
    change (fits (fin_fgh 2 b) [2*lastv v+4]). split;[lia|constructor;[lia|constructor]].
  - change (fits (fin_fgh (S (k+2)) b)
       (result (lev k) (pen v) (lower (lev k) (lastv v) (tl (tl v))))).
    rewrite f_iter. pose proof (fit_hd _ _ (fit_tail _ _ N)) as P. fold (pen v) in P.
    pose proof (fit_iter k IHk _ _ (S (lastv v)) (fit3 _ _ (fit_tail _ _ (fit_tail _ _ N)))) as U.
    set (u:=lower (lev k) (lastv v) (tl (tl v))).
    set (a:=Nat.iter (S (lastv v)) (fin_fgh (k+2)) b).
    change (fits a u) in U.
    pose proof (fit_hd _ _ U) as Y.
    pose proof (it_up _ (steep_f (k+2)) b b ltac:(lia)).
    pose proof (it_mono _ (steep_f (k+2)) (S (lastv v)) b b ltac:(lia) ltac:(lia)) as M.
    fold a in M.
    unfold result. destruct (pen v=?3).
    + apply fit_cons;[lia|].
      pose proof (extra_it k IHk _ _ U) as L. unfold a in L. rewrite <- iter_plus in L.
      eapply fit_more;[exact L|].
      pose proof (it_mono _ (steep_f (k+2)) (2+S (lastv v)) b b ltac:(lia) ltac:(lia)). lia.
    + apply fit_cons;[lia|eapply fit_more;[exact U|lia]].
Qed.
Lemma within : forall j k b v, k<=j -> fits b v ->
    fits (fin_fgh (j+2) b) (lev k v).
Proof.
  intros j k b v K N. eapply fit_more;[apply (all_size k);exact N|].
  apply f_index;[pose proof (proj1 N);lia|lia].
Qed.
Lemma build_size : forall j k i b v, k+i<=j -> fits b v ->
  fits (Nat.iter i (fin_fgh (j+2)) b) (build k v i).
Proof.
  intros j k i. induction i;intros b v L N.
  - rewrite build_0. exact N.
  - rewrite build_s,iter_s. apply fit3,within;[lia|apply IHi;assumption||lia].
Qed.
Lemma sum_bound : forall b v, fits b v -> 2*total v<=List.length v*b.
Proof.
  intros b v [L N]. induction N;[reflexivity|cbn [total List.length];nia].
Qed.
Lemma short_upper : forall i, i<=9 ->
  finish_score (levels 1 [24;3] i) < fin_fgh (i+6) 50.
Proof.
  intros i I. set (k:=1+i). set (j:=S (S k)).
  assert (N:fits 50 [24;3]) by (repeat constructor).
  pose proof (build_size j 1 i 50 _ ltac:(unfold j,k;lia) N) as A0.
  set (v:=build 1 [24;3] i) in *.
  pose proof (fit3 _ _ (fit3 _ _ (within j k _ _ ltac:(unfold j;lia) A0))) as B0.
  set (w:=endvec k v).
  set (f:=fin_fgh (j+2)).
  change (fits (f (Nat.iter i f 50)) w) in B0.
  pose proof (fit_iter j (all_size j) _ _ 4 B0) as T.
  set (u:=Nat.iter 4 (lev j) w) in *.
  change (fits (Nat.iter 4 f (Nat.iter (S i) f 50)) u) in T.
  rewrite <-iter_plus in T.
  pose proof (valid_n _ 4 _ (padd _ _ (padd _ _ (all_valid _ _ (build_valid _ _ i pre24))))) as PV.
  change (prep j u) in PV. destruct PV as [LN _].
  set (b:=Nat.iter (4+S i) f 50) in *.
  pose proof (sum_bound _ _ T) as Y. rewrite LN in Y.
  assert (J:S j<=13) by (unfold j,k;lia). assert (M:8<=b) by apply T.
  assert (U:2*total u<=13*b) by nia.
  pose proof (f2_big (j+2) b ltac:(lia) M) as Qp.
  replace (i+6) with (S (j+2)) by (unfold j,k;lia).
  rewrite f_iter.
  pose proof (it_mono _ (steep_f (j+2)) (S (4+S i)) 50 50 ltac:(lia) ltac:(lia)) as D0.
  change (fin_fgh (j+2) b + (50-S (4+S i))<=Nat.iter 50 (fin_fgh (j+2)) 50) in D0.
  change (6*S j+2*total u+2 < Nat.iter 50 (fin_fgh (j+2)) 50).
  lia.
Qed.

Lemma diagonal_50 : forall x k, 8<=x -> 2<=k -> k<x ->
   fin_fgh k 50 <= omega x.
Proof.
  intros x k X K L.
  pose proof (f2_big k x K X) as B.
  pose proof (f_mono k 50 (fin_fgh k x) ltac:(lia) ltac:(lia)) as M.
  pose proof (it_mono _ (steep_f k) 2 x x ltac:(lia) ltac:(lia)) as I.
  change (fin_fgh k (fin_fgh k x)+(x-2)<=fin_fgh (S k) x) in I.
  pose proof (f_index (S k) x x ltac:(lia) ltac:(lia)). unfold omega. lia.
Qed.
Lemma arrow_count : forall k x, 1<=x -> x+1<=arrow k 2 x.
Proof.
  induction k;intros x L.
  - rewrite ar0_double. lia.
  - induction L.
    + rewrite ar_one. lia.
    + rewrite ar_s. pose proof (IHk (arrow (S k) 2 m) ltac:(lia)). lia.
Qed.
Theorem b_vs_c : bscore < cscore.
Proof.
  pose proof (short_upper 2 ltac:(lia)) as B0.
  change (bscore<fin_fgh 8 50) in B0.
  pose proof (diagonal_50 10 8 ltac:(lia) ltac:(lia) ltac:(lia)).
  pose proof (last_score _ 10 (tall_levels 1 _ 9 ltac:(lia) pre24 ltac:(lia))
                 ltac:(lia) ltac:(cbn [levels rk];lia)) as C0.
  change (4*omega 10+4<=cscore) in C0. lia.
Qed.
Theorem c_vs_december : cscore < claimed.
Proof.
  pose proof (short_upper 9 ltac:(lia)) as C0.
  change (cscore<fin_fgh 15 50) in C0.
  pose proof (diagonal_50 16 15 ltac:(lia) ltac:(lia) ltac:(lia)) as D0.
  pose proof (arrow_count 3 9 ltac:(lia)) as A0. change (9+1<=tower9) in A0.
  pose proof (arrow_count 5 tower9 ltac:(lia)) as A1. change (tower9+1<=seed) in A1.
  pose proof (f2_big seed seed ltac:(lia) ltac:(lia)) as F0. change (64*seed<=omega seed) in F0.
  pose proof (omega_mono 16 (omega seed) ltac:(lia) ltac:(lia)) as Qp.
  pose proof (omega_steep (omega seed) ltac:(lia)).
  pose proof (omega_steep (omega (omega seed)) ltac:(lia)).
  unfold claimed. lia.
Qed.
Theorem order : bscore<cscore /\ cscore<hscore.
Proof. split;[exact b_vs_c|eapply Nat.lt_trans;[exact c_vs_december|exact h_lower]]. Qed.
