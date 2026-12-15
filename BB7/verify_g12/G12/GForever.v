(** The scalar checker supplies enough information about the first two
    entries to apply the permanent-return proof. *)
From Coq Require Import String.
From G12 Require Export GPrefix.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque drive g_table gplans commonA commonV.

Lemma good_g_end : forall x l r, honest x l r ->
    tailZ x && agrees (regH x) (lit 0) && less (size x) (lit 4) (indexJ x)=true ->
    remH r=0 /\ flag r=true /\ gsafe (vec r).
Proof.
  intros x l [h z v] [H [k [r M]]] B0.
  change (models x l h z v H k r) in M. cbn [remH flag vec].
  repeat rewrite andb_true_iff in B0. destruct B0 as [[Z0 X0] J0].
  rewrite (flag_ok M) in Z0. subst z.
  pose proof (agrees_ok _ _ X0 l) as A0. rewrite (height M),lit_ok in A0.
  split; [lia|]. split; [reflexivity|].
  pose proof (less_ok _ _ _ J0 l (funds (wallet_ok M)) (count_vars (wallet_ok M))) as L0.
  rewrite lit_ok,(tally M) in L0. unfold vlevel in L0.
  split; [exact (fvalid (fringe M))|]. split; [lia|].
  pose proof (flower (fringe M)) as F0.
  pose proof (inherited (peeks x)) as P0.
  pose proof (front_second (retained_count (peeks x)) r v ltac:(lia) F0) as F1.
  destruct F0 as [_ [F0 _]].
  pose proof (margin_lb r). pose proof (margin_lb (r+2)).
  assert (T0:2<=length (tl v)) by (destruct v;cbn [length tl] in *;lia).
  rewrite head4_same in F1 by exact T0. lia.
Qed.
Theorem g_forever : ~halts gm Gblank.
Proof.
  pose proof gcomputed as C0. unfold gapprove in C0.
  destruct (drive machine gplans g_table []) as [[x [|y m]]|] eqn:D0;
    [|discriminate C0|discriminate C0].
  destruct g_start as [l [r [M H0]]].
  destruct (simultaneous machine honest sound_machine gplans g_table [] x [] l
    _ M (Forall_nil _) D0) as [t [b [U [A0 T0]]]].
  destruct (good_g_end _ _ _ U C0) as [R0 [Z0 S0x]].
  pose proof (T0 _ _ groute (from_held Gblank) (from_one Gblank) H0) as J.
  change (from_path Gblank g0 (remH b) (flag b) (vec b)) in J.
  rewrite R0,Z0 in J.
  exact (multistep_nonhalt _ _ _ (proj2 J) (g_permanent _ S0x)).
Qed.

Definition returning_table :=
  "1RB0LA_1LC1LA_1RD0LB_1RZ0RE_0RF1RC_1RG1RE_1RA1RF"%string.
Definition renameG (q:Q) :=
  match q with A=>D | B=>E | C=>F | D=>C | E=>G | F=>B | G=>A end.
Lemma returning_perm : Perm (flip gm) (parse returning_table) renameG.
Proof.
  split.
  - intros [] [] H; try discriminate; reflexivity.
  - intros [] [] w d p H; try discriminate; injection H as <- <- <-; reflexivity.
Qed.
(** A pointwise permutation witness keeps the proof constructive.
    Equality of transition functions is unnecessary. *)
Lemma two_reflections : Perm (flip (flip gm)) gm (fun q=>q).
Proof.
  split.
  - intros [] [] H; try discriminate; reflexivity.
  - intros [] [] w d p H; try discriminate; injection H as <- <- <-; reflexivity.
Qed.
Theorem returning_forever : ~halts (parse returning_table) c0.
Proof.
  intro H. apply g_forever.
  pose proof (perm_halts' _ _ _ G tape0 returning_perm H) as J.
  exact (perm_halts _ _ _ G tape0 two_reflections (flip_halts _ _ J)).
Qed.
Print Assumptions g_forever.
Print Assumptions returning_forever.
