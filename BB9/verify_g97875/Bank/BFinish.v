(** With no P blocks left, the next attempted return reaches A on
    a zero. Seven ordinary steps suffice after the counter sweep. *)
From Bank Require Export BSeed GEndpoint BCount.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition terminalBits : bits := [true;true;false;true;true;true;false].
Lemma last_seven : forall r,
    way 0 (pl blank W <{{B}} r) (A,(blank,S0,pr terminalBits r)).
Proof. bounded_walk. Qed.

Definition rightImage h v := (xr (h-1) ++ Vb) ++ swept false v.
Definition finalWord h v := terminalBits ++ rightImage h v ++ Jb.
Definition doneConfig h v : config := (A,(blank,S0,pr (finalWord h v) blank)).
Lemma suffix_sweep : forall h v, 0<h -> valid v ->
    compact_bw (dword h false v) (rightImage h v).
Proof.
  intros h v H T. unfold rightImage,dword. rewrite (app_assoc (xr h)).
  apply compact_back_cat; [apply compact_back_block,H|apply compact_back_body,(valid_ready false _ T)].
Qed.
Theorem end_run : forall h v, path W h false v -> 0<h ->
    way 0 firstT (doneConfig h v).
Proof.
  intros h v [V R] H. unfold DD in R.
  eapply prepend; [exact R|].
  eapply prepend; [apply compact_bounce|].
  eapply prepend; [apply (suffix_sweep _ _ H V)|].
  unfold doneConfig,finalWord. rewrite pr_cat,pr_cat. apply last_seven.
Qed.

Definition mass (w:bits) := count1 (map tb w).
Definition preScore h v := mass (finalWord h v).
Lemma mass_cat : forall a b, mass (a++b)=mass a+mass b.
Proof.
  induction a as [|x a I];[reflexivity|]. intros b.
  unfold mass in *. cbn [map app count1]. rewrite I. lia.
Qed.
Lemma mass_x : forall n, mass (xr n)=n.
Proof.
  induction n as [|n I]; [reflexivity|].
  cbn [rep]. rewrite mass_cat,I. reflexivity.
Qed.
Lemma plenty : forall h b t, b<preScore h (b::t).
Proof.
  intros. unfold preScore,finalWord,rightImage. rewrite !mass_cat,mass_x.
  change (mass Vb) with 5. cbn [swept].
  destruct (endV false t).
  - rewrite mass_x. lia.
  - rewrite !mass_cat,mass_x. lia.
Qed.
Lemma score_done : forall h v, ones (doneConfig h v) (preScore h v).
Proof.
  intros h v. exists A,([]:list Sym),(map tb (finalWord h v)),S0.
  split; [unfold doneConfig;rewrite pr_list;reflexivity|reflexivity].
Qed.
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
  change (length terminalBits) with 7. change (mass terminalBits) with 5.
  change (length Vb) with 8. change (mass Vb) with 5.
  change (length Jb) with 2. change (mass Jb) with 1.
  pose proof (dense_sweep false v). lia.
Qed.

Theorem time_certificate : forall h v, path W h false v -> 0<h ->
    exists n, c0 -[championTM]->> n / normalized (doneConfig h v) /\
        n+1<=1373+2^(4*preScore h v+7).
Proof.
  intros h v R H.
  destruct (clock 0 firstT _ _ ltac:(exact I) (end_run _ _ R H) ltac:(reflexivity)
              (dense_tape h v)) as [k [T B0]].
  exists (1373+k). split.
  - apply normalized_run. eapply multistep_trans; [exact blank_to_T|exact T].
  - replace (4*preScore h v+7) with (2*(2*preScore h v+0)+7) by lia.
    rewrite <- Nat.add_assoc. apply Nat.add_le_mono_l. exact B0.
Qed.

Theorem final_score : forall h v, path W h false v -> 0<h ->
    exists time, run_Z champion time (S (preScore h v)) /\
        S (preScore h v)+2<=time /\ time<=1373+2^(4*preScore h v+7).
Proof.
  intros h v R H.
  destruct (time_certificate _ _ R H) as [n [T K]].
  pose proof (normalize_ones _ _ (score_done h v)) as W0.
  assert (J:halted championTM (normalized (doneConfig h v))) by reflexivity.
  exists (S n). split;[apply count_last;exact (append_halt _ _ _ T J W0)|].
  pose proof (time_gap _ _ _ T J W0). split; [lia|].
  rewrite Nat.add_1_r in K. exact K.
Qed.
