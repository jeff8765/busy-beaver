(** Pull a linear form on marker counts backwards through a segment.
    Inserted constants and shifts contribute to the constant term.
    At a deletion the old count is known, so its coefficient is free.
    Use that freedom to make the dot product with the vector of shifts
    vanish.  The result then holds for every number of copies. *)
From PairReturn Require Export Join.
From Coq Require Import ZArith Lia Ring.
Set Default Goal Selector "!".
Open Scope Z_scope.
Local Notation I := Z.of_nat.

Definition form := (list Z * Z)%type.
Fixpoint linear (cs xs:list Z) :=
  match xs with
  | []=>0
  | x::t=>hd 0 cs*x+linear (tl cs) t
  end.
Definition apply_form (f:form) xs := linear (fst f) xs+snd f.

Fixpoint undo (k:Z) (g:list glue) (cs:list Z) : form :=
  match g with
  | []=>([],0)
  | kill n::h=>let '(u,c):=undo k h cs in (k::u,c-k*I n)
  | make n::h=>let '(u,c):=undo k h (tl cs) in (u,c+hd 0 cs*I n)
  | GWordAPI.shift d::h=>let '(u,c):=undo k h (tl cs) in (hd 0 cs::u,c+hd 0 cs*d)
  end.

Lemma undo_ok g xs ys k cs : aligned g xs ys ->
  apply_form (undo k g cs) xs = linear cs ys.
Proof.
  intro H. revert cs. induction H as [|n g xs ys A IH|n g xs ys A IH|d g xs ys x A IH];intro cs.
  - reflexivity.
  - specialize (IH cs). cbn [undo]. destruct (undo k g cs) as [u c].
    unfold apply_form in *. cbn [fst snd linear hd tl] in *. rewrite <-IH. ring.
  - specialize (IH (tl cs)). cbn [undo]. destruct (undo k g (tl cs)) as [u c].
    unfold apply_form in *. cbn [fst snd linear] in *. rewrite <-IH. ring.
  - specialize (IH (tl cs)). cbn [undo]. destruct (undo k g (tl cs)) as [u c].
    unfold apply_form in *. cbn [fst snd linear hd tl] in *. rewrite <-IH. ring.
Qed.

Lemma copies_linear q ds xs ys cs : adjusted q ds xs ys ->
  linear cs ys = linear cs xs + I q * linear cs ds.
Proof.
  intro H. revert cs. induction H;intro cs;cbn [linear].
  - ring.
  - rewrite IHadjusted. ring.
Qed.

Definition undo_step (p:plan) (f:form) : option form :=
  let back k:=undo k (joins p) (fst f) in
  let out u:=Some (fst u,snd u+snd f) in
  match recur p with
  | None=>out (back 0)
  | Some r=>
    let slope k:=linear (fst (back k)) (shifts r) in
    let k:= (-slope 0)/(slope 1-slope 0) in
    if slope k =? 0 then out (back k) else None
  end.
Lemma undo_many_ok p r q f g u v t :
  recur p=Some r -> adjusted q (shifts r) u v -> aligned (joins p) v t ->
  undo_step p f=Some g -> apply_form g u = apply_form f t.
Proof.
  intros R K J. unfold undo_step. rewrite R.
  set (k := - (linear (fst (undo 0 (joins p) (fst f))) (shifts r)) /
     (linear (fst (undo 1 (joins p) (fst f))) (shifts r)-
      linear (fst (undo 0 (joins p) (fst f))) (shifts r))).
  destruct (Z.eqb_spec (linear (fst (undo k (joins p) (fst f))) (shifts r)) 0)
    as [L|L]; [|discriminate].
  intros H. inversion H;subst g.
  pose proof (undo_ok _ _ _ k (fst f) J) as B0.
  unfold apply_form in *. cbn [fst snd].
  rewrite <-B0,(copies_linear _ _ _ _ _ K),L. ring.
Qed.
Lemma undo_step_ok p f g a b : applied p a b -> undo_step p f=Some g ->
  apply_form g (amounts a) = apply_form f (amounts b).
Proof.
  intros A. destruct A as [x y u v R W J X Y|r q x y u v t R W K J X Y Z].
  - unfold undo_step. rewrite R. intros H. inversion H;subst g.
    pose proof (undo_ok _ _ _ 0 (fst f) J) as B0.
    unfold apply_form in *. cbn [fst snd amounts]. rewrite <-B0. ring.
  - apply (undo_many_ok p r q f g u v t R K J).
Qed.

Fixpoint pullback ps f :=
  match ps with
  | []=>Some f
  | p::t=>match pullback t f with None=>None | Some g=>undo_step p g end
  end.
Theorem pullback_ok ps f g a b : executes ps a b -> pullback ps f=Some g ->
    apply_form g (amounts a) = apply_form f (amounts b).
Proof.
  intro A. revert g. induction A as [a|p ps a b c PA AX IH];intros g H.
  - injection H as <-. reflexivity.
  - cbn [pullback] in H. destruct (pullback ps f) as [k|] eqn:E0;[|discriminate].
    rewrite (undo_step_ok _ _ _ _ _ PA H). apply IH. reflexivity.
Qed.
