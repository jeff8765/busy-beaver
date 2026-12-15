(** The residue feeding a rebuild, and a general three-rebuild run. *)
From H7 Require Export HPath.
Set Default Goal Selector "!".
Open Scope nat_scope.

Lemma pen_cat : forall k v, k>=1 -> prep k v -> pen (v @+ 3) = pen v.
Proof. intros k [|a [|b w]] Qp [N H];cbn in N;try lia. reflexivity. Qed.
Lemma incr_pen : forall k v, k>=1 -> prep k v -> 8<=pen (incr k v).
Proof.
  intros k v L V. unfold incr. rewrite (pen_cat k _ L (all_valid k v V)).
  exact (lev_pen k _ L V).
Qed.
Lemma incr_last : forall k v, k>=1 -> prep k v ->
  factor (S k) (incr k v) = Nat.pred (pen (lev k v)).
Proof.
  intros k v L V. pose proof (incr_pen k v L V) as T.
  unfold factor. rewrite (desc (S k) (all_spec (S k) ltac:(lia)) _ (incr_valid k v V) ltac:(lia)).
  unfold incr. rewrite (pen_cat k _ L (all_valid k v V)). reflexivity.
Qed.
Lemma incr_bound : forall k v, k>=1 -> prep k v -> 4<=pen v ->
  gain k (lastv v) <= factor (S k) (incr k v).
Proof. intros. rewrite (incr_last _ _ H H0). pose proof (lev_strong _ _ H H0 H1). lia. Qed.
Lemma incr_pattern : forall k v, k>=1 -> prep k v -> 4<=pen v ->
  exists i, factor (S k) (incr k v)+S k=8*i+5.
Proof.
  intros k v L V A. rewrite (incr_last _ _ L V).
  pose proof (residue k (all_spec k L) v V A) as J.
  pose proof (pat_pen k L _ (all_valid _ _ V) J) as T.
  pose proof (lev_pen _ _ L V) as Z.
  exists ((pen (lev k v)+(k-1))/8).
  pose proof (Nat.div_mod (pen (lev k v)+(k-1)) 8 ltac:(lia)). lia.
Qed.

Record place := put { rk:nat; digits:vec }.
Definition atD p := body (rk p) (digits p).
Definition key p := factor (rk p) (digits p).
Definition tall p := 3<=rk p /\ prep (rk p) (digits p) /\
        gain (rk p-1) 3 <= key p /\ exists i,key p+rk p=8*i+5.
Definition levels k v i := put (k+i) (build k v i).
Definition amount p d := (key p - d)/2.
Definition jump p d := levels (rk p) (newvec (rk p) (digits p)) (amount p d).
Definition finish_score p := endscore (rk p) (digits p).
Definition score3 p := finish_score (jump (jump (jump p 3) 3) 4).

Lemma tall_levels : forall k v i, k>=1 -> prep k v -> 2<=i ->
    tall (levels k v i).
Proof.
  intros k v i L V T. unfold tall,key,levels. cbn [rk digits].
  split;[lia|]. split;[exact (build_valid _ _ _ V)|].
  destruct i as [|[|i]];try lia. rewrite build_s,Nat.add_succ_r.
  pose proof (build_valid k v (S i) V) as J.
  assert (B:4<=pen (build k v (S i))).
  { rewrite build_s. pose proof (incr_pen (k+i) _ ltac:(lia) (build_valid k v i V)). lia. }
  split.
  - rewrite Nat.sub_1_r. cbn [Nat.pred].
    eapply Nat.le_trans;[|exact (incr_bound (k+S i) _ ltac:(lia) J B)].
    apply gain_mono;try lia. apply (pv _ _ J).
  - exact (incr_pattern (k+S i) _ ltac:(lia) J B).
Qed.

Lemma tall_key : forall p, tall p -> 22<=key p.
Proof.
  intros p [N [_ [M _]]].
  pose proof (gain_grows (rk p-1) ltac:(lia) 3 ltac:(lia)). lia.
Qed.
Lemma jump_rk : forall p d, rk (jump p d) = rk p+amount p d.
Proof. reflexivity. Qed.
Lemma jump_reach : forall p d, tall p -> 3<=d -> d<=4 ->
  key p=2*amount p d+d ->
  atD p 3 -->* atD (jump p d) d /\ tall (jump p d).
Proof.
  intros p d H L M N. pose proof (tall_key _ H) as E.
  destruct H as [D0 [P _]]. split.
  - unfold atD. eapply evstep_trans;[exact (rebuild _ _ P)|].
    fold (key p).
    rewrite N at 1.
    exact (grow_many _ _ (amount p d) d (new_valid _ _ P) L).
  - apply tall_levels;[lia|apply new_valid;assumption|lia].
Qed.
Lemma divide_ok : forall p d, d<=key p -> (exists u,key p=2*u+d) ->
  key p = 2*amount p d+d.
Proof.
  intros p d L [u U]. unfold amount.
  pose proof (Nat.div_mod (key p-d) 2 ltac:(lia)).
  pose proof (Nat.mod_upper_bound (key p-d) 2 ltac:(lia)). lia.
Qed.

Lemma jump1_div : forall p, tall p -> rk p=6 -> key p=2*amount p 3+3.
Proof.
  intros p T K. pose proof (tall_key _ T). destruct T as [_ [_ [_ [i B]]]].
  apply divide_ok;[lia|exists (4*i-2);lia].
Qed.
Lemma jump2_div : forall p, tall p -> rk p=6 -> tall (jump p 3) ->
    key (jump p 3)=2*amount (jump p 3) 3+3.
Proof.
  intros p T K T1. pose proof (jump1_div _ T K).
  pose proof (tall_key _ T1).
  destruct T as [_ [_ [_ [i B]]]]. destruct T1 as [_ [_ [_ [j C]]]].
  rewrite jump_rk in C. apply divide_ok;[lia|exists (4*j-1-2*i);lia].
Qed.
Lemma jump3_div : forall p, tall p -> rk p=6 -> tall (jump p 3) ->
  tall (jump (jump p 3) 3) ->
  key (jump (jump p 3) 3)=2*amount (jump (jump p 3) 3) 4+4.
Proof.
  intros p T K T1 T2. pose proof (jump1_div _ T K).
  pose proof (jump2_div _ T K T1). pose proof (tall_key _ T2).
  destruct T as [_ [_ [_ [i B]]]]. destruct T1 as [_ [_ [_ [j C]]]].
  destruct T2 as [_ [_ [_ [k D0]]]]. rewrite jump_rk in C. rewrite !jump_rk in D0.
  apply divide_ok;[lia|exists (4*k-1-i-2*j);lia].
Qed.

Theorem triple : forall p, tall p -> rk p=6 ->
    run_score (atD p 3) (score3 p).
Proof.
  intros p T K.
  destruct (jump_reach p 3 T ltac:(lia) ltac:(lia) (jump1_div _ T K)) as [A1 T1].
  destruct (jump_reach _ 3 T1 ltac:(lia) ltac:(lia) (jump2_div _ T K T1)) as [A2 T2].
  destruct (jump_reach _ 4 T2 ltac:(lia) ltac:(lia) (jump3_div _ T K T1 T2)) as [A3 T3].
  eapply htrans;[exact A1|]. eapply htrans;[exact A2|]. eapply htrans;[exact A3|].
  destruct T3 as [_ [P _]]. exact (finish_four _ _ P).
Qed.

Definition initial := levels 1 [10;3] 5.
Definition hscore := score3 initial.
Definition bscore := finish_score (levels 1 [24;3] 2).
Definition cscore := finish_score (levels 1 [24;3] 9).

Lemma pre10 : prep 1 [10;3].
Proof. split;[reflexivity|constructor;[lia|constructor;[lia|constructor]]]. Qed.
Lemma pre24 : prep 1 [24;3].
Proof. split;[reflexivity|constructor;[lia|constructor;[lia|constructor]]]. Qed.
Lemma initial_tall : tall initial.
Proof. apply tall_levels;[lia|apply pre10|lia]. Qed.

Theorem h_body : run_score (body 1 [10;3] 13) hscore.
Proof.
  eapply htrans;[exact (grow_many 1 _ 5 3 pre10 ltac:(lia))|].
  exact (triple initial initial_tall eq_refl).
Qed.
Theorem b_body : run_score (body 1 [24;3] 8) bscore.
Proof.
  eapply htrans;[exact (grow_many 1 _ 2 4 pre24 ltac:(lia))|].
  exact (finish_four _ _ (build_valid _ _ 2 pre24)).
Qed.
Theorem c_body : run_score (body 1 [24;3] 22) cscore.
Proof.
  eapply htrans;[exact (grow_many 1 _ 9 4 pre24 ltac:(lia))|].
  exact (finish_four _ _ (build_valid _ _ 9 pre24)).
Qed.
