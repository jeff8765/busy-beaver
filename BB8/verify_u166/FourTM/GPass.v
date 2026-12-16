(** One full sweep on a D word. On the outward path every positive
    X^a W block loses a single X and changes W to V. The return path
    carries two Xs through each even block. *)
From G12 Require Export GAdmissible.
From FourTM Require Export GTurn.
Set Default Goal Selector "!".
Open Scope nat_scope.

Notation xr := (rep X).

Definition incV (z:bool) (v:list nat) := if z then v++[4] else v.
Definition endV (z:bool) (w:list nat) :=
  match w with [] => negb z | _ => false end.
Fixpoint body (z:bool) (w:list nat) : bits :=
  match w with
  | [] => []
  | a::t => if endV z t then xr (a-1)
            else xr a ++ W ++ body z t
  end.
Fixpoint swept (z:bool) (w:list nat) : bits :=
  match w with
  | [] => []
  | a::t => if endV z t then xr (a-1)
            else xr (a-1) ++ Vb ++ swept z t
  end.
Definition dword h z v := xr h ++ W ++ body z v.
Definition DD (l:side) h z v : config := pl l (dword h z v) {{F}}> blank.
Definition guarded (z:bool) (v:list nat) := v=[] -> z=true.
Definition readyV z v := Forall (good 2) v /\ guarded z v.

Lemma valid_ready : forall z w, valid w -> readyV z w.
Proof.
  intros z [|x w] H; [contradiction|]. destruct H as [V T].
  split; [constructor; [exact V|exact (good_forall 2 4 _ ltac:(lia) T)]|].
  discriminate.
Qed.
Lemma endV_false : forall z v, guarded z v -> endV z v=false.
Proof. intros [] [] H; try reflexivity. discriminate (H eq_refl). Qed.
Lemma incV_guard : forall z v, guarded (negb z) (incV z v).
Proof. intros [] v H; [|reflexivity]. apply app_eq_nil in H as [_ H]. discriminate. Qed.
Lemma body_cons : forall z a v, guarded z v ->
    body z (a::v) = xr a ++ W ++ body z v.
Proof. intros. cbn [body]. rewrite endV_false; auto. Qed.
Lemma swept_cons : forall z a v, guarded z v ->
    swept z (a::v) = xr (a-1) ++ Vb ++ swept z v.
Proof. intros. cbn [swept]. rewrite endV_false; auto. Qed.
Lemma DD_cons : forall l h z a v, guarded z v ->
    DD l h z (a::v) = DD (pl l (xr h ++ W)) a z v.
Proof.
  intros l h z a v H. unfold DD,dword. rewrite body_cons by exact H.
  repeat rewrite pl_cat. reflexivity.
Qed.
Lemma DD_shift : forall l i h z v,
    DD (pl l (xr i)) h z v = DD l (h+i) z v.
Proof.
  intros. unfold DD,dword. rewrite (Nat.add_comm h),rep_plus.
  repeat rewrite pl_cat. reflexivity.
Qed.

Lemma back_Xs : forall n, bw (xr n) (xr n).
Proof. apply back_rep,back_X. Qed.
Lemma back_block : forall a, 0<a -> bw (xr a ++ W) (xr (a-1) ++ Vb).
Proof.
  intros [|a] H; [lia|]. replace (S a-1) with a by lia.
  rewrite rep_last,<-app_assoc. apply back_cat; [apply back_Xs|apply back_XW].
Qed.
Lemma back_body : forall z v, Forall (good 2) v -> bw (body z v) (swept z v).
Proof.
  intros z v H. induction H as [|x t [E K] T I].
  - intros l r. constructor.
  - cbn [body swept]. destruct (endV z t); [apply back_Xs|].
    rewrite !app_assoc. apply back_cat; [apply back_block;lia|exact I].
Qed.
Definition prepared l h z v : config :=
  l {{F}}> pr (xr (h-1) ++ Vb) (pr (swept z v) (pr Jb blank)).
Lemma prepare : forall l m h z v, 0<h -> Forall (good 2) v -> turns l m ->
    DD l h z v ==> prepared m h z v.
Proof.
  intros l m h z v H V T. unfold DD,dword,prepared.
  rewrite app_assoc,pl_cat.
  eapply evstep_trans; [apply bounce|].
  eapply evstep_trans; [apply back_body,V|].
  eapply evstep_trans; [apply back_block,H|]. apply T.
Qed.

Lemma go_Xs : forall n, Nat.even n=true -> fw (xr n) (xr n).
Proof.
  intros n E. apply Nat.even_spec in E. destruct E as [k ->].
  induction k as [|k I].
  - intros l r. constructor.
  - replace (2*S k) with (2+2*k) by lia. rewrite rep_plus.
    apply goes_cat; [exact goes_XX|exact I].
Qed.
Lemma even_minus : forall a, good 2 a -> Nat.even (a-2)=true.
Proof. intros. apply (good_m2 2 a H). Qed.
Lemma odd_minus : forall h, Nat.odd h=true ->
    0<h /\ Nat.even (h-1)=true.
Proof.
  intros h E. apply Nat.odd_spec in E. destruct E as [k ->].
  split; [lia|apply Nat.even_spec;exists k;lia].
Qed.
Lemma odd_of_even : forall a, good 2 a -> Nat.odd (a-1)=true.
Proof.
  intros a [E H]. apply Nat.even_spec in E. destruct E as [k ->].
  apply Nat.odd_spec. exists (k-1). lia.
Qed.
Lemma go_even_block : forall a, good 2 a ->
    fw (xr (a-1) ++ Vb) (xr (a-2) ++ W ++ xr 2).
Proof.
  intros a H. replace (a-1) with (a-2+1) by (destruct H;lia).
  rewrite rep_plus,<-app_assoc. apply goes_cat.
  - apply go_Xs,even_minus,H.
  - exact goes_XV.
Qed.
Lemma go_odd_block : forall h, Nat.odd h=true ->
    fw (xr (h-1) ++ Vb) (xr (h+1) ++ Y ++ X).
Proof.
  intros h E. destruct (odd_minus h E) as [H K].
  replace (h+1) with (h-1+2) by lia. rewrite rep_plus,<-app_assoc.
  apply goes_cat; [apply go_Xs,K|exact goes_V].
Qed.
Lemma go_tail : forall a l, good 2 a ->
    l {{F}}> pr (xr (a-1)) (pr Jb blank) ==>
    pl l (xr (a-2) ++ W) {{F}}> blank.
Proof.
  intros a l H. replace (a-1) with (a-2+1) by (destruct H;lia).
  rewrite rep_plus,pr_cat,pl_cat.
  eapply evstep_trans; [apply go_Xs,even_minus,H|].
  assert (T : pr (xr 1) (pr Jb blank) = pr ((X++[false])++(X++[false])) blank).
  { cbn [rep X Jb app pr tb]. rewrite !blank0. reflexivity. }
  rewrite T. exact (goes_cat F _ _ _ _ goes_100 goes_100 _ _).
Qed.

Lemma pl_xr : forall l i j, pl (pl l (xr i)) (xr j) = pl l (xr (i+j)).
Proof. intros. rewrite rep_plus,pl_cat. reflexivity. Qed.
Lemma finish_body : forall z v, readyV z v -> forall l,
    pl l (xr 2) {{F}}> pr (swept z v) (pr Jb blank) ==>
    pl l (body (negb z) (incV z v)) {{F}}> blank.
Proof.
  intros z v [V H]. induction V as [|a t K V I]; intro l.
  - specialize (H eq_refl). subst z. exact (goes_J (pl l (xr 2)) blank).
  - destruct (endV z t) eqn:D.
    + destruct t as [|b t]; [|discriminate]. destruct z; [discriminate|].
      change (pl l (xr 2) {{F}}> pr (xr (a-1)) (pr Jb blank) ==>
        pl l (xr a ++ W ++ []) {{F}}> blank).
      eapply evstep_trans; [apply go_tail,K|].
      rewrite app_nil_r,!pl_cat,pl_xr. replace (2+(a-2)) with a by (destruct K;lia).
      constructor.
    + assert (T : guarded z t) by (intro L; subst t; destruct z; [reflexivity|discriminate]).
      rewrite swept_cons by exact T. replace (incV z (a::t)) with (a::incV z t) by (destruct z; reflexivity).
      rewrite body_cons by apply incV_guard.
      rewrite (app_assoc (xr (a-1))),pr_cat.
      eapply evstep_trans; [apply go_even_block,K|].
      rewrite !pl_cat,pl_xr. replace (2+(a-2)) with a by (destruct K;lia).
      apply I,T.
Qed.
Lemma even_prepared : forall m h z v,
    good 2 h -> readyV z v ->
    prepared m h z v ==> DD m (h-2) (negb z) (incV z v).
Proof.
  intros m h z v K V. unfold prepared,DD,dword.
  eapply evstep_trans; [apply go_even_block,K|].
  rewrite !pl_cat. apply finish_body,V.
Qed.
Theorem even_pass : forall l m h z v,
    good 2 h -> readyV z v -> turns l m ->
    DD l h z v ==> DD m (h-2) (negb z) (incV z v).
Proof.
  intros l m h z v K V T.
  eapply evstep_trans; [apply prepare; [destruct K;lia|apply V|exact T]|].
  apply even_prepared;assumption.
Qed.

(** An odd head consumes the first exponent rather than passing a carry.
    For a final singleton with positive tail the new interior is empty. *)
Theorem odd_interior : forall l m h z a t, Nat.odd h=true ->
    good 2 a -> readyV z t -> turns l m ->
    DD l h z (a::t) ==>
    DD (pl m (xr (h+1) ++ Y)) (a-1) (negb z) (incV z t).
Proof.
  intros l m h z a t H K V T.
  eapply evstep_trans; [apply prepare; [apply odd_minus,H|constructor; [exact K|apply V]|exact T]|].
  unfold prepared at 1. rewrite swept_cons by apply V.
  eapply evstep_trans; [apply go_odd_block,H|].
  rewrite (app_assoc (xr (a-1))),pr_cat.
  eapply evstep_trans; [apply (even_prepared _ a z t K V)|].
  rewrite (app_assoc (xr (h+1))),pl_cat.
  change (pl (pl m (xr (h+1) ++ Y)) X) with
    (pl (pl m (xr (h+1) ++ Y)) (xr 1)).
  rewrite DD_shift. replace (a-2+1) with (a-1) by (destruct K;lia). constructor.
Qed.
Theorem odd_last : forall l m h a, Nat.odd h=true -> good 2 a -> turns l m ->
    DD l h false [a] ==> DD (pl m (xr (h+1) ++ Y)) (a-1) true [].
Proof.
  intros l m h a H K T.
  eapply evstep_trans; [apply prepare; [apply odd_minus,H|constructor;[exact K|constructor]|exact T]|].
  unfold prepared. eapply evstep_trans; [apply go_odd_block,H|].
  eapply evstep_trans; [apply (go_tail a _ K)|].
  unfold DD,dword. cbn [body]. rewrite app_nil_r.
  rewrite (app_assoc (xr (h+1))),!pl_cat.
  change (pl (pl (pl (pl m (xr (h+1))) Y) X) (xr (a-2))) with
    (pl (pl (pl (pl m (xr (h+1))) Y) (xr 1)) (xr (a-2))).
  rewrite pl_xr. replace (1+(a-2)) with (a-1) by (destruct K;lia). constructor.
Qed.
Theorem odd_empty : forall l m h, Nat.odd h=true -> turns l m ->
    DD l h true [] ==> pl m (xr (h+1) ++ Y ++ xr 2) {{F}}> blank.
Proof.
  intros l m h H T.
  eapply evstep_trans; [apply prepare; [apply odd_minus,H|constructor|exact T]|].
  unfold prepared. eapply evstep_trans; [apply go_odd_block,H|].
  eapply evstep_trans; [apply goes_J|].
  rewrite !pl_cat. constructor.
Qed.
