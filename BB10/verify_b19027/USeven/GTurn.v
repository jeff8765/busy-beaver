(** Soundness of [sweepFuel]. An insertion is opaque: its count can be
    zero, or larger than any materializable word. A successful crossing
    is valid for every assignment of the insertion counts. *)
From USeven Require Export GMachine.
Set Default Goal Selector "!".
Open Scope nat_scope.

Fixpoint leftStack (v:nat -> nat) (l:list token) : side :=
  match l with
  | [] => blank
  | t::w => pl (leftStack v w) (expand v t)
  end.
Fixpoint rightStack (v:nat -> nat) (r:list rtoken) (out:side) : side :=
  match r with
  | [] => out
  | rbit b::w => tb b >> rightStack v w out
  | mid k i::w => pr (rep (midBits k) (v i)) (rightStack v w out)
  end.
Definition readCursor (v:nat -> nat) (out:side) (c:cursor) : config :=
  let '(Cursor l r dir q) := c in
  let x := leftStack v l in
  let y := rightStack v r out in
  if dir then x {{tq q}}> y else x <{{tq q}} y.

Lemma ordinary_ok : forall v out l r q b c,
    ordinary l r q b = Some c ->
    (tq q,(leftStack v l,tb b,rightStack v r out)) ==> readCursor v out c.
Proof.
  intros v out l r [] [] c H;
    try discriminate; injection H as <-;
    apply evstep_one; (apply step_left || apply step_right); reflexivity.
Qed.

Lemma cross_ok : forall v out c d,
    cross c = Some d -> readCursor v out c ==> readCursor v out d.
Proof.
  intros v out [l r [] q] d H.
  - destruct r as [|[b|k i] r]; [discriminate| |].
    + exact (ordinary_ok v out l r q b d H).
    + destruct q,k; try discriminate; injection H as <-.
      * exact (goes_rep F _ _ goes_XX (v i) _ _).
      * exact (goes_rep F _ _ goes_Bp (v i) _ _).
      * exact (goes_rep G _ _ goes_GXX (v i) _ _).
      * exact (goes_rep G _ _ goes_G11 (v i) _ _).
  - destruct l as [|[b|k i] l].
    + exact (ordinary_ok v out [] r q false d H).
    + exact (ordinary_ok v out l r q b d H).
    + destruct q,k; try discriminate; injection H as <-.
      * exact (back_rep B _ _ (back_cat B _ _ _ _ back_X back_X) (v i) _ _).
      * exact (back_rep B _ _ back_P (v i) _ _).
      * exact (back_rep C _ _ back_CXX (v i) _ _).
Qed.

Lemma render_cat : forall v a b,
    render v (a++b) = render v a ++ render v b.
Proof.
  intros v a. induction a; intros; [reflexivity|].
  cbn [app render]. rewrite IHa,app_assoc. reflexivity.
Qed.
Lemma left_render : forall v l,
    leftStack v l = pl blank (render v (rev l)).
Proof.
  intros v l. induction l as [|t w I]; [reflexivity|].
  cbn [rev leftStack]. rewrite render_cat,pl_cat,I.
  cbn [render]. rewrite app_nil_r. reflexivity.
Qed.
Lemma strip_ok : forall v l,
    pl blank (render v (strip l)) = pl blank (render v l).
Proof.
  intros v l. induction l as [|[[]|k i] w I]; try reflexivity.
  cbn [strip render expand app pl tb]. rewrite blank0. exact I.
Qed.
Lemma exit_ok : forall v out c dst,
    exitWord c = Some dst -> readCursor v out c = pl blank (render v dst) {{F}}> out.
Proof.
  intros v out [l [|x r] [] []] dst H; try discriminate.
  injection H as <-. rewrite strip_ok. unfold rev'. rewrite <- rev_alt,<- left_render.
  reflexivity.
Qed.

Lemma seek_ok : forall fuel v out c dst,
    seek fuel c = Some dst ->
    readCursor v out c ==> pl blank (render v dst) {{F}}> out.
Proof.
  induction fuel as [|n IH]; intros v out c dst H; [discriminate|].
  cbn [seek] in H. destruct (exitWord c) as [w|] eqn:E.
  - injection H as <-. rewrite (exit_ok v out c w E). constructor.
  - destruct (cross c) as [d|] eqn:T; [|discriminate].
    eapply evstep_trans; [apply cross_ok,T|apply IH,H].
Qed.

Theorem Turn_ok : forall a b, Turn a b -> turns (pl blank a) (pl blank b).
Proof.
  intros a b [fuel v src dst H] out.
  pose proof (seek_ok fuel v out (Cursor (rev' src) [] false gB) dst H) as J.
  cbn [readCursor rightStack tq] in J. rewrite left_render in J.
  unfold rev' in J. rewrite <- rev_alt,rev_involutive in J. exact J.
Qed.
