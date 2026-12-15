(** The final left turn and time bound in terms of the actual score.
    This proof counts the physical write into state Z. *)
From G12 Require Export ZCount ZRoute ZExact.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Local Opaque Nat.iter rounds source f evalR fin_fgh omega.

Lemma dense_x : forall n, length (xr n)=2*mass (xr n).
Proof.
  induction n;[reflexivity|]. cbn [rep]. rewrite length_app,mass_cat,IHn.
  change (length X) with 2. change (mass X) with 1. lia.
Qed.
Lemma dense_sweep : forall z v, length (swept z v)<=2*mass (swept z v).
Proof.
  intros z v. induction v as [|a v IH];[reflexivity|].
  cbn [swept]. destruct (endV z v).
  - rewrite dense_x;lia.
  - rewrite !length_app,!mass_cat,dense_x.
    change (length Vb) with 8. change (mass Vb) with 5. lia.
Qed.
Lemma dense_tape : forall h v, covered (2*preScore h v) (doneConfig h v).
Proof.
  intros h v. exists ([]:list Sym),(map tb (finalWord h v)).
  split;[reflexivity|]. split;[apply pr_list|]. rewrite length_map.
  cbn [length]. unfold preScore,finalWord,rightImage.
  rewrite !length_app,!mass_cat,dense_x.
  change (length terminalBits) with 10. change (mass terminalBits) with 7.
  change (length Vb) with 8. change (mass Vb) with 5.
  change (length Jb) with 2. change (mass Jb) with 1.
  pose proof (dense_sweep false v). lia.
Qed.

Lemma narrow_end : forall r, way 18 (pl blank stopWord <{{B}} r)
      (stH,(blank,S0,pr terminalBits r)).
Proof.
  intros. do 18 (eapply pay; [first [eapply @step_left;reflexivity|eapply @step_right;reflexivity]|]).
  apply way_refl.
Qed.

Lemma narrow_suffix : forall h v, 0<h -> valid v ->
    compact_bw (dword h false v) (rightImage h v).
Proof.
  intros h v H T. unfold rightImage,dword. rewrite (app_assoc (xr h)).
  apply compact_back_cat; [apply compact_back_block,H|apply compact_back_body,(valid_ready false _ T)].
Qed.
Lemma width_final : forall k h v, travel k stopWord h false v -> 0<h ->
    way (k*512+18) Eblank (doneConfig h v).
Proof.
  intros k h v [V R] H. unfold DD in R.
  eapply join;[exact R|].
  eapply prepend;[apply compact_bounce|].
  eapply prepend;[apply (narrow_suffix _ _ H V)|].
  unfold doneConfig,finalWord. rewrite pr_cat,pr_cat. apply narrow_end.
Qed.
Lemma normalized_run : forall n c, Eblank -[gm]->> n / c ->
    c0 -[championTM]->> n / normalized c.
Proof.
  intros n [q t] H.
  exact (perm_multistep _ _ _ champion_perm n E tape0 q (flip_tape t)
            (flip_multistep gm n _ _ H)).
Qed.

Lemma last_paid : exists k h v, travel k stopWord h false v /\ 0<h /\
                   k<=4*length v+7.
Proof.
  destruct last_checkpoint as [[|a v] [L R]];[cbn in L;lia|].
  assert (N:v<>[]) by (intro E;subst;cbn in L;lia).
  destruct (proj1 (proj1 R)) as [E A].
  pose proof (jump_expose _ 1 _ _ N R) as H.
  assert (D:Nat.even (a+2)=true).
  { apply Nat.even_spec in E. destruct E as [m E].
    apply Nat.even_spec. exists (m+1). lia. }
  pose proof (jump_go_even _ _ _ _ _ _ H ltac:(lia) D (compact_t_last0 0)) as R1.
  replace (a+2-2+0) with a in R1 by lia.
  pose proof (jump_go_tail _ _ _ _ _ _ R1 ltac:(lia) E (compact_t_last1 0)) as R2.
  eexists. eexists. eexists. split;[exact R2|]. split;[lia|].
  rewrite !length_app. cbn [length]. lia.
Qed.
Theorem clock_score : exists time score, run_Z champion time score /\
    time<=2^(1400*score).
Proof.
  destruct last_paid as [k [h [v [T [H K]]]]].
  pose proof (width_final k h v T H) as F0.
  destruct (clock _ _ _ F0 ltac:(reflexivity) (dense_tape h v)) as [n [U B]].
  pose proof (normalized_run n _ U) as R.
  pose proof (normalize_ones _ _ (score_done h v)) as W.
  assert (A:halted championTM (normalized (doneConfig h v))) by reflexivity.
  exists (S n),(S (preScore h v)). split;[apply count_last;exact (append_halt _ _ _ R A W)|].
  replace (S n) with (n+1) by lia.
  eapply Nat.le_trans;[exact B|]. apply Nat.pow_le_mono_r;[lia|].
  pose proof (score_all h v H (proj1 T)).
  lia.
Qed.
Print Assumptions clock_score.
