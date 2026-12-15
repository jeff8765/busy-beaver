(** Terminal B sweep in the common orientation. The entire right suffix
    survives at the halt, including the unbounded vector of counters. *)
From G12 Require Export GEntry.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition haltBlock := X ++ Y ++ Y ++ W.
Definition haltL : bits := [true;false;false;false].
Definition haltR : bits := [true;true;false;true;true;true;false].

Lemma final_seven : forall l r,
    pl l haltBlock <{{B}} r ==>
    (A,(pl l haltL,S0,pr haltR r)).
Proof. intros. do 7 step. constructor. Qed.

Definition zImage n := xr (n-1) ++ midBits BP.
Definition dImage h t := (xr (h-1) ++ Vb) ++ swept false t.
Definition fullSuffix u v k h t :=
  (xr u ++ Zb) ++ (xr v ++ Zb) ++ rep P k ++ dword h false t.
Definition fullImage u v k h t :=
  zImage u ++ zImage v ++ rep (midBits BP) k ++ dImage h t.

Lemma back_XZs : forall i, 0<i -> bw (xr i ++ Zb) (zImage i).
Proof.
  intros [|i] H; [lia|]. unfold zImage. replace (S i-1) with i by lia.
  rewrite rep_last,<-app_assoc. apply back_cat; [apply back_Xs|exact back_P].
Qed.
Lemma back_suffix : forall u v k h t, 0<u -> 0<v -> 0<h -> valid t ->
    bw (fullSuffix u v k h t) (fullImage u v k h t).
Proof.
  intros u v k h t U V H T.
  unfold fullSuffix,fullImage,dImage,dword. rewrite (app_assoc (xr h)).
  apply back_cat; [apply back_XZs,U|].
  apply back_cat; [apply back_XZs,V|].
  apply back_cat; [apply back_rep,back_P|].
  apply back_cat; [apply back_block,H|apply back_body,(valid_ready false _ T)].
Qed.

Definition finalLeft p := rep P p ++ haltL.
Definition finalRight u v k h t := haltR ++ fullImage u v k h t ++ Jb.
Definition finalConfig p u v k h t : config :=
  (A,(pl blank (finalLeft p),S0,pr (finalRight u v k h t) blank)).

Lemma terminal_rearrange : forall p u v k h t,
    DD (pl blank (terminal p u v k)) h false t =
    pl (pl (pl blank (rep P p)) haltBlock) (fullSuffix u v k h t) {{F}}> blank.
Proof. intros. unfold DD,terminal,fullSuffix,haltBlock. rewrite !pl_cat. reflexivity. Qed.

Theorem sweep_to_halt : forall p u v k h t,
    live (terminal p u v k) h false t -> 0<u -> 0<v -> 0<h ->
    Eblank ==> finalConfig p u v k h t.
Proof.
  intros p u v k h t J U V H. destruct (live_sound _ _ _ _ J) as [T I].
  rewrite terminal_rearrange in I.
  eapply evstep_trans; [exact I|].
  eapply evstep_trans; [apply bounce|].
  eapply evstep_trans; [apply (back_suffix u v k h t U V H T)|].
  unfold finalConfig,finalLeft,finalRight. rewrite pl_cat,pr_cat,pr_cat.
  apply final_seven.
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
Lemma score_pl_pr : forall q l r, ones (q,(pl blank l,S0,pr r blank))
    (bitScore l + bitScore r).
Proof.
  intros q l r. exists q,(rev (map tb l)),(map tb r),S0.
  split; [rewrite pl_list,pr_list;reflexivity|].
  rewrite count1_rev. unfold bitScore. cbn [sym_val]. lia.
Qed.

Definition counterSum := fold_right Nat.add 0.
Lemma swept_count : forall v, Forall (good 2) v -> v<>[] ->
    bitScore (swept false v)+1 = counterSum v + 4*(length v-1).
Proof.
  intros v T. induction T as [|a t [_ A] T I]; intro N; [contradiction|].
  destruct t as [|b t].
  - cbn [swept endV negb counterSum fold_right length]. rewrite bitScore_rep.
    change (bitScore X) with 1. lia.
  - specialize (I ltac:(discriminate)).
    rewrite swept_cons by discriminate.
    rewrite !bitScore_cat,bitScore_rep. change (bitScore X) with 1.
    change (bitScore Vb) with 5. unfold counterSum in *. cbn [fold_right length] in *. lia.
Qed.
Lemma zimage_count : forall a, 0<a -> bitScore (zImage a)=a+2.
Proof.
  intros a A. unfold zImage. rewrite bitScore_cat,bitScore_rep.
  change (bitScore X) with 1. change (bitScore (midBits BP)) with 3. lia.
Qed.

(** [preScore] excludes the last 1RZ write. The vector stores r+1. *)
Definition preScore p u v k h t :=
  3*(p+k) + u + v + 10 + h + 4*(vlevel false t+1) + counterSum t.
Lemma score_large : forall p u v k h t, vlevel false t < preScore p u v k h t.
Proof. unfold preScore. intros. lia. Qed.
Theorem exact_preScore : forall p u v k h t, valid t -> 0<u -> 0<v -> 0<h ->
    ones (finalConfig p u v k h t) (preScore p u v k h t).
Proof.
  intros p u v k h t T U V H.
  pose proof (valid_ready false _ T) as [K N].
  assert (J : t<>[]) by (intros C0;discriminate (N C0)).
  pose proof (swept_count t K J) as I.
  pose proof (score_pl_pr A (finalLeft p) (finalRight u v k h t)) as S.
  replace (preScore p u v k h t) with
      (bitScore (finalLeft p) + bitScore (finalRight u v k h t)); [exact S|].
  unfold finalLeft,finalRight,fullImage,dImage.
  rewrite !bitScore_cat,!bitScore_rep,(zimage_count _ U),(zimage_count _ V).
  change (bitScore X) with 1. change (bitScore P) with 3.
  change (bitScore (midBits BP)) with 3. change (bitScore haltL) with 1.
  change (bitScore haltR) with 5. change (bitScore Vb) with 5.
  change (bitScore Jb) with 1. unfold preScore,vlevel. lia.
Qed.
