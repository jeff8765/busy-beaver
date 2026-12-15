From G12 Require Export ZFast.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Local Notation "c ==! d" := (way 0 c d) (at level 40).
Local Notation "c ==[ k ]! d" := (way k c d) (at level 40).
(** This restricted scan rejects G across a marked block. The
    countdown uses only the B and F block crossings, both free. *)
Definition compact_cross (c:cursor) : option cursor :=
  let '(Cursor l r dir q) := c in
  if dir then
    match r with
    | [] => None
    | rbit b::t => ordinary l t q b
    | mid k i::t =>
      match q,k with
      | gF,BXX => Some (Cursor (mark XX i::l) t true q)
      | gF,BP => Some (Cursor (mark XZ i::l) t true q)
      | _,_ => None
      end
    end
  else
    match l with
    | [] => ordinary [] r q false
    | bit b::t => ordinary t r q b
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
Definition compact_sweepFuel fuel (src:list token) := compact_seek fuel (Cursor (rev' src) [] false gB).
Lemma compact_single_paid : forall c d, c -[gm]-> d -> way 1 c d.
Proof. intros c d H. eapply (pay _ _ _ 0);[exact H|apply way_refl]. Qed.
Lemma compact_ordinary_ok : forall v out l r q b c,
    ordinary l r q b = Some c ->
    (tq q,(leftStack v l,tb b,rightStack v r out)) ==[1]! readCursor v out c.
Proof.
  intros v out l r [] [] c H;
    try discriminate; injection H as <-;
    apply compact_single_paid; (apply step_left || apply step_right); reflexivity.
Qed.

Lemma compact_cross_ok : forall v out c d,
    compact_cross c = Some d -> readCursor v out c ==[1]! readCursor v out d.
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
    readCursor v out c ==[fuel]! pl blank (render v dst) {{F}}> out.
Proof.
  induction fuel as [|n IH]; intros v out c dst H; [discriminate|].
  cbn [compact_seek] in H. destruct (exitWord c) as [w|] eqn:E.
  - injection H as <-. rewrite (exit_ok v out c w E). constructor.
  - destruct (compact_cross c) as [d|] eqn:T; [|discriminate].
    eapply (join 1); [apply compact_cross_ok,T|apply IH,H].
Qed.


Definition compact_widthTurn a b := compact_turns 512 (pl blank a) (pl blank b).
Lemma compact_checked_sweep : forall v src dst, compact_sweepFuel 512 src = Some dst ->
    compact_widthTurn (render v src) (render v dst).
Proof.
  intros v src dst H out.
  pose proof (compact_seek_ok 512 v out (Cursor (rev' src) [] false gB) dst H) as J.
  cbn [readCursor rightStack tq] in J. rewrite left_render in J.
  unfold rev' in J. rewrite <- rev_alt,rev_involutive in J. exact J.
Qed.
Lemma compact_short_literal : forall l m,
    compact_sweepFuel 512 (map bit l)=Some (map bit m) -> compact_widthTurn l m.
Proof.
  intros l m H. pose proof (compact_checked_sweep unmarked _ _ H) as J.
  now rewrite !literal_word in J.
Qed.
Fixpoint compact_walk (n:nat) (c:cursor) : option cursor :=
  match n with
  | 0 => Some c
  | S m =>
      match compact_cross c with
      | None => None
      | Some d => compact_walk m d
      end
  end.
Lemma compact_walk_ok : forall n v out c d, compact_walk n c = Some d ->
    readCursor v out c ==[n]! readCursor v out d.
Proof.
  induction n as [|n I]; intros v out c d H.
  - injection H as <-. constructor.
  - cbn [compact_walk] in H. destruct (compact_cross c) as [e|] eqn:J; [|discriminate].
    eapply (join 1); [apply compact_cross_ok,J|apply I,H].
Qed.

Definition compact_runToF (n:nat) :=
  match compact_walk n gblank with
  | Some (Cursor l r true gF) =>
      if noRight r then Some (strip (rev' l)) else None
  | _ => None
  end.
Lemma compact_runToF_ok : forall n w, compact_runToF n = Some w ->
    (E,tape0) ==[n]! pl blank (render unmarked w) {{F}}> blank.
Proof.
  intros n w H. unfold compact_runToF in H.
  destruct (compact_walk n gblank) as [[l r [] []]|] eqn:U; try discriminate.
  destruct (noRight r) eqn:V; [|discriminate]. injection H as <-.
  pose proof (compact_walk_ok _ unmarked blank _ _ U) as J.
  assert (E0 : readCursor unmarked blank gblank = (E,tape0)).
  { unfold gblank. cbn [readCursor leftStack tq].
    rewrite (noRight_blank unmarked (repeat (rbit false) 160) eq_refl). reflexivity. }
  rewrite E0 in J.
  cbn [readCursor tq] in J. rewrite (noRight_blank _ _ V),left_render in J.
  rewrite strip_ok. unfold rev'. rewrite <-rev_alt. exact J.
Qed.
Lemma compact_entry_2811 : compact_runToF 2811 = Some (map bit startWord).
Proof. vm_compute. reflexivity. Qed.
Theorem compact_blank_to_T :
    (E,tape0) ==[2811]! TT (pl blank prefixE) 6 2 [14;4;4;4] 12.
Proof.
  pose proof (compact_runToF_ok _ _ compact_entry_2811) as J. rewrite literal_word in J.
  unfold TT. unfold startWord in J. rewrite pl_cat in J. exact J.
Qed.
Lemma compact_checked_turn : forall k i a b u v x,
    compact_sweepFuel 512 (tagged 0 i u) = Some (tagged a b (v ++ xr x)) ->
    compact_widthTurn (bank (i+k) u) (bank (a+b+k) v ++ xr x).
Proof.
  intros k i a b u v x H.
  pose proof (compact_checked_sweep (fun _=>k) _ _ H) as J.
  rewrite !read_tag in J. unfold bank. rewrite <-app_assoc. exact J.
Qed.

Lemma compact_t_k0 : forall k, compact_widthTurn (bank (2+k) activeWord) (bank (2+k) endWord ++ xr 0).
Proof.
  intro k. apply (compact_checked_turn k 2 0 2 activeWord endWord 0). vm_compute. reflexivity.
Qed.
Lemma compact_t_k1 : forall k, compact_widthTurn (bank (2+k) endWord) (bank (1+k) stopWord ++ xr 1).
Proof.
  intro k. apply (compact_checked_turn k 2 0 1 endWord stopWord 1). vm_compute. reflexivity.
Qed.
Lemma compact_t_k2 : forall k, compact_widthTurn (bank (1+k) stopWord) (bank (2+k) (Zb ++ X ++ [false]) ++ xr 4).
Proof.
  intro k. apply (compact_checked_turn k 1 2 0 stopWord (Zb ++ X ++ [false]) 4). vm_compute. reflexivity.
Qed.
Lemma compact_t_k3 : forall k, compact_widthTurn (bank (2+k) (Zb ++ X ++ [false])) (bank (2+k) (X ++ X ++ X ++ P) ++ xr 0).
Proof.
  intro k. apply (compact_checked_turn k 2 1 1 (Zb ++ X ++ [false]) (X ++ X ++ X ++ P) 0). vm_compute. reflexivity.
Qed.
Lemma compact_t_k4 : forall k, compact_widthTurn (bank (2+k) (X ++ X ++ X ++ P)) (bank (3+k) (X ++ P) ++ xr 2).
Proof.
  intro k. apply (compact_checked_turn k 2 1 2 (X ++ X ++ X ++ P) (X ++ P) 2). vm_compute. reflexivity.
Qed.
Lemma compact_t_k5 : forall k, compact_widthTurn (bank (3+k) (X ++ P)) (bank (4+k) (Zb) ++ xr 2).
Proof.
  intro k. apply (compact_checked_turn k 3 1 3 (X ++ P) (Zb) 2). vm_compute. reflexivity.
Qed.
Lemma compact_t_k6 : forall k, compact_widthTurn (bank (4+k) (Zb)) (bank (4+k) (X ++ X ++ Y) ++ xr 1).
Proof.
  intro k. apply (compact_checked_turn k 4 1 3 (Zb) (X ++ X ++ Y) 1). vm_compute. reflexivity.
Qed.
Lemma compact_t_k7 : forall k, compact_widthTurn (bank (4+k) (X ++ X ++ Y)) (bank (4+k) (X ++ Y) ++ xr 1).
Proof.
  intro k. apply (compact_checked_turn k 4 0 4 (X ++ X ++ Y) (X ++ Y) 1). vm_compute. reflexivity.
Qed.
Lemma compact_t_k8 : forall k, compact_widthTurn (bank (4+k) (X ++ Y)) (bank (4+k) (Y) ++ xr 1).
Proof.
  intro k. apply (compact_checked_turn k 4 0 4 (X ++ Y) (Y) 1). vm_compute. reflexivity.
Qed.
Lemma compact_t_k9 : forall k, compact_widthTurn (bank (4+k) (Y)) (bank (3+k) (X ++ X ++ [false]) ++ xr 1).
Proof.
  intro k. apply (compact_checked_turn k 4 0 3 (Y) (X ++ X ++ [false]) 1). vm_compute. reflexivity.
Qed.
Lemma compact_t_ka : forall k, compact_widthTurn (bank (3+k) (X ++ X ++ [false])) (bank (2+k) activeWord ++ xr 2).
Proof.
  intro k. apply (compact_checked_turn k 3 0 2 (X ++ X ++ [false]) activeWord 2). vm_compute. reflexivity.
Qed.
Lemma compact_t_fold0 : forall k, compact_widthTurn (bank (2+k) endWord ++ W) (bank (1+k) (X ++ [true] ++ Zb ++ X ++ P) ++ xr 2).
Proof.
  intro k. unfold bank at 1. rewrite <-app_assoc.
  apply (compact_checked_turn k 2 0 1 (X ++ [false] ++ Zb ++ W) (X ++ [true] ++ Zb ++ X ++ P) 2). vm_compute. reflexivity.
Qed.
Lemma compact_t_fold1 : forall k, compact_widthTurn (bank (1+k) (X ++ [true] ++ Zb ++ X ++ P)) (bank (1+k) (X ++ [false] ++ [true] ++ P) ++ xr 2).
Proof.
  intro k. apply (compact_checked_turn k 1 0 1 (X ++ [true] ++ Zb ++ X ++ P) (X ++ [false] ++ [true] ++ P) 2). vm_compute. reflexivity.
Qed.
Lemma compact_t_fold2 : forall k, compact_widthTurn (bank (1+k) (X ++ [false] ++ [true] ++ P)) (bank (0+k) activeWord ++ xr 4).
Proof.
  intro k. apply (compact_checked_turn k 1 0 0 (X ++ [false] ++ [true] ++ P) activeWord 4). vm_compute. reflexivity.
Qed.
Lemma compact_t_many : forall k, compact_widthTurn (bank (0+k) []) (bank (1+k) [] ++ xr 0).
Proof.
  intro k. apply (compact_checked_turn k 0 1 0 [] [] 0). vm_compute. reflexivity.
Qed.
Lemma compact_t_restart0 : forall k, compact_widthTurn (bank (1+k) (W)) (bank (1+k) (X ++ X ++ [false]) ++ xr 3).
Proof.
  intro k. apply (compact_checked_turn k 1 1 0 (W) (X ++ X ++ [false]) 3). vm_compute. reflexivity.
Qed.
Lemma compact_t_restart1 : forall k, compact_widthTurn (bank (1+k) (X ++ X ++ [false])) (bank (0+k) activeWord ++ xr 2).
Proof.
  intro k. apply (compact_checked_turn k 1 0 0 (X ++ X ++ [false]) activeWord 2). vm_compute. reflexivity.
Qed.
Lemma compact_t_last0 : forall k, compact_widthTurn (bank (1+k) activeWord) (bank (1+k) endWord ++ xr 0).
Proof.
  intro k. apply (compact_checked_turn k 1 0 1 activeWord endWord 0). vm_compute. reflexivity.
Qed.
Lemma compact_t_last1 : forall k, compact_widthTurn (bank (1+k) endWord) (bank (0+k) stopWord ++ xr 1).
Proof.
  intro k. apply (compact_checked_turn k 1 0 0 endWord stopWord 1). vm_compute. reflexivity.
Qed.
Lemma compact_t_seed0 : compact_widthTurn activeWord (endWord ++ xr 0).
Proof. apply (compact_short_literal). vm_compute. reflexivity. Qed.
Lemma compact_t_seed1 : compact_widthTurn endWord ((X ++ X ++ [false]) ++ xr 1).
Proof. apply (compact_short_literal). vm_compute. reflexivity. Qed.
Lemma compact_t_seed2 : compact_widthTurn (X ++ X ++ [false]) ([] ++ xr 3).
Proof. apply (compact_short_literal). vm_compute. reflexivity. Qed.
Lemma compact_t_seed3 : compact_widthTurn [] ((P) ++ xr 0).
Proof. apply (compact_short_literal). vm_compute. reflexivity. Qed.


Print Assumptions compact_blank_to_T.
