(** G12-9B uses the same nine-state parser as G12-9. The start
    in working state I becomes A, and the A0 halt becomes H0. *)
From G12 Require GNorm.
From Bank Require Export GPath.
From Coq Require Import String Ascii.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition champion :=
  "1RB1LF_0LC1LI_1LD1LB_1LE1LA_1LF0RE_1RG1RE_1LH0RF_1RZ0LB_1LH1RF"%string.
Definition championTM := G12.GNorm.parse champion.
Theorem champion_table :
  String.length champion=62 /\
  (forall q b, G12.GNorm.slot champion q b <> None) /\
  (forall q b, championTM (q,b)=None -> q=stH /\ b=S0) /\
  G12.GNorm.slot champion stH S0=Some (S1,R,None).
Proof.
  split; [reflexivity|]. split; [intros [] []; discriminate|].
  split; [intros [] [] H; try discriminate; split; reflexivity|reflexivity].
Qed.

Definition renameI (q:Q) :=
  match q with A=>stH | B=>B | C=>C | D=>G | E=>D | F=>F | G=>E | stH=>stI | stI=>A end.
Lemma champion_perm : Perm gm championTM renameI.
Proof.
  split.
  - intros [] [] H; try discriminate; reflexivity.
  - intros [] [] s d q H; try discriminate; inversion H; reflexivity.
Qed.
Definition normalized (c:config) : config :=
  (renameI (fst c),snd c).
Lemma normalize_run : forall c,
    Iblank ==> c -> exists n, c0 -[championTM]->> n / normalized c.
Proof.
  intros [q t] H. destruct (with_counter H) as [n R0]. exists n.
  exact (perm_multistep _ _ _ champion_perm n stI tape0 q t R0).
Qed.
Lemma normalize_ones : forall c N, ones c N -> ones (normalized c) N.
Proof.
  intros c N [q [l [r [s [C0 J]]]]]. subst c.
  exists (renameI q),l,r,s. split; [reflexivity|lia].
Qed.
