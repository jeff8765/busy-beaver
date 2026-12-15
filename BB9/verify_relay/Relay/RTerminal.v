(** The empty cap has just three bits, 110. After the last sweep
    the machine reads zero in I five steps later. *)
From Relay Require Export RLink GChampion.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque f Nat.iter big evalR omega.

Definition terminalBits : bits := [false;true;true;true;false].
Lemma last_five : forall r,
    pl blank Zb <{{B}} r ==> (stI,(blank,S0,pr terminalBits r)).
Proof. intros. do 5 step. constructor. Qed.

Definition rightImage h z v := (xr (h-1) ++ Vb) ++ swept z v.
Definition finalWord h z v := terminalBits ++ rightImage h z v ++ Jb.
Definition doneConfig h z v : config := (stI,(blank,S0,pr (finalWord h z v) blank)).
Lemma suffix_sweep : forall h z v, 0<h -> valid v ->
    bw (dword h z v) (rightImage h z v).
Proof.
  intros h z v H T. unfold rightImage,dword. rewrite (app_assoc (xr h)).
  apply back_cat; [apply back_block,H|apply back_body,(valid_ready z _ T)].
Qed.
Theorem end_run : forall h z v, path Zb h z v -> 0<h ->
    Fblank ==> doneConfig h z v.
Proof.
  intros h z v [V R] H. unfold DD in R.
  eapply evstep_trans; [exact R|].
  eapply evstep_trans; [apply bounce|].
  eapply evstep_trans; [apply (suffix_sweep _ _ _ H V)|].
  unfold doneConfig,finalWord. rewrite pr_cat,pr_cat. apply last_five.
Qed.

Definition mass (w:bits) := count1 (map tb w).
Definition preScore h z v := mass (finalWord h z v).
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
Lemma plenty : forall h z b t, b<preScore h z (b::t).
Proof.
  intros. unfold preScore,finalWord,rightImage. rewrite !mass_cat,mass_x.
  change (mass Vb) with 5. cbn [swept].
  destruct (endV z t).
  - rewrite mass_x. lia.
  - rewrite !mass_cat,mass_x. lia.
Qed.
Lemma score_done : forall h z v, ones (doneConfig h z v) (preScore h z v).
Proof.
  intros h z v. exists stI,([]:list Sym),(map tb (finalWord h z v)),S0.
  split; [unfold doneConfig;rewrite pr_list;reflexivity|reflexivity].
Qed.
Theorem final_bound : forall k m, position 2 m -> 2<=k -> k+2<=prev m -> champion_above k.
Proof.
  intros k m P0 K L.
  destruct (use_cap 0 m P0) as [H [a [b [t [J [_ [V _]]]]]]].
  destruct P0 as [U [D _]].
  set (h:=height (flag m) (front m-2) (next m)) in *.
  set (z:=flag m) in *.
  set (v:=a::b::t) in *.
  destruct (normalize_run _ (end_run h z v J ltac:(destruct H;lia))) as [n R].
  pose proof (normalize_ones _ _ (score_done h z v)) as W0.
  assert (T:halted championTM (normalized (doneConfig h z v))) by reflexivity.
  exists n,(normalized (doneConfig h z v)),(preScore h z v).
  split; [exact R|]. split; [exact T|]. split; [exact W0|].
  pose proof (plenty h z a (b::t)) as B0. fold v in B0.
  pose proof (time_gap _ _ _ R T W0).
  pose proof (big_exp (width m) k K ltac:(lia)). pose proof (omega_steep k K). lia.
Qed.
