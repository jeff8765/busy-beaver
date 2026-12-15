From Meter Require Export BFast.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Local Notation "c ==! d" := (way 0 c d) (at level 40).
Local Notation "c ==[ k ]! d" := (way k c d) (at level 40).
(** Require an explicit one on the left for a right move that
    writes zero. A marked block may be empty, so it does not count. *)
Fixpoint hasOne (l:list token) :=
  match l with
  | [] => false
  | bit true::_ => true
  | _::t => hasOne t
  end.
Lemma left_one : forall v l, hasOne l=true -> leftStack v l<>blank.
Proof.
  intros v l. induction l as [|[[]|k i] l H]; intros T; [discriminate| | |].
  - cbn [leftStack expand pl tb]. apply nonblank. left. reflexivity.
  - cbn [leftStack expand pl tb]. apply nonblank. right. apply H,T.
  - apply compact_marked_cat,H,T.
Qed.
Lemma right_one : forall v l, hasOne l=true -> forall a, pl a (render v l)<>blank.
Proof.
  intros v l. induction l as [|[[]|k i] l H]; intros T a; [discriminate| | |].
  - cbn [render expand app pl tb]. apply compact_marked_cat,nonblank. left. reflexivity.
  - cbn [render expand app pl tb]. apply H,T.
  - cbn [render]. rewrite pl_cat. apply H,T.
Qed.
Definition safe_ordinary l r q b :=
  match q,b with
  | gD,true | gG,true => if hasOne l then ordinary l r q b else None
  | _,_ => ordinary l r q b
  end.
Lemma compact_ordinary_ok : forall v out l r q b c,
    safe_ordinary l r q b = Some c ->
    (tq q,(leftStack v l,tb b,rightStack v r out)) ==! readCursor v out c.
Proof.
  intros v out l r [] [] c H; cbn [safe_ordinary] in H; try discriminate;
    try match type of H with
    | context [hasOne l] => destruct (hasOne l) eqn:K; [|discriminate]
    end; injection H as <-;
    first [eapply uncharged_left;[reflexivity|constructor] |
           eapply uncharged_right;[reflexivity|apply nonblank;
             first [left;reflexivity | right;apply left_one,K]|constructor]].
Qed.

(** This restricted scan rejects G across a marked block. The
    countdown uses only the B and F block crossings, both free. *)
Definition compact_cross (c:cursor) : option cursor :=
  let '(Cursor l r dir q) := c in
  if dir then
    match r with
    | [] => None
    | rbit b::t => safe_ordinary l t q b
    | mid k i::t =>
      match q,k with
      | gF,BXX => Some (Cursor (mark XX i::l) t true q)
      | gF,BP => Some (Cursor (mark XZ i::l) t true q)
      | _,_ => None
      end
    end
  else
    match l with
    | [] => safe_ordinary [] r q false
    | bit b::t => safe_ordinary t r q b
    | mark k i::t =>
      match q,k with
      | gB,XX => Some (Cursor t (mid BXX i::r) false q)
      | gB,XZ => Some (Cursor t (mid BP i::r) false q)
      | _,_ => None
      end
    end.

Fixpoint compact_seek (fuel:nat) (c:cursor) : option (list token) :=
  match fuel with
  | 0 => None
  | S k =>
    match exitWord c with
    | Some w => Some w
    | None =>
      match compact_cross c with
      | Some next => compact_seek k next
      | None => None
      end
    end
  end.
Lemma compact_cross_ok : forall v out c d,
    compact_cross c = Some d -> readCursor v out c ==! readCursor v out d.
Proof.
  intros v out [l r [] q] d H.
  - destruct r as [|[b|k i] r]; [discriminate| |].
    + exact (compact_ordinary_ok v out l r q b d H).
    + destruct q,k; try discriminate; injection H as <-.
      * eapply way_more;[exact (compact_goes_rep F _ _ compact_goes_XX (v i) _ _)|lia].
      * eapply way_more;[exact (compact_goes_rep F _ _ compact_goes_Bp (v i) _ _)|lia].
  - destruct l as [|[b|k i] l].
    + exact (compact_ordinary_ok v out [] r q false d H).
    + exact (compact_ordinary_ok v out l r q b d H).
    + destruct q,k; try discriminate; injection H as <-.
      * eapply way_more;[exact (compact_back_rep B _ _ (compact_back_cat B _ _ _ _ compact_back_X compact_back_X) (v i) _ _)|lia].
      * eapply way_more;[exact (compact_back_rep B _ _ compact_back_P (v i) _ _)|lia].
Qed.

Lemma compact_seek_ok : forall fuel v out c dst,
    compact_seek fuel c = Some dst ->
    readCursor v out c ==! pl blank (render v dst) {{F}}> out.
Proof.
  induction fuel as [|n IH]; intros v out c dst H; [discriminate|].
  cbn [compact_seek] in H. destruct (exitWord c) as [w|] eqn:E.
  - injection H as <-. rewrite (exit_ok v out c w E). constructor.
  - destruct (compact_cross c) as [d|] eqn:T; [|discriminate].
    eapply prepend; [apply compact_cross_ok,T|apply IH,H].
Qed.


Definition compact_sweepFuel fuel (src:list token) :=
  match compact_seek fuel (Cursor (rev' src) [] false gB) with
  | Some dst => if hasOne dst then Some dst else None
  | None => None
  end.

Definition safeTurn a b := compact_turns 0 (pl blank a) (pl blank b) /\ pl blank b<>blank.
Lemma compact_checked_sweep : forall fuel v src dst, compact_sweepFuel fuel src = Some dst ->
    safeTurn (render v src) (render v dst).
Proof.
  intros fuel v src dst H. unfold compact_sweepFuel in H.
  destruct (compact_seek fuel (Cursor (rev' src) [] false gB)) as [w|] eqn:E; [|discriminate].
  destruct (hasOne w) eqn:T; [|discriminate]. injection H as <-.
  split;[|apply right_one,T]. intro out.
  pose proof (compact_seek_ok fuel v out (Cursor (rev' src) [] false gB) w E) as J.
  cbn [readCursor rightStack tq] in J. rewrite left_render in J.
  unfold rev' in J. rewrite <- rev_alt,rev_involutive in J. exact J.
Qed.
Lemma literal_turn : forall fuel l m,
    compact_sweepFuel fuel (map bit l)=Some (map bit m) -> safeTurn l m.
Proof.
  intros fuel l m H. pose proof (compact_checked_sweep fuel unmarked _ _ H) as J.
  now rewrite !literal_word in J.
Qed.
