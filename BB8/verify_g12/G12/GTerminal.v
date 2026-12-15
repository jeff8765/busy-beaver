(** The final leftward sweep. The last 1RZ scans a one. *)
From G12 Require Export GEntry GEndWord.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition haltBlock := X ++ [false] ++ W.
Definition haltR : bits := [true;true;true;false;true;true;true;false].

Lemma final_eight : forall l r,
    pl l haltBlock <{{B}} r ==>
    (stH,(l,S1,pr haltR r)).
Proof. intros. do 8 step. constructor. Qed.

Definition zImage n := xr (n-1) ++ midBits BP.
Definition dImage h t := (xr (h-1) ++ Vb) ++ swept true t.
Definition fullSuffix u h t := (xr u ++ Zb) ++ dword h true t.
Definition fullImage u h t := zImage u ++ dImage h t.

Lemma back_XZs : forall i, 0<i -> bw (xr i ++ Zb) (zImage i).
Proof.
  intros [|i] H; [lia|]. unfold zImage. replace (S i-1) with i by lia.
  rewrite rep_last,<-app_assoc. apply back_cat; [apply back_Xs|exact back_P].
Qed.
Lemma back_suffix : forall u h t, 0<u -> 0<h -> valid t ->
    bw (fullSuffix u h t) (fullImage u h t).
Proof.
  intros u h t U H T.
  unfold fullSuffix,fullImage,dImage,dword. rewrite (app_assoc (xr h)).
  apply back_cat; [apply back_XZs,U|].
  apply back_cat; [apply back_block,H|apply back_body,(valid_ready true _ T)].
Qed.

Definition finalRight u h t := haltR ++ fullImage u h t ++ Jb.
Definition finalConfig p u h t : config :=
  (stH,(pl blank (rep P p),S1,pr (finalRight u h t) blank)).
Lemma terminal_rearrange : forall p u h t,
    DD (pl blank (terminal p u)) h true t =
    pl (pl (pl blank (rep P p)) haltBlock) (fullSuffix u h t) {{F}}> blank.
Proof. intros. unfold DD,terminal,fullSuffix,haltBlock. rewrite !pl_cat. reflexivity. Qed.

Theorem sweep_to_halt : forall p u h t,
    live (terminal p u) h true t -> 0<u -> 0<h ->
    Eblank ==> finalConfig p u h t.
Proof.
  intros p u h t J U H. destruct (live_sound _ _ _ _ J) as [T I].
  rewrite terminal_rearrange in I.
  eapply evstep_trans; [exact I|].
  eapply evstep_trans; [apply bounce|].
  eapply evstep_trans; [apply (back_suffix u h t U H T)|].
  unfold finalConfig,finalRight. rewrite pr_cat,pr_cat.
  apply final_eight.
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
Lemma swept_count : forall v, Forall (good 2) v ->
    bitScore (swept true v) = counterSum v + 4*length v.
Proof.
  intros v T. induction T as [|a t [_ A] T I]; [reflexivity|].
  rewrite swept_cons by (intros _;reflexivity).
  rewrite !bitScore_cat,bitScore_rep. change (bitScore X) with 1.
  change (bitScore Vb) with 5. unfold counterSum in *. cbn [fold_right length] in *. lia.
Qed.
Lemma zimage_count : forall a, 0<a -> bitScore (zImage a)=a+2.
Proof.
  intros a A. unfold zImage. rewrite bitScore_cat,bitScore_rep.
  change (bitScore X) with 1. change (bitScore (midBits BP)) with 3. lia.
Qed.

(** 1RZ overwrites a one, so the two score conventions coincide. *)
Definition preScore p u h t := 3*p + u + h + 14 + 4*length t + counterSum t.
Lemma score_large : forall p u h t, hd 0 t < preScore p u h t.
Proof. unfold preScore,counterSum. intros p u h [|a t];cbn [hd fold_right];lia. Qed.
Theorem exact_preScore : forall p u h t, valid t -> 0<u -> 0<h ->
    ones (finalConfig p u h t) (preScore p u h t).
Proof.
  intros p u h t T U H.
  pose proof (valid_ready true _ T) as [K N].
  pose proof (swept_count t K) as I.
  pose proof (score_pl_pr stH (rep P p) (finalRight u h t)) as S.
  replace (preScore p u h t) with
      (bitScore (rep P p) + 1 + bitScore (finalRight u h t)); [exact S|].
  unfold finalRight,fullImage,dImage.
  rewrite !bitScore_cat,!bitScore_rep,(zimage_count _ U).
  change (bitScore X) with 1. change (bitScore P) with 3.
  change (bitScore haltR) with 6. change (bitScore Vb) with 5.
  change (bitScore Jb) with 1. unfold preScore. lia.
Qed.
