(** Classification of all seven blank starts of the common graph. *)
From Coq Require Import String.
From G12 Require Export GFour GForever.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition stopped (tm:TM) q n N :=
  exists c, (q,tape0) -[tm]->> n / c /\ halted tm c /\ ones c N.
Lemma perm_back : forall s tm f q n N,
    Perm tm (parse s) f -> f q=A -> counted_pair s n N -> stopped tm q n N.
Proof.
  intros s tm f q n N P0 H0 [[[p t] [R0 [T0 W0]]] _].
  assert (R1: (f q,tape0) -[parse s]->> n / (p,t)) by (rewrite H0;exact R0).
  destruct (perm_multistep' _ _ _ P0 n q tape0 p t R1) as [a [J H1]].
  subst p. exists (a,t). split; [exact J|]. split.
  - exact (perm_halted' _ _ _ _ _ P0 T0).
  - exact (ones_state _ _ _ _ W0).
Qed.
Lemma unreflect : forall q n N, stopped (flip gm) q n N -> stopped gm q n N.
Proof.
  intros q n N [c [R0 [T0 W0]]].
  pose proof (flip_multistep _ _ _ _ R0) as R1.
  pose proof (flip_halted _ _ T0) as T1.
  exists (flip_conf c). split.
  - destruct c as [a t].
    exact (perm_multistep _ _ _ two_reflections n q tape0 a (flip_tape t) R1).
  - split.
    + destruct c as [a t]. exact (perm_halted _ _ _ a (flip_tape t) two_reflections T1).
    + destruct W0 as [p [l [r [x [J K]]]]]. subst c.
      exists p,r,l,x. split; [reflexivity|lia].
Qed.

Definition renameB (q:Q) := to_tied (renameE q).
Definition renameC (q:Q) := to_earlier (renameE q).
Lemma tied_perm : Perm (flip gm) (parse tied) renameB.
Proof.
  split.
  - intros [] [] H; try discriminate; reflexivity.
  - intros [] [] w d p H; try discriminate; injection H as <- <- <-; reflexivity.
Qed.
Lemma earlier_perm : Perm (flip gm) (parse earlier) renameC.
Proof.
  split.
  - intros [] [] H; try discriminate; reflexivity.
  - intros [] [] w d p H; try discriminate; injection H as <- <- <-; reflexivity.
Qed.
Lemma stop_A : stopped gm A 0 0.
Proof.
  exists (A,tape0). split; [constructor|]. split; [reflexivity|].
  exists A,([]:list Sym),([]:list Sym),S0. split; reflexivity.
Qed.
Lemma stop_D : stopped gm D 1 1.
Proof.
  exists (A,(blank,S0,S1 >> blank)). split.
  - eapply multistep_S; [apply @step_left;reflexivity|]. constructor.
  - split; [reflexivity|]. exists A,([]:list Sym),[S1],S0. split; reflexivity.
Qed.

Theorem seven_starts : exists n m N,
    deeper_bound<N /\ N<=m /\ N+3<=n /\
    stopped gm A 0 0 /\
    stopped gm B (S n) (N+3) /\
    stopped gm C n (N+3) /\
    stopped gm D 1 1 /\
    stopped gm E (S n) (N+3) /\
    stopped gm F m N /\
    ~halts gm (G,tape0).
Proof.
  destruct four_starts as [n [m [N [U [V [J [E0 [B0 [C0 F0]]]]]]]]].
  exists n,m,N. split; [exact U|]. split; [exact V|]. split; [exact J|].
  split; [exact stop_A|]. split; [|split;[|split;[exact stop_D|]]].
  - exact (unreflect _ _ _ (perm_back _ _ _ B _ _ tied_perm eq_refl B0)).
  - exact (unreflect _ _ _ (perm_back _ _ _ C _ _ earlier_perm eq_refl C0)).
  - split; [|split].
    + exact (unreflect _ _ _ (perm_back _ _ _ E _ _ champion_perm eq_refl E0)).
    + exact (perm_back _ _ _ F _ _ fourth_perm eq_refl F0).
    + exact g_forever.
Qed.
Print champion.
Check time30.
Check four_starts.
Check seven_starts.
Print Assumptions seven_starts.
