(** Exact finite entry using individual machine steps. As for
    symbolic returns, an arbitrary right margin is harmless. The walk
    fails if it reaches its boundary before completion. *)
From Bank Require Export GEval.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition unit_step (c:cursor) : option cursor :=
  let '(Cursor l r dir q) := c in
  if dir then
    match r with
    | rbit b::t => ordinary l t q b
    | _ => None
    end
  else
    match l with
    | [] => ordinary [] r q false
    | bit b::t => ordinary t r q b
    | _ => None
    end.
Lemma one_instruction : forall v out l r q b c,
    ordinary l r q b = Some c ->
    (tq q,(leftStack v l,tb b,rightStack v r out)) -[gm]-> readCursor v out c.
Proof.
  intros v out l r [] [] c H;
    try discriminate; injection H as <-;
    (apply step_left || apply step_right); reflexivity.
Qed.
Lemma unit_step_ok : forall v out c d,
    unit_step c = Some d -> readCursor v out c -[gm]-> readCursor v out d.
Proof.
  intros v out [l r [] q] d H.
  - destruct r as [|[b|k i] r];try discriminate.
    exact (one_instruction v out l r q b d H).
  - destruct l as [|[b|k i] l];try discriminate.
    + exact (one_instruction v out [] r q false d H).
    + exact (one_instruction v out l r q b d H).
Qed.

Fixpoint walk (n:nat) (c:cursor) : option cursor :=
  match n with
  | 0 => Some c
  | S m =>
      match unit_step c with
      | None => None
      | Some d => walk m d
      end
  end.
Lemma walk_ok : forall n v out c d, walk n c = Some d ->
    readCursor v out c -[gm]->> n / readCursor v out d.
Proof.
  induction n as [|n I]; intros v out c d H.
  - injection H as <-. constructor.
  - cbn [walk] in H. destruct (unit_step c) as [e|] eqn:J; [|discriminate].
    eapply multistep_S; [apply unit_step_ok,J|apply I,H].
Qed.

Fixpoint noRight (r:list rtoken) :=
  match r with
  | [] => true
  | rbit false::t => noRight t
  | _ => false
  end.
Lemma noRight_blank : forall v r,
    noRight r=true -> rightStack v r blank = blank.
Proof.
  intros v r. induction r as [|[[]|k i] r I]; intros H; try discriminate.
  - reflexivity.
  - cbn [rightStack tb]. rewrite I; [apply blank0|exact H].
Qed.
Definition gblank := Cursor [] (repeat (rbit false) 160) true gI.
Definition runToF (n:nat) :=
  match walk n gblank with
  | Some (Cursor l r true gF) =>
      if noRight r then Some (strip (rev' l)) else None
  | _ => None
  end.
Definition unmarked (_:nat) := 0.
Lemma runToF_ok : forall n w, runToF n = Some w ->
    (stI,tape0) -[gm]->> n / pl blank (render unmarked w) {{F}}> blank.
Proof.
  intros n w H. unfold runToF in H.
  destruct (walk n gblank) as [[l r [] []]|] eqn:U; try discriminate.
  destruct (noRight r) eqn:V; [|discriminate]. injection H as <-.
  pose proof (walk_ok _ unmarked blank _ _ U) as J.
  assert (E0 : readCursor unmarked blank gblank = (stI,tape0)).
  { unfold gblank. cbn [readCursor leftStack tq].
    rewrite (noRight_blank unmarked (repeat (rbit false) 160) eq_refl). reflexivity. }
  rewrite E0 in J.
  cbn [readCursor tq] in J. rewrite (noRight_blank _ _ V),left_render in J.
  rewrite strip_ok. unfold rev'. rewrite <-rev_alt. exact J.
Qed.
Lemma literal_word : forall v w, render v (map bit w) = w.
Proof.
  intros v w. induction w as [|x w I]; [reflexivity|].
  cbn [render expand map app]. rewrite I. reflexivity.
Qed.
Definition startBits : bits := [true;false;false].
Definition startWord := startBits ++ xr 6 ++ pairsBody 1 [4;4] 12.
Lemma entry_1373 : runToF 1373 = Some (map bit startWord).
Proof. vm_compute. reflexivity. Qed.
Definition Iblank : config := (stI,tape0).
Definition firstT := TT (pl blank startBits) 6 1 [4;4] 12.
Theorem blank_to_T : Iblank -[gm]->> 1373 / firstT.
Proof.
  pose proof (runToF_ok _ _ entry_1373) as J. rewrite literal_word in J.
  unfold TT. unfold startWord in J. rewrite pl_cat in J. exact J.
Qed.
