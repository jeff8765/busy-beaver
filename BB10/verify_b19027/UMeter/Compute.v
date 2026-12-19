From UMeter Require Export Nest.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Local Notation "c ==! d" := (way 0 c d) (at level 40).
Local Notation "c ==[ k ]! d" := (way k c d) (at level 40).
Lemma compact_eval_empty : forall l d w n,
    0<d -> Nat.even n=true ->
    TT l d 0 w n ==! DD l (d-1) false [n+2].
Proof.
  intros l [|k] w n D0 E0; [lia|].
  unfold TT. cbn [pairsBody].
  replace (S k-1) with k by lia.
  rewrite rep_last,<-app_assoc.
  rewrite (pl_cat (xr k)).
  rewrite (app_assoc Y Y), (app_assoc X (Y++Y)), (pl_cat (X++Y++Y)).
  eapply prepend; [apply compact_bounce|].
  eapply prepend; [apply compact_back_Xs|].
  eapply prepend; [apply compact_turn_XYY|].
  eapply prepend; [apply compact_go_Xs,E0|].
  eapply prepend; [apply compact_goes_J|].
  unfold DD,dword. cbn [body endV negb].
  rewrite !pl_cat,pl_last_X. replace (n+2-1) with (S n) by lia. constructor.
Qed.

Definition compact_evalAt (j:nat) :=
  forall l d w n, 0<d -> ginput w -> good 12 n ->
    TT l d j w n ==! DD l (d-1) false (evalR j w n).
Definition compact_positiveAt (j:nat) :=
  forall credit l m h v, Nat.odd h=true -> valid v -> length v=j+1 ->
    compact_turns credit l m -> DD l h false v ==[credit]! DD m (h-1) false (f j v).

Lemma compact_eval_positive : forall j, compact_evalAt j -> compact_positiveAt j.
Proof.
  intros j K credit l m h v H V L T.
  eapply append_free; [exact (compact_expand_positive j credit l m h v H V L T)|].
  destruct (odd_minus _ H) as [D0 _].
  destruct j as [|j].
  - unfold f,emptyF,pairEnd.
    replace (2*hd 0 v+6) with (2*hd 0 v+4+2) by lia.
    apply compact_eval_empty; [exact D0|apply Nat.even_spec; exists (hd 0 v+2);lia].
  - apply K; [exact D0|apply valid_input,V|exact good12].
Qed.

(** Each XY reflection consumes one of the leading Xs and restores h. *)
Lemma compact_consume_XY : forall j, compact_positiveAt j ->
    forall l k h v, l<>blank -> Nat.odd h=true -> valid v -> length v=j+1 ->
    DD (pl l (xr k++Y)) h false v ==!
    DD (pl l Y) h false (Nat.iter k (f j) v).
Proof.
  intros j P0 l k. induction k as [|k I]; intros h v Z H V L.
  - constructor.
  - eapply prepend; [apply P0; [exact H|exact V|exact L|apply compact_turn_SX,compact_marked_cat,Z]|].
    rewrite (pl_cat Y X).
    change (pl (pl (pl l (xr k)) Y) X) with (pl (pl (pl l (xr k)) Y) (xr 1)).
    rewrite DD_shift,<- (pl_cat (xr k) Y),Nat.iter_succ_r.
    replace (h-1+1) with h by (destruct (odd_minus _ H);lia).
    apply I; [exact Z|exact H|apply f_valid,V|apply f_length].
Qed.

Lemma compact_eval_succ : forall j, compact_evalAt j -> compact_evalAt (S j).
Proof.
  intros j K l d w n D0 V N.
  pose proof (compact_eval_positive j K) as P0.
  pose proof (ginput_tl _ (ginput_tl w V)) as V2.
  pose proof (good_hd _ (proj2 V)) as E0.
  pose proof (good_weaken 2 4 _ ltac:(lia) E0) as E2.
  pose proof (odd_of_even _ E2) as E1.
  pose proof (evalR_margin j _ n V2 N) as U.
  assert (U0 : valid (evalR j (tl (tl w)) n)).
  { eapply gmarg_valid; [| |exact U]; lia. }
  rewrite TT_cons.
  eapply prepend; [apply K; [destruct E2;lia|exact V2|exact N]|].
  eapply prepend; [apply (compact_consume_XY j P0); [rewrite pl_cat;apply compact_marked_cat,compact_marked_x,D0|exact E1|exact U0|apply evalR_length]|].
  set (v := Nat.iter (hd 4 w) (f j) (evalR j (tl (tl w)) n)).
  assert (Vv : valid v) by (apply (iter_invariant valid); [apply f_valid|exact U0]).
  assert (Lv : length v = j+1).
  { apply (iter_invariant (fun x=>length x=j+1)); [intros;apply f_length|apply evalR_length]. }
  destruct d as [|d]; [lia|].
  rewrite rep_last,<- app_assoc,pl_cat,<- (pl_cat (X++Y) Y),<- (app_assoc X Y Y).
  eapply prepend; [apply P0; [exact E1|exact Vv|exact Lv|apply compact_turn_XYY]|].
  rewrite evalR_succ,Nat.add_1_r,Nat.iter_succ.
  replace (S d-1) with d by lia. replace (hd 4 (tl w)-1-1) with (hd 4 (tl w)-2) by lia.
  rewrite DD_cons.
  - rewrite pl_cat. constructor.
  - intro C0. apply (f_equal (@length nat)) in C0. rewrite f_length in C0.
    cbn [length] in C0. lia.
Qed.

Theorem compact_eval_all : forall j, compact_evalAt j.
Proof.
  induction j as [|j I].
  - intros l d w n H V N. apply compact_eval_empty; [exact H|apply N].
  - apply compact_eval_succ,I.
Qed.
Theorem compact_positive_pass : forall j, compact_positiveAt j.
Proof. intros j. apply compact_eval_positive,compact_eval_all. Qed.

Print Assumptions compact_positive_pass.

Theorem compact_zero_pass : forall l m h a v,
    Nat.odd h=true -> valid (a::v) -> compact_turns 0 l m -> m<>blank ->
    DD l h true (a::v) ==!
    DD (pl m Y) (a-1) false (Nat.iter (h+1) (f (length v)) (v++[4])).
Proof.
  intros l m h a v H [A V] T U.
  eapply prepend.
  - apply compact_odd_interior; [exact H|exact A| |exact T].
    split; [exact (good_forall 2 4 _ ltac:(lia) V)|intros _; reflexivity].
  - cbn [incV negb]. apply compact_consume_XY.
    + apply compact_positive_pass.
    + exact U.
    + apply odd_of_even,A.
    + apply valid_pad,V.
    + rewrite length_app. reflexivity.
Qed.
