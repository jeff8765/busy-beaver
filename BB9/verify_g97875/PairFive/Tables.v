(** Use the literal tables, including the direction, write and move
    into Z. Both machines use the same core in reflected coordinates.
    The fast paths here are proved by the BusyCoq small-step semantics. *)
From PairReturn Require Export Route.
From G12 Require Export GEndpoint.
From Coq Require Import Strings.String.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition g97875 :=
  "1RB1RG_1RC0LB_1LD1LB_1RE0LC_1LH0RF_0RG1RD_1RA1RF_1RG0LI_1RZ1LH"%string.
Definition g101474 :=
  "1RB1RG_1RC0LB_1LD1LB_1RE0LC_1LH0RF_0RG1RD_1RA1RF_1RG1LI_1RZ0LH"%string.
Inductive variant := Ref | Ones.
Definition program v := match v with Ref=>g97875 | Ones=>g101474 end.
Definition name (v:variant) (q:Q) : Q :=
  match q with
    | A=>E | B=>F | C=>G | D=>D | E=>A | F=>C | G=>B | stH=>stH | stI=>stI end.
Definition named v (c:config) : config := (name v (fst c),flip_tape (snd c)).
Definition opening (v:variant) := 4.
Definition cost v := match v with Ref=>18 | Ones=>16 end.
Definition finish (v:variant) := 5.

Theorem slots : forall v,
  String.length (program v)=62 /\
  (forall q b, slot (program v) q b<>None) /\
  (forall q b, parse (program v) (q,b)=None -> q=name v stI /\ b=S0) /\
  slot (program v) (name v stI) S0=Some (S1,R,None).
Proof.
  intro v. split; [destruct v;reflexivity|].
  split; [destruct v;intros [] [];discriminate|].
  split; [destruct v;intros [] [] H;try discriminate;split;reflexivity|destruct v;reflexivity].
Qed.

Lemma rename_core : forall v q b w d p, gm (q,b)=Some (w,d,p) ->
    parse (program v) (name v q,b)=Some (w,flip_dir d,name v p).
Proof.
  intros v [] [] w d p H; try discriminate; inversion H; destruct v;reflexivity.
Qed.
Lemma renamed_step : forall v c d, c -[gm]-> d ->
    named v c -[parse (program v)]-> named v d.
Proof.
  intros v c d H. destruct H as [q p x w l r J|q p x w l r J].
  - exact (@step_right (parse (program v)) (name v q) (name v p) x w r l
      (rename_core _ _ _ _ _ _ J)).
  - exact (@step_left (parse (program v)) (name v q) (name v p) x w r l
      (rename_core _ _ _ _ _ _ J)).
Qed.

(** For small fixed paths it is convenient to evaluate [tick]. Recover
    every nonhalting step of a path ending in an active state. *)
Lemma ticks_steps : forall s n c d, Nat.iter n (tick s) (active c)=active d ->
    c -[parse s]->> n / d.
Proof.
  intros s n c. induction n as [|n IH]; intros [p t] H.
  - destruct c as [q u]. injection H as -> ->. constructor.
  - rewrite Nat.iter_succ in H.
    destruct (Nat.iter n (tick s) (active c)) as [[[q|] [[u a] v]]|] eqn:E0; try discriminate.
    pose proof (IH (q,(u,a,v)) eq_refl) as P0.
    cbn [tick] in H.
    destruct (slot s q a) as [[[w []] [y|]]|] eqn:U; try discriminate.
    + injection H as <- <-. rewrite <- Nat.add_1_r.
      eapply multistep_trans; [exact P0|]. eapply multistep_S.
      * apply (@step_left (parse s) q y a w u v). unfold parse. now rewrite U.
      * constructor.
    + injection H as <- <-. rewrite <- Nat.add_1_r.
      eapply multistep_trans; [exact P0|]. eapply multistep_S.
      * apply (@step_right (parse s) q y a w u v). unfold parse. now rewrite U.
      * constructor.
Qed.

Definition joined : config := (F,(S0 >> S1 >> blank,S1,blank)).
Lemma start_all : forall v,
    c0 -[parse (program v)]->> opening v / named v joined.
Proof.
  intro v. apply ticks_steps. destruct v;reflexivity.
Qed.

Definition test l r : config := (A,(l,S0,r)).
Lemma successful : forall v c d, procedure mode978 c d ->
    named v c -[parse (program v)]->> cost v / named v d.
Proof. intros v c d H. inversion H; subst. apply ticks_steps. destruct v;reflexivity. Qed.

Lemma account : forall k c d, route mode978 k c d ->
    exists n, forall v,
    named v c -[parse (program v)]->> (n+cost v*k) / named v d.
Proof.
  intros k c d H. induction H as [c|c d e k U H [n J]|c d e k U H [n J]].
  - exists 0. intro v. rewrite Nat.mul_0_r. constructor.
  - exists (S n). intro v. eapply multistep_S; [apply renamed_step,U|apply J].
  - exists n. intro v. rewrite Nat.mul_succ_r.
    replace (n+(cost v*k+cost v)) with (cost v+(n+cost v*k)) by lia.
    eapply multistep_trans; [apply successful,U|apply J].
Qed.

(** The entry theorem for the seven-state interpreter starts four core
    steps before [joined]. Cancel those steps from a route to the last
    A0. No successful test is possible within that prefix. *)
Lemma cancel_core : forall m k c d e, route m k c e -> c -[gm]-> d ->
    fst c<>fst e -> fst c<>A -> route m k d e.
Proof.
  intros m k c d e H. destruct H as [c|c f e k U H|c f e k U H]; intros J N S0'.
  - contradiction.
  - rewrite (step_deterministic _ _ _ _ J U). exact H.
  - inversion U; subst; contradiction.
Qed.
Theorem from_join : forall k l r, route mode978 k Eblank (test l r) ->
    route mode978 k joined (test l r).
Proof.
  intros k l r H.
  pose proof (cancel_core _ _ _ _ _ H
    (@step_left gm E G S0 S1 blank blank eq_refl) ltac:(discriminate) ltac:(discriminate)) as J.
  pose proof (cancel_core _ _ _ _ _ J
    (@step_left gm G F S0 S1 blank (S1 >> blank) eq_refl) ltac:(discriminate) ltac:(discriminate)) as K.
  pose proof (cancel_core _ _ _ _ _ K
    (@step_right gm F D S0 S1 blank (S1 >> S1 >> blank) eq_refl) ltac:(discriminate) ltac:(discriminate)) as L0.
  exact (cancel_core _ _ _ _ _ L0
    (@step_right gm D F S1 S0 (S1 >> blank) (S1 >> blank) eq_refl)
      ltac:(discriminate) ltac:(discriminate)).
Qed.

Definition before v n k := opening v+(n+cost v*k).
Theorem before_all : forall k l r, route mode978 k Eblank (test l r) ->
    exists n, forall v, c0 -[parse (program v)]->> before v n k / named v (test l r).
Proof.
  intros k l r H. destruct (account _ _ _ (from_join _ _ _ H)) as [n J].
  exists n. intro v. eapply multistep_trans; [apply start_all|apply J].
Qed.

Print Assumptions successful.
Print Assumptions before_all.
