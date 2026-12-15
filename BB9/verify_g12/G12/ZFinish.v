(** When only three blocks remain the machine runs left off the
    positive part of the tape. The untouched counter provides the score. *)
From G12 Require Export ZRise GEndpoint.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition terminalBits : bits :=
  [true;true;true;false;false;true;true;true;true;false].
Lemma last_eighteen : forall r,
    pl blank stopWord <{{B}} r ==> (stH,(blank,S0,pr terminalBits r)).
Proof. intros. do 18 step. constructor. Qed.

Definition rightImage h v := (xr (h-1) ++ Vb) ++ swept false v.
Definition finalWord h v := terminalBits ++ rightImage h v ++ Jb.
Definition doneConfig h v : config := (stH,(blank,S0,pr (finalWord h v) blank)).
Lemma suffix_sweep : forall h v, 0<h -> valid v ->
    bw (dword h false v) (rightImage h v).
Proof.
  intros h v H T. unfold rightImage,dword. rewrite (app_assoc (xr h)).
  apply back_cat; [apply back_block,H|apply back_body,(valid_ready false _ T)].
Qed.
Theorem end_run : forall h v, path stopWord h false v -> 0<h ->
    Eblank ==> doneConfig h v.
Proof.
  intros h v [V R] H. unfold DD in R.
  eapply evstep_trans; [exact R|].
  eapply evstep_trans; [apply bounce|].
  eapply evstep_trans; [apply (suffix_sweep _ _ H V)|].
  unfold doneConfig,finalWord. rewrite pr_cat,pr_cat. apply last_eighteen.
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
Lemma plenty : forall h v, h+1<preScore h v.
Proof.
  intros. unfold preScore,finalWord,rightImage. rewrite !mass_cat,mass_x.
  change (mass Vb) with 5. lia.
Qed.
Lemma score_done : forall h v, ones (doneConfig h v) (preScore h v).
Proof.
  intros h v. exists stH,([]:list Sym),(map tb (finalWord h v)),S0.
  split; [unfold doneConfig;rewrite pr_list;reflexivity|reflexivity].
Qed.
Theorem final_bound : forall b, last_at_least b -> champion_above b.
Proof.
  intros b [h [v [J [H K]]]].
  destruct (normalize_run _ (end_run h v J H)) as [n R].
  pose proof (normalize_ones _ _ (score_done h v)) as W0.
  assert (T:halted championTM (normalized (doneConfig h v))) by reflexivity.
  exists n,(normalized (doneConfig h v)),(preScore h v).
  split; [exact R|]. split; [exact T|]. split; [exact W0|].
  pose proof (plenty h v). pose proof (time_gap _ _ _ R T W0). lia.
Qed.
Print Assumptions final_bound.
