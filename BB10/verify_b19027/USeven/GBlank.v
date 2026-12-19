(** Exact finite entry using the same executable cursor semantics as
    symbolic returns. An arbitrary right margin is harmless. The walk
    fails if it reaches its boundary before completion. *)
From USeven Require Export GEval.
Set Default Goal Selector "!".
Open Scope nat_scope.

Fixpoint walk (n:nat) (c:cursor) : option cursor :=
  match n with
  | 0 => Some c
  | S m =>
      match cross c with
      | None => None
      | Some d => walk m d
      end
  end.
Lemma walk_ok : forall n v out c d, walk n c = Some d ->
    readCursor v out c ==> readCursor v out d.
Proof.
  induction n as [|n I]; intros v out c d H.
  - injection H as <-. constructor.
  - cbn [walk] in H. destruct (cross c) as [e|] eqn:J; [|discriminate].
    eapply evstep_trans; [apply cross_ok,J|apply I,H].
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
Definition gblank := Cursor [] (repeat (rbit false) 160) true gE.
Definition runToF (n:nat) :=
  match walk n gblank with
  | Some (Cursor l r true gF) =>
      if noRight r then Some (strip (rev' l)) else None
  | _ => None
  end.
Definition unmarked (_:nat) := 0.
Lemma runToF_ok : forall n w, runToF n = Some w ->
    (E,tape0) ==> pl blank (render unmarked w) {{F}}> blank.
Proof.
  intros n w H. unfold runToF in H.
  destruct (walk n gblank) as [[l r [] []]|] eqn:U; try discriminate.
  destruct (noRight r) eqn:V; [|discriminate]. injection H as <-.
  pose proof (walk_ok _ unmarked blank _ _ U) as J.
  assert (E0 : readCursor unmarked blank gblank = (E,tape0)).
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
Lemma literal_turn : forall fuel l m,
    sweepFuel fuel (map bit l) = Some (map bit m) -> Turn l m.
Proof.
  intros fuel l m H. pose proof (sweep_fuel_ok _ unmarked _ _ H) as J.
  now rewrite !literal_word in J.
Qed.

Definition prefixE := rep P 3 ++ X ++ Y ++ Y.
Definition startWord :=
  prefixE ++ xr 2 ++ Y ++ xr 4 ++ pairsBody 2 [4;4;4;4] 12.
Lemma entry_2019 : runToF 2019 = Some (map bit startWord).
Proof. vm_compute. reflexivity. Qed.
Theorem blank_to_T :
    (E,tape0) ==> TT (pl (pl blank prefixE) (xr 2 ++ Y)) 4 2 [4;4;4;4] 12.
Proof.
  pose proof (runToF_ok _ _ entry_2019) as J. rewrite literal_word in J.
  unfold TT. unfold startWord in J. rewrite !pl_cat in J |- *. exact J.
Qed.
