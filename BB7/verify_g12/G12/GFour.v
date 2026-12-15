(** A fourth normalized seven-state run with an exact score difference. *)
From Coq Require Import String.
From G12 Require Export GJointEnd.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition fourth_table :=
  "1RB1RG_1LC0RA_1RZ0LD_0LE1LB_1LF1LD_1LG1LE_1LA0RG"%string.
Definition renameF (q:Q) :=
  match q with A=>C | B=>D | C=>E | D=>B | E=>F | F=>A | G=>G end.
Lemma fourth_perm : Perm gm (parse fourth_table) renameF.
Proof.
  split.
  - intros [] [] H; try discriminate; reflexivity.
  - intros [] [] w d p H; try discriminate; injection H as <- <- <-; reflexivity.
Qed.
Lemma end_from : forall origin p u v k h t,
    from_path origin (terminal p u v k) h false t -> 0<u -> 0<v -> 0<h ->
    origin ==> finalConfig p u v k h t.
Proof.
  intros origin p u v k h t [T I] U V H.
  rewrite terminal_rearrange in I.
  eapply evstep_trans; [exact I|].
  eapply evstep_trans; [apply bounce|].
  eapply evstep_trans; [apply (back_suffix u v k h t U V H T)|].
  unfold finalConfig,finalLeft,finalRight. rewrite pl_cat,pr_cat,pr_cat.
  apply final_seven.
Qed.
Theorem end_fourth : forall p u v k h t,
    from_path Fblank (terminal p u v k) h false t -> 0<u -> 0<v -> 0<h ->
    exists m, counted_pair fourth_table m (preScore p u v k h t).
Proof.
  intros p u v k h t L0 U V H.
  destruct (with_counter (end_from Fblank _ _ _ _ _ _ L0 U V H)) as [m R0].
  pose proof (perm_multistep _ _ _ fourth_perm m F tape0 A _ R0) as R1.
  exists m. eapply count_both; [exact R1|reflexivity|].
  apply (ones_state A). exact (exact_preScore _ _ _ _ _ _ (proj1 L0) U V H).
Qed.
Lemma pair_length : forall s n N, counted_pair s n N -> N<=n.
Proof.
  intros s n N [[c [R0 [_ T]]] _].
  assert (W0:ones c0 0) by (exists A,([]:list Sym),([]:list Sym),S0;split;reflexivity).
  destruct (steps_ones _ _ _ _ _ R0 W0) as [K [U L0]].
  rewrite (ones_unique _ _ _ T U). exact L0.
Qed.

Theorem four_starts :
    exists n m count, deeper_bound<count /\ count<=m /\ count+3<=n /\
      counted_pair champion (S n) (count+3) /\
      counted_pair tied (S n) (count+3) /\
      counted_pair earlier n (count+3) /\
      counted_pair fourth_table m count.
Proof.
  destruct dual_result as [u [v [k [h [t [L0 [L1 [U [V [H K]]]]]]]]]].
  destruct (end_fourth _ _ _ _ _ _ L1 U V H) as [m Y0].
  destruct (normalized_terminal 13 u v k h t L0 U V H) as [i [a [R0 [T0 W0]]]].
  assert (B0:deeper_bound<preScore 12 u v k h t).
  { eapply Nat.lt_le_trans; [exact K|]. unfold preScore. pose proof (hd_counter t). lia. }
  destruct (tied_times _ champion_seed) as [n [N [_ [_ [J [Q0 Q1]]]]]].
  assert (Eq : N=preScore 13 u v k h t).
  { destruct J as [[c [R1 [T1 W1]]] _].
    exact (score_of _ _ _ (without_counter _ _ _ _ R0) T0 W0
             _ _ (without_counter _ _ _ _ R1) T1 W1). }
  assert (B1:N=preScore 12 u v k h t+3) by (rewrite Eq;unfold preScore;lia).
  rewrite B1 in J,Q0,Q1.
  exists n,m,(preScore 12 u v k h t). split; [exact B0|].
  split; [exact (pair_length _ _ _ Y0)|]. split; [exact (pair_length _ _ _ Q1)|].
  split; [exact J|].
  split; [exact Q0|]. split; [exact Q1|exact Y0].
Qed.
Print Assumptions four_starts.
