(** The low twelve decimal digits of the number of ones, including Z.
    This computation uses the exact terminal word and the whole vector. *)
From G12 Require Export ZIndex.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque Nat.iter rounds f Qz Mz.

Lemma swept_mass : forall v, Forall (good 2) v -> v<>[] ->
    mass (swept false v)+5=sumv v+4*length v.
Proof.
  induction v as [|a v IH];intros H N;[contradiction|].
  inversion H as [|b w [_ A] F]; subst.
  destruct v as [|b v].
  - change (mass (xr (a-1))+5=a+0+4*1). rewrite mass_x. lia.
  - rewrite swept_cons by discriminate. rewrite !mass_cat,mass_x. change (mass Vb) with 5.
    specialize (IH F ltac:(discriminate)). cbn [sumv length] in *. lia.
Qed.
Lemma score_all : forall h v, 0<h -> valid v ->
    S (preScore h v)=h+sumv v+4*length v+8.
Proof.
  intros h v H V. pose proof (proj1 (valid_ready false _ V)) as W.
  assert (N:v<>[]) by (intro E;subst v;contradiction).
  pose proof (swept_mass _ W N).
  unfold preScore,finalWord,rightImage. rewrite !mass_cat,mass_x.
  change (mass terminalBits) with 7. change (mass Vb) with 5. change (mass Jb) with 1. lia.
Qed.
Lemma sum_cat : forall l r, sumv (l++r)=sumv l+sumv r.
Proof.
  induction l as [|a l IH]; intro r;[reflexivity|]. cbn [sumv app]. rewrite IH. lia.
Qed.
Lemma last_ones : forall j, column 3 j ->
    exists time score v, run_Z champion time score /\ striped (S j) v /\
                       score=sumv v+4*(j+1)+27.
Proof.
  intros j [[|a v] [R [V Y]]];[contradiction|].
  pose proof (striped_len _ _ V) as L. cbn [length] in L.
  assert (N:v<>[]) by (intro E;rewrite E in L;cbn in L;lia).
  destruct (proj1 (proj1 R)) as [E A].
  pose proof (expose 1 _ _ N R) as H.
  assert (D:Nat.even (a+2)=true).
  { apply Nat.even_spec in E. destruct E as [m E].
    apply Nat.even_spec. exists (m+1). lia. }
  pose proof (ZLoop.go_even _ _ _ _ _ H ltac:(lia) D (t_last0 0)) as R1.
  replace (a+2-2+0) with a in R1 by lia.
  pose proof (ZLoop.go_tail _ _ _ _ _ R1 ltac:(lia) E (t_last1 0)) as R2.
  set (h:=a-2+1) in *. set (w:=(v++[4;4])++[4]) in *.
  assert (P:0<h) by (unfold h;lia).
  destruct (normalize_run _ (end_run h w R2 P)) as [n U].
  pose proof (normalize_ones _ _ (score_done h w)) as W.
  assert (T:halted championTM (normalized (doneConfig h w))) by reflexivity.
  exists (S n),(S (preScore h w)),(a::v).
  split;[apply count_last;exact (append_halt _ _ _ U T W)|]. split;[exact V|].
  rewrite (score_all _ _ P (proj1 R2)). unfold w,h. rewrite !sum_cat,!length_app.
  cbn [sumv length]. lia.
Qed.

Open Scope Z_scope.
Definition last12 := 152938062305.
Lemma base_digits : (jlast+1)*(40*Qz-jlast-2)+27 =
     last12+136699734880344245595*decimal.
Proof. reflexivity. Qed.
Lemma decimal_factor : Mz=8503056*decimal. Proof. reflexivity. Qed.
Lemma printed_digits : forall j score:Z, forall t u,
    j=jlast+decimal*t -> score=(j+1)*(40*Qz-j-2)+27+Mz*u ->
    score mod decimal=last12.
Proof.
  intros j score t u J S0.
  set (k:=136699734880344245595+t*(40*Qz-2*jlast-3)-decimal*t*t+8503056*u).
  assert (E:score=last12+k*decimal).
  { rewrite S0,J,decimal_factor. unfold k.
    replace last12 with ((jlast+1)*(40*Qz-jlast-2)+27-136699734880344245595*decimal)
      by (rewrite base_digits;ring). ring. }
  rewrite E,Z.mod_add by discriminate. apply Z.mod_small. unfold last12,decimal. lia.
Qed.

Open Scope nat_scope.
Theorem countdown_digits :
   exists time score, run_Z champion time score /\
     diagonal rounds<score /\ score<time /\
     (Z.of_nat score mod 1000000000000=152938062305)%Z.
Proof.
  destruct last_column as [j [C0 K]]. destruct (last_index _ K) as [t T].
  destruct (last_ones _ C0) as [time [score [v [R [V W]]]]].
  destruct (stripe_sum _ _ V) as [u D].
  destruct exact_rounds_Z as [n [count [X [A [B _]]]]].
  destruct (run_Z_unique _ _ _ _ _ R X) as [F G]. subst n count.
  exists time,score. split;[exact R|]. split;[exact A|]. split;[lia|].
  apply (printed_digits _ _ t u T).
  rewrite W,!Nat2Z.inj_add,Nat2Z.inj_mul,Nat2Z.inj_add,D,Nat2Z.inj_succ.
  change (Z.of_nat 1) with 1%Z. change (Z.of_nat 4) with 4%Z.
  change (Z.of_nat 27) with 27%Z. ring.
Qed.
Check countdown_digits.
Print Assumptions countdown_digits.
