(** Final sweep and halt on an H1 transition. The score and the time
    refer to the same normalized blank-tape run, including 1RZ. *)
From G12 Require Export UTravel UCount GEndpoint.
From GCert Require Export Range.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Local Opaque f evalR Nat.iter travel_cost.

Lemma price_suffix : forall u h t, 0<u -> 0<h -> valid t ->
    compact_bw (fullSuffix u h t) (fullImage u h t).
Proof.
  intros [|u] h t U H T;[lia|].
  unfold fullSuffix,fullImage,dImage,dword. rewrite (app_assoc (xr h)).
  apply compact_back_cat.
  - unfold zImage. replace (S u-1) with u by lia. rewrite rep_last,<-app_assoc.
    apply compact_back_cat;[apply compact_back_Xs|exact compact_back_P].
  - apply compact_back_cat; [apply compact_back_block,H|apply compact_back_body,(valid_ready true _ T)].
Qed.
Lemma price_end : forall l r,
    way 8 (pl l haltBlock <{{B}} r) (stH,(l,S1,pr haltR r)).
Proof. paid_walk. Qed.
Theorem price_terminal : forall k p u h t, reachable k (terminal p u) h true t ->
    0<u -> 0<h -> way (k+8) Eblank (finalConfig p u h t).
Proof.
  intros k p u h t [T I] U H. rewrite terminal_rearrange in I.
  eapply join;[exact I|]. eapply prepend;[apply compact_bounce|].
  eapply prepend;[apply (price_suffix u h t U H T)|].
  unfold finalConfig,finalRight. rewrite pr_cat,pr_cat. apply price_end.
Qed.

Lemma cost_sweep : forall t v, below t v ->
    length (swept true v)<=length v*(2*t+8).
Proof.
  intros t v V. induction V;[cbn;lia|].
  rewrite swept_cons by (intros _;reflexivity). rewrite !length_app,rep_size.
  change (length Vb) with 8. change (length X) with 2. cbn [length]. lia.
Qed.
Definition last_width t := 200+6*t+t*(2*t+8).
Lemma covered_end : forall t u h v, below t v -> u<=2*t+1 -> h<=t -> length v<=t ->
    covered (last_width t) (finalConfig 32 u h v).
Proof.
  intros t u h v V U H L.
  exists (rev (map tb (rep P 32))),(map tb (finalRight u h v)).
  split;[apply pl_list|]. split;[apply pr_list|].
  rewrite rev_length,!length_map. unfold finalRight,fullImage,zImage,dImage.
  rewrite !length_app,!rep_size.
  change (length (midBits BP)) with 5. change (length P) with 5.
  change (length haltR) with 8. change (length X) with 2.
  change (length Vb) with 8. change (length Jb) with 2.
  pose proof (cost_sweep t v V). unfold last_width. nia.
Qed.

Lemma normalized_run : forall n c, Eblank -[gm]->> n / c ->
    c0 -[championTM]->> n / normalized c.
Proof.
  intros n [q t] H.
  exact (perm_multistep _ _ _ champion_perm n E tape0 q (flip_tape t)
            (flip_multistep gm n _ _ H)).
Qed.
Definition bill k t := 2*(last_width t+(travel_cost k+8))+7.
Theorem ending : forall k u h v t,
   reachable (travel_cost k) (terminal 32 u) h true v ->
   0<u -> 0<h -> below t v -> u<=2*t+1 -> h<=t -> length v<=t ->
   exists n score, run_Z champion n score /\ n<=2^bill k t.
Proof.
  intros k u h v t T U H V X Y L.
  pose proof (price_terminal _ _ _ _ _ T U H) as C.
  destruct (clock _ _ _ C ltac:(reflexivity) (covered_end _ _ _ _ V X Y L)) as [n [G B]].
  pose proof (normalized_run _ _ G) as R.
  pose proof (normalize_ones _ _ (exact_preScore 32 _ _ _ (proj1 T) U H)) as W.
  assert (A:halted championTM (normalized (finalConfig 32 u h v))) by reflexivity.
  exists (S n),(preScore 32 u h v). split.
  - apply count_last. exact (append_halt _ _ _ R A W).
  - replace (S n) with (n+1) by lia. exact B.
Qed.
