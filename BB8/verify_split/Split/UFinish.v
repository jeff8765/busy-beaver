(** Bound width through the last turn. The time includes the
    halt in the printed orientation, which preserves a one. *)
From Split Require Export UTravel UCount GEndpoint.
From GCert Require Export Range.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Local Opaque f evalR Nat.iter travel_cost.

Lemma price_B : compact_bw endB imageB.
Proof. unfold compact_bw,compact_back. bounded_walk. Qed.
Lemma price_C : compact_bw endC imageC.
Proof. unfold compact_bw,compact_back. bounded_walk. Qed.
Lemma price_D : compact_bw endD imageD.
Proof. unfold compact_bw,compact_back. bounded_walk. Qed.
Lemma price_XX : forall k, compact_bw (rep (X++X) k) (rep (X++X) k).
Proof. apply compact_back_rep,compact_back_cat; apply compact_back_X. Qed.
Lemma price_suffix : forall b c d h t, 0<h -> valid t ->
    compact_bw (fullSuffix b c d h t) (fullImage b c d h t).
Proof.
  intros b c d h t H T.
  unfold fullSuffix,fullImage,dImage,dword. rewrite (app_assoc (xr h)).
  apply compact_back_cat; [apply price_XX|].
  apply compact_back_cat; [apply price_B|].
  apply compact_back_cat; [apply compact_back_rep,compact_back_P|].
  apply compact_back_cat; [apply price_C|].
  apply compact_back_cat; [apply price_XX|].
  apply compact_back_cat; [apply price_D|].
  apply compact_back_cat; [apply compact_back_block,H|apply compact_back_body,(valid_ready false _ T)].
Qed.
Lemma price_end : forall l r,
    way 12 (pl l haltBlock <{{B}} r) (stH,(l,S1,pr haltR r)).
Proof. paid_walk. Qed.
Theorem price_terminal : forall k a b c d h t, reachable k (terminal a b c d) h false t ->
    0<h -> way (k+12) Eblank (finalConfig a b c d h t).
Proof.
  intros k a b c d h t [T I] H. rewrite terminal_rearrange in I.
  eapply join;[exact I|]. eapply prepend;[apply compact_bounce|].
  eapply prepend;[apply (price_suffix b c d h t H T)|].
  unfold finalConfig,finalRight. rewrite pr_cat,pr_cat. apply price_end.
Qed.

Lemma cost_sweep : forall t v, below t v ->
    length (swept false v)<=length v*(2*t+8).
Proof.
  intros t v V. induction V;[cbn;lia|].
  cbn [swept]. destruct (endV false l);rewrite ?length_app,rep_size;
    change (length X) with 2;try change (length Vb) with 8;cbn [length];lia.
Qed.
Definition last_width t := 200+20*t+t*(2*t+8).
Lemma covered_end : forall t a b c d h v, below t v ->
   a<=t -> b<=t -> c<=t -> d<=t -> h<=t -> length v<=t ->
    covered (last_width t) (finalConfig a b c d h v).
Proof.
  intros t a b c d h v V A B C D H L.
  exists (rev (map tb (fixedL a))),(map tb (finalRight b c d h v)).
  split;[apply pl_list|]. split;[apply pr_list|].
  rewrite rev_length,!length_map. unfold fixedL,finalRight,fullImage,dImage.
  rewrite !length_app,!rep_size.
  change (length (midBits BP)) with 5. change (length P) with 5.
  change (length (X++X)) with 4. change (length nearLeft) with 10.
  change (length afterLeft) with 17. change (length haltR) with 12.
  change (length imageB) with 37. change (length imageC) with 23.
  change (length imageD) with 17. change (length X) with 2.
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
Definition bill k t := 2*(last_width t+(travel_cost k+12))+7.
Theorem ending : forall k a b c d h v t,
   reachable (travel_cost k) (terminal a b c d) h false v ->
   0<h -> below t v -> a<=t -> b<=t -> c<=t -> d<=t -> h<=t -> length v<=t ->
   exists n, run_Z champion n (preScore a b c d h v) /\
       preScore a b c d h v < n /\ n<=2^bill k t /\ halts_in championTM c0 (n-1).
Proof.
  intros k a b c d h v t T H V A B C D Y L.
  pose proof (price_terminal _ _ _ _ _ _ _ T H) as E.
  destruct (clock _ _ _ E ltac:(reflexivity) (covered_end _ _ _ _ _ _ _ V A B C D Y L)) as [n [G K]].
  pose proof (normalized_run _ _ G) as R.
  pose proof (normalize_ones _ _ (exact_preScore a b c d h v (proj1 T) H)) as W.
  assert (J:halted championTM (normalized (finalConfig a b c d h v))) by reflexivity.
  destruct (literal_end _ _ _ R J W) as [F P]. exists (S n). split;[exact F|].
  split;[exact P|]. split.
  - replace (S n) with (n+1) by lia. exact K.
  - replace (S n-1) with n by lia. eexists. split;[exact R|exact J].
Qed.
