(** The same parser and definition of run_Z as in G12-8. *)
From Split Require Export GTerminal.
From G12 Require GEndpoint.
From Coq Require Import String Ascii.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition champion :=
  "1RB1RG_1RC0LB_1LD1LB_1RE0LC_0LC0RF_0RG1RH_1RA1RF_1RE1RZ"%string.
Notation parse := G12.GNorm.parse.
Notation slot := G12.GNorm.slot.
Notation run_Z := G12.GEndpoint.run_Z.

Definition championTM := parse champion.
Theorem champion_table :
  String.length champion=55 /\
  (forall q b, slot champion q b <> None) /\
  (forall q b, championTM (q,b)=None -> q=stH /\ b=S1) /\
  slot champion stH S1=Some (S1,R,None).
Proof.
  split; [reflexivity|]. split; [intros [] []; discriminate|].
  split; [intros [] [] H; try discriminate; split; reflexivity|reflexivity].
Qed.

Definition renameE (q:Q) :=
  match q with A=>E | B=>F | C=>G | D=>D | E=>A | F=>C | G=>B | stH=>stH end.
Lemma champion_perm : Perm (flip gm) championTM renameE.
Proof.
  split.
  - intros [] [] H; try discriminate; reflexivity.
  - intros [] [] s d q H; try discriminate; inversion H; reflexivity.
Qed.
Definition normalized (c:config) : config :=
  (renameE (fst c),flip_tape (snd c)).
Lemma normalize_run : forall c,
    Eblank ==> c -> exists n, c0 -[championTM]->> n / normalized c.
Proof.
  intros [q t] H. destruct (with_counter H) as [n R0]. exists n.
  exact (perm_multistep _ _ _ champion_perm n E tape0 q (flip_tape t)
            (flip_multistep gm n _ _ R0)).
Qed.
Lemma normalize_ones : forall c N, ones c N -> ones (normalized c) N.
Proof.
  intros c N [q [l [r [s [C0 J]]]]]. subst c.
  exists (renameE q),r,l,s. split; [reflexivity|lia].
Qed.
