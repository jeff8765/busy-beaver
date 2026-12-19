(** Use the literal tables, including the direction, write and move
    into Z. The printed machine and the core use the same core in reflected coordinates.
    The fast paths here are proved by the BusyCoq small-step semantics. *)
From Return Require Export Route.
From G12 Require Export GEndpoint.
From Coq Require Import Strings.String.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition b19027 :=
  "1RB1RG_1RC0LB_1LD1LB_1RE0LC_0RI0RF_0RG1RH_1RA1RF_1RE0RA_0RJ1LC_0LC1RZ"%string.
Definition name (q:Q) : Q :=
  match q with
    | A=>E | B=>F | C=>G | D=>D | E=>A | F=>C | G=>B
    | stH=>stH | stI=>stI | stJ=>stJ end.
Definition named (c:config) : config := (name (fst c),flip_tape (snd c)).

Theorem slots : String.length b19027=69 /\
  (forall q b, slot b19027 q b<>None) /\
  (forall q b, parse b19027 (q,b)=None -> q=stJ /\ b=S1) /\
  slot b19027 stJ S1=Some (S1,R,None).
Proof.
  split; [reflexivity|]. split; [intros [] [];discriminate|].
  split; [intros [] [] H;try discriminate;split;reflexivity|reflexivity].
Qed.

Lemma rename_core : forall q b w d p, gm (q,b)=Some (w,d,p) ->
    parse b19027 (name q,b)=Some (w,flip_dir d,name p).
Proof.
  intros [] [] w d p H; try discriminate; inversion H; reflexivity.
Qed.
Lemma renamed_step : forall c d, c -[gm]-> d ->
    named c -[parse b19027]-> named d.
Proof.
  intros c d H. destruct H as [q p x w l r J|q p x w l r J].
  - exact (@step_right (parse b19027) (name q) (name p) x w r l
      (rename_core _ _ _ _ _ J)).
  - exact (@step_left (parse b19027) (name q) (name p) x w r l
      (rename_core _ _ _ _ _ J)).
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


Lemma successful : forall c d, procedure mode140 c d ->
    exists k, named c -[parse b19027]->> k / named d.
Proof.
  intros c d H. inversion H; subst.
  - exists 2. apply ticks_steps. reflexivity.
  - exists 3. apply ticks_steps. reflexivity.
Qed.
Lemma account : forall k c d, route mode140 k c d ->
    exists n, named c -[parse b19027]->> n / named d.
Proof.
  intros k c d H. induction H as [c|c d e k U H [n J]|c d e k U H [n J]].
  - exists 0. constructor.
  - exists (S n). eapply multistep_S; [apply renamed_step,U|exact J].
  - destruct (successful _ _ U) as [v W0]. exists (v+n).
    eapply multistep_trans; eassumption.
Qed.
