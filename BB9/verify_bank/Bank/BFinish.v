(** With no P blocks left, the next attempted return reaches A on
    a zero. Seven ordinary steps suffice after the counter sweep. *)
From Bank Require Export BLoad GChampion.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition terminalBits : bits := [true;true;false;true;true;true;false].
Lemma last_seven : forall r,
    pl blank W <{{B}} r ==> (A,(blank,S0,pr terminalBits r)).
Proof. intros. do 7 step. constructor. Qed.

Definition rightImage h v := (xr (h-1) ++ Vb) ++ swept false v.
Definition finalWord h v := terminalBits ++ rightImage h v ++ Jb.
Definition doneConfig h v : config := (A,(blank,S0,pr (finalWord h v) blank)).
Lemma suffix_sweep : forall h v, 0<h -> valid v ->
    bw (dword h false v) (rightImage h v).
Proof.
  intros h v H T. unfold rightImage,dword. rewrite (app_assoc (xr h)).
  apply back_cat; [apply back_block,H|apply back_body,(valid_ready false _ T)].
Qed.
Theorem end_run : forall h v, path W h false v -> 0<h ->
    Iblank ==> doneConfig h v.
Proof.
  intros h v [V R] H. unfold DD in R.
  eapply evstep_trans; [exact R|].
  eapply evstep_trans; [apply bounce|].
  eapply evstep_trans; [apply (suffix_sweep _ _ H V)|].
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
Theorem final_bound : forall x, terminal x -> champion_above x.
Proof.
  intros x [h [b [t [J [H K]]]]].
  destruct (normalize_run _ (end_run h (b::t) J H)) as [n R].
  pose proof (normalize_ones _ _ (score_done h (b::t))) as W0.
  assert (T:halted championTM (normalized (doneConfig h (b::t)))) by reflexivity.
  exists n,(normalized (doneConfig h (b::t))),(preScore h (b::t)).
  split; [exact R|]. split; [exact T|]. split; [exact W0|].
  pose proof (plenty h b t). pose proof (time_gap _ _ _ R T W0). lia.
Qed.
Theorem bank_above : champion_above (diagonal r3).
Proof. exact (final_bound _ from_blank). Qed.
Theorem bank_result :
  exists time score, G12.GEndpoint.run_Z champion time score /\
    diagonal (omega (omega (omega 36))) < score /\ score+2 <= time /\
    (forall m count, G12.GEndpoint.run_Z champion m count -> m=time /\ count=score).
Proof. exact (counted_conclusions _ bank_above). Qed.
Theorem bank_explicit :
  exists time score, G12.GEndpoint.run_Z champion time score /\
    let F := fun n => fin_fgh n n in
    let K := F (F (F 36)) in
    Nat.iter K F K < score /\ score < time.
Proof.
  destruct bank_result as [n [s [R [S0 [H U]]]]].
  exists n,s. split;[exact R|]. split;[exact S0|lia].
Qed.
Theorem BB9_lower : forall B,
  (forall tm n, halts_in tm c0 n -> n<=B) -> diagonal r3 < B.
Proof.
  intros B H. destruct (champion_conclusions _ bank_above) as [[n R0] [T _]].
  exact (Nat.lt_le_trans _ _ _ (T n R0) (H _ _ R0)).
Qed.
Print champion.
Check bank_result.
Print Assumptions bank_result.
Print Assumptions bank_explicit.
Print Assumptions BB9_lower.
