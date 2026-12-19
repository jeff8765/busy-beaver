From UMeter Require Export Fast.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Local Notation "c ==! d" := (way 0 c d) (at level 40).
Local Notation "c ==[ k ]! d" := (way k c d) (at level 40).
Lemma compact_back_Xs : forall n, compact_bw (xr n) (xr n).
Proof. apply compact_back_rep,compact_back_X. Qed.
Lemma compact_back_block : forall a, 0<a -> compact_bw (xr a ++ W) (xr (a-1) ++ Vb).
Proof.
  intros [|a] H; [lia|]. replace (S a-1) with a by lia.
  rewrite rep_last,<-app_assoc. apply compact_back_cat; [apply compact_back_Xs|apply compact_back_XW].
Qed.
Lemma compact_back_body : forall z v, Forall (good 2) v -> compact_bw (body z v) (swept z v).
Proof.
  intros z v H. induction H as [|x t [E K] T I].
  - intros l r. constructor.
  - cbn [body swept]. destruct (endV z t); [apply compact_back_Xs|].
    rewrite !app_assoc. apply compact_back_cat; [apply compact_back_block;lia|exact I].
Qed.
Definition compact_prepared l h z v : config :=
  l {{F}}> pr (xr (h-1) ++ Vb) (pr (swept z v) (pr Jb blank)).
Lemma compact_prepare : forall credit l m h z v, 0<h -> Forall (good 2) v -> compact_turns credit l m ->
    DD l h z v ==[credit]! compact_prepared m h z v.
Proof.
  intros credit l m h z v H V T. unfold DD,dword,compact_prepared.
  rewrite app_assoc,pl_cat.
  eapply prepend; [apply compact_bounce|].
  eapply prepend; [apply compact_back_body,V|].
  eapply prepend; [apply compact_back_block,H|]. apply T.
Qed.

Lemma compact_go_Xs : forall n, Nat.even n=true -> compact_fw (xr n) (xr n).
Proof.
  intros n E. apply Nat.even_spec in E. destruct E as [k ->].
  induction k as [|k I].
  - intros l r. constructor.
  - replace (2*S k) with (2+2*k) by lia. rewrite rep_plus.
    apply compact_goes_cat; [exact compact_goes_XX|exact I].
Qed.
Lemma compact_go_even_block : forall a, good 2 a ->
    compact_fw (xr (a-1) ++ Vb) (xr (a-2) ++ W ++ xr 2).
Proof.
  intros a H. replace (a-1) with (a-2+1) by (destruct H;lia).
  rewrite rep_plus,<-app_assoc. apply compact_goes_cat.
  - apply compact_go_Xs,even_minus,H.
  - exact compact_goes_XV.
Qed.
Lemma compact_go_odd_block : forall h, Nat.odd h=true ->
    compact_fw (xr (h-1) ++ Vb) (xr (h+1) ++ Y ++ X).
Proof.
  intros h E. destruct (odd_minus h E) as [H K].
  replace (h+1) with (h-1+2) by lia. rewrite rep_plus,<-app_assoc.
  apply compact_goes_cat; [apply compact_go_Xs,K|exact compact_goes_V].
Qed.
Lemma compact_go_tail : forall a l, good 2 a ->
    l {{F}}> pr (xr (a-1)) (pr Jb blank) ==!
    pl l (xr (a-2) ++ W) {{F}}> blank.
Proof.
  intros a l H. replace (a-1) with (a-2+1) by (destruct H;lia).
  rewrite rep_plus,pr_cat,pl_cat.
  eapply prepend; [apply compact_go_Xs,even_minus,H|].
  assert (T : pr (xr 1) (pr Jb blank) = pr ((X++[false])++(X++[false])) blank).
  { cbn [rep X Jb app pr tb]. rewrite !blank0. reflexivity. }
  rewrite T. exact (compact_goes_cat F _ _ _ _ compact_goes_100 compact_goes_100 _ _).
Qed.

Lemma compact_finish_body : forall z v, readyV z v -> forall l,
    pl l (xr 2) {{F}}> pr (swept z v) (pr Jb blank) ==!
    pl l (body (negb z) (incV z v)) {{F}}> blank.
Proof.
  intros z v [V H]. induction V as [|a t K V I]; intro l.
  - specialize (H eq_refl). subst z. exact (compact_goes_J (pl l (xr 2)) blank).
  - destruct (endV z t) eqn:D.
    + destruct t as [|b t]; [|discriminate]. destruct z; [discriminate|].
      change (pl l (xr 2) {{F}}> pr (xr (a-1)) (pr Jb blank) ==!
        pl l (xr a ++ W ++ []) {{F}}> blank).
      eapply prepend; [apply compact_go_tail,K|].
      rewrite app_nil_r,!pl_cat,pl_xr. replace (2+(a-2)) with a by (destruct K;lia).
      constructor.
    + assert (T : guarded z t) by (intro L; subst t; destruct z; [reflexivity|discriminate]).
      rewrite swept_cons by exact T. replace (incV z (a::t)) with (a::incV z t) by (destruct z; reflexivity).
      rewrite body_cons by apply incV_guard.
      rewrite (app_assoc (xr (a-1))),pr_cat.
      eapply prepend; [apply compact_go_even_block,K|].
      rewrite !pl_cat,pl_xr. replace (2+(a-2)) with a by (destruct K;lia).
      apply I,T.
Qed.
Lemma compact_even_prepared : forall m h z v,
    good 2 h -> readyV z v ->
    compact_prepared m h z v ==! DD m (h-2) (negb z) (incV z v).
Proof.
  intros m h z v K V. unfold compact_prepared,DD,dword.
  eapply prepend; [apply compact_go_even_block,K|].
  rewrite !pl_cat. apply compact_finish_body,V.
Qed.
Theorem compact_even_pass : forall credit l m h z v,
    good 2 h -> readyV z v -> compact_turns credit l m ->
    DD l h z v ==[credit]! DD m (h-2) (negb z) (incV z v).
Proof.
  intros credit l m h z v K V T.
  eapply append_free; [apply compact_prepare; [destruct K;lia|apply V|exact T]|].
  apply compact_even_prepared;assumption.
Qed.

(** An odd head consumes the first exponent rather than passing a carry.
    For a final singleton with positive tail the new interior is empty. *)
Theorem compact_odd_interior : forall credit l m h z a t, Nat.odd h=true ->
    good 2 a -> readyV z t -> compact_turns credit l m ->
    DD l h z (a::t) ==[credit]!
    DD (pl m (xr (h+1) ++ Y)) (a-1) (negb z) (incV z t).
Proof.
  intros credit l m h z a t H K V T.
  eapply append_free; [apply compact_prepare; [apply odd_minus,H|constructor; [exact K|apply V]|exact T]|].
  unfold compact_prepared at 1. rewrite swept_cons by apply V.
  eapply prepend; [apply compact_go_odd_block,H|].
  rewrite (app_assoc (xr (a-1))),pr_cat.
  eapply prepend; [apply (compact_even_prepared _ a z t K V)|].
  rewrite (app_assoc (xr (h+1))),pl_cat.
  change (pl (pl m (xr (h+1) ++ Y)) X) with
    (pl (pl m (xr (h+1) ++ Y)) (xr 1)).
  rewrite DD_shift. replace (a-2+1) with (a-1) by (destruct K;lia). constructor.
Qed.
Theorem compact_odd_last : forall credit l m h a, Nat.odd h=true -> good 2 a -> compact_turns credit l m ->
    DD l h false [a] ==[credit]! DD (pl m (xr (h+1) ++ Y)) (a-1) true [].
Proof.
  intros credit l m h a H K T.
  eapply append_free; [apply compact_prepare; [apply odd_minus,H|constructor;[exact K|constructor]|exact T]|].
  unfold compact_prepared. eapply prepend; [apply compact_go_odd_block,H|].
  eapply prepend; [apply (compact_go_tail a _ K)|].
  unfold DD,dword. cbn [body]. rewrite app_nil_r.
  rewrite (app_assoc (xr (h+1))),!pl_cat.
  change (pl (pl (pl (pl m (xr (h+1))) Y) X) (xr (a-2))) with
    (pl (pl (pl (pl m (xr (h+1))) Y) (xr 1)) (xr (a-2))).
  rewrite pl_xr. replace (1+(a-2)) with (a-1) by (destruct K;lia). constructor.
Qed.
Theorem compact_odd_empty : forall credit l m h, Nat.odd h=true -> compact_turns credit l m ->
    DD l h true [] ==[credit]! pl m (xr (h+1) ++ Y ++ xr 2) {{F}}> blank.
Proof.
  intros credit l m h H T.
  eapply append_free; [apply compact_prepare; [apply odd_minus,H|constructor|exact T]|].
  unfold compact_prepared. eapply prepend; [apply compact_go_odd_block,H|].
  eapply prepend; [apply compact_goes_J|].
  rewrite !pl_cat. constructor.
Qed.
