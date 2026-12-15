(** The last B sweep meets four independent powers. The first is
    untouched. The next three are crossed before H reads a one. *)
From Split Require Export GEntry GEndWord.
Set Default Goal Selector "!".
Open Scope nat_scope.
Definition fixedL a := nearLeft ++ rep P a ++ afterLeft.
Definition haltR : bits := [true;false;true;true;true;false;true;false;true;false;true;false].
Definition imageB : bits := [true;false;true;false;true;false;true;false;true;false;false;true;true;true;false;true;false;true;false;true;false;true;false;true;false;true;false;false;true;true;true;false;false;true;true;true;false].
Definition imageC : bits := [false;true;true;true;false;false;true;true;true;false;false;true;true;true;false;true;false;true;false;true;false;true;false].
Definition imageD : bits := [true;false;true;false;true;false;true;false;true;false;true;false;false;true;true;true;false].
Definition dImage h t := (xr (h-1) ++ Vb) ++ swept false t.
Definition fullSuffix b c d h t :=
    rep (X++X) b ++ endB ++ rep P c ++ endC ++ rep (X++X) d ++ endD ++ dword h false t.
Definition fullImage b c d h t :=
    rep (X++X) b ++ imageB ++ rep (midBits BP) c ++ imageC ++
    rep (X++X) d ++ imageD ++ dImage h t.
Definition finalRight b c d h t := haltR ++ fullImage b c d h t ++ Jb.
Definition finalConfig a b c d h t : config :=
  (stH,(pl blank (fixedL a),S1,pr (finalRight b c d h t) blank)).
Lemma terminal_rearrange : forall a b c d h t,
    DD (pl blank (terminal a b c d)) h false t =
    pl (pl (pl blank (fixedL a)) haltBlock) (fullSuffix b c d h t) {{F}}> blank.
Proof.
  intros. unfold DD,terminal,fullSuffix,fixedL.
  rewrite !pl_cat. reflexivity.
Qed.

Definition bitScore (w:bits) := count1 (map tb w).
Lemma count1_cat : forall a b, count1 (a++b) = count1 a + count1 b.
Proof.
  induction a; intro b; [reflexivity|]. cbn [app count1]. rewrite IHa. lia.
Qed.
Lemma count1_rev : forall a, count1 (rev a)=count1 a.
Proof.
  induction a; [reflexivity|]. cbn [rev count1]. rewrite count1_cat,IHa.
  cbn [count1]. lia.
Qed.
Lemma bitScore_cat : forall a b, bitScore (a++b) = bitScore a + bitScore b.
Proof. intros. unfold bitScore. rewrite map_app. apply count1_cat. Qed.
Lemma bitScore_rep : forall a k, bitScore (rep a k) = k*bitScore a.
Proof.
  intros a k. induction k as [|k I]; [reflexivity|].
  cbn [rep]. rewrite bitScore_cat,I. reflexivity.
Qed.
Lemma score_pl_pr : forall q l r, ones (q,(pl blank l,S1,pr r blank))
    (bitScore l + 1 + bitScore r).
Proof.
  intros q l r. exists q,(rev (map tb l)),(map tb r),S1.
  split; [rewrite pl_list,pr_list;reflexivity|].
  rewrite count1_rev. unfold bitScore. cbn [sym_val]. lia.
Qed.

Definition counterSum := fold_right Nat.add 0.
Lemma swept_count : forall v, Forall (good 2) v -> v<>[] ->
    bitScore (swept false v) + 5 = counterSum v + 4*length v.
Proof.
  intros v T. induction T as [|a t [_ A] T I]; [contradiction|]. intros _.
  destruct t as [|x t].
  - change (bitScore (xr (a-1))+5=a+0+4*1). rewrite bitScore_rep.
    change (bitScore X) with 1. lia.
  - specialize (I ltac:(discriminate)).
    rewrite swept_cons by (intros N;discriminate).
    rewrite !bitScore_cat,bitScore_rep. change (bitScore X) with 1.
    change (bitScore Vb) with 5. unfold counterSum in *. cbn [fold_right length] in *. lia.
Qed.

Definition preScore a b c d h t :=
    66+3*a+2*b+3*c+2*d+h+4*length t+counterSum t.
Lemma score_large : forall a b c d h t, hd 0 t < preScore a b c d h t.
Proof. unfold preScore,counterSum. intros a b c d h [|x t];cbn [hd fold_right];lia. Qed.
Theorem exact_preScore : forall a b c d h t, valid t -> 0<h ->
    ones (finalConfig a b c d h t) (preScore a b c d h t).
Proof.
  intros a b c d h t T H.
  pose proof (valid_ready false _ T) as [K N].
  pose proof (swept_count t K ltac:(intro E0;subst t;exact T)) as I.
  pose proof (score_pl_pr stH (fixedL a) (finalRight b c d h t)) as S.
  replace (preScore a b c d h t) with
      (bitScore (fixedL a) + 1 + bitScore (finalRight b c d h t)); [exact S|].
  unfold fixedL,finalRight,fullImage,dImage.
  rewrite !bitScore_cat,!bitScore_rep.
  change (bitScore X) with 1. change (bitScore P) with 3.
  change (bitScore (X++X)) with 2. change (bitScore (midBits BP)) with 3.
  change (bitScore Vb) with 5. change (bitScore Jb) with 1.
  change (bitScore nearLeft) with 6. change (bitScore afterLeft) with 10.
  change (bitScore haltR) with 7.
  change (bitScore imageB) with 20.
  change (bitScore imageC) with 13.
  change (bitScore imageD) with 9.
  unfold preScore. lia.
Qed.
