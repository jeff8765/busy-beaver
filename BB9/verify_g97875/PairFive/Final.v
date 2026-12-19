(** The final turn, including its two arbitrary powers. The rest of
    the word, the counter vector and the height are all arbitrary. *)
From PairFive Require Export Compare.
From Coq Require Import Strings.Ascii Strings.String.
Set Default Goal Selector "!".
Open Scope nat_scope.

(** The symbols are in reflected tape order. Each p is a power of P
    and each x is a power of XX. Number these powers from the left. *)
Definition terminal_pattern :=
 "101101011010110p101101011010110100000110110100101101010101010x101010101010110"%string.
Fixpoint unpack (n:nat) (s:string) : list token :=
  match s with
  | EmptyString => []
  | String "p"%char t => mark XZ n :: unpack (S n) t
  | String "x"%char t => mark XX n :: unpack (S n) t
  | String a t => bit (Ascii.eqb a "1"%char) :: unpack n t
  end.
Definition final_tokens := unpack 0 terminal_pattern.
Definition last_word (v:nat->nat) := render v final_tokens.
Definition last_start := Cursor (rev' final_tokens) [] false gB.

Lemma last_walk : exists l r, walk 41 last_start =
    Some (Cursor (bit false::l) (rbit true::rbit true::rbit true::rbit false::r) false gA).
Proof. vm_compute. eexists; eexists; reflexivity. Qed.

Lemma right_list : forall v t, exists w, forall out, rightStack v t out = pr w out.
Proof.
  intros v t. induction t as [|[b|k i] t [w J]].
  - exists ([]:bits). reflexivity.
  - exists (b::w). intro out. cbn [rightStack pr]. rewrite J. reflexivity.
  - exists (rep (midBits k) (v i)++w). intro out. rewrite pr_cat,<-J. reflexivity.
Qed.
Lemma last_core : forall v, exists x y, forall out,
    pl blank (last_word v) <{{B}} out ==> at_failure (pl blank x) (pr y out).
Proof.
  intro v. destruct last_walk as [l [r H]]. destruct (right_list v r) as [w J].
  exists (render v (rev l)),w. intro out.
  pose proof (walk_ok _ v out _ _ H) as U.
  unfold last_start in U. cbn [readCursor tq] in U.
  rewrite (left_render v (rev' final_tokens)) in U. unfold rev' in U.
  rewrite <- rev_alt,rev_involutive in U.
  cbn [leftStack expand pl rightStack tb] in U. rewrite (left_render v l),J in U.
  exact U.
Qed.

Definition preserved h z v :=
    xr (h-1) ++ Vb ++ swept z v ++ Jb.
Lemma preserved_size : forall h z v, h+4<=population (preserved h z v).
Proof.
  intros. unfold preserved. rewrite !population_cat,population_x.
  change (population Vb) with 5. change (population Jb) with 1. lia.
Qed.

Theorem terminal : forall k p h z v, 0<h -> valid v ->
    route mode978 k Eblank (DD (pl blank (last_word p)) h z v) ->
    exists t s, comparisons k t s /\ h+1<s /\ s+1<t.
Proof.
  intros k p h z v H V R0. destruct (last_core p) as [x [y U]].
  assert (S0' : route mode978 k Eblank
          (at_failure (pl blank x) (pr (y++preserved h z v) blank))).
  { unfold DD,dword in R0. rewrite app_assoc,pl_cat in R0.
    eapply rt_post; [exact R0|].
    eapply evstep_trans; [apply bounce|].
    eapply evstep_trans; [apply back_body,(valid_ready z v V)|].
    eapply evstep_trans; [apply back_block,H|].
    unfold preserved. rewrite !pr_cat. apply U. }
  destruct (compare_runs _ _ _ S0') as [t [s [J [L0 D0]]]].
  exists t,s. split; [exact J|]. rewrite population_cat in L0.
  pose proof (preserved_size h z v). lia.
Qed.
