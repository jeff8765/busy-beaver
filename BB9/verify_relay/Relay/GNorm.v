(** G12-9R uses the same nine-state parser as G12-9. The start
    in working state F becomes A. The halt remains I0. *)
From G12 Require GNorm.
From Relay Require Export GPath.
From Coq Require Import String Ascii.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition champion :=
  "1RB1RG_1LC0RA_0LI0LD_0LE1LB_1LF1LD_1LG1LH_1LA0RG_0RB0RC_1RZ1RH"%string.
Definition championTM := G12.GNorm.parse champion.
Theorem champion_table :
  String.length champion=62 /\
  (forall q b, G12.GNorm.slot champion q b <> None) /\
  (forall q b, championTM (q,b)=None -> q=stI /\ b=S0) /\
  G12.GNorm.slot champion stI S0=Some (S1,R,None).
Proof.
  split; [reflexivity|]. split; [intros [] []; discriminate|].
  split; [intros [] [] H; try discriminate; split; reflexivity|reflexivity].
Qed.

Definition renameF (q:Q) :=
  match q with A=>C | B=>D | C=>E | D=>B | E=>F | F=>A | G=>G | stH=>stH | stI=>stI end.
Lemma champion_perm : Perm gm championTM renameF.
Proof.
  split.
  - intros [] [] H; try discriminate; reflexivity.
  - intros [] [] s d q H; try discriminate; inversion H; reflexivity.
Qed.
Definition normalized (c:config) : config :=
  (renameF (fst c),snd c).
Lemma normalize_run : forall c,
    Fblank ==> c -> exists n, c0 -[championTM]->> n / normalized c.
Proof.
  intros [q t] H. destruct (with_counter H) as [n R0]. exists n.
  exact (perm_multistep _ _ _ champion_perm n F tape0 q t R0).
Qed.
Lemma normalize_ones : forall c N, ones c N -> ones (normalized c) N.
Proof.
  intros c N [q [l [r [s [C0 J]]]]]. subst c.
  exists (renameF q),l,r,s. split; [reflexivity|lia].
Qed.
