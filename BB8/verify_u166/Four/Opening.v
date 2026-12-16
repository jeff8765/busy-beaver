From FourTM Require Export GEntry.
From G12 Require GEndpoint.
From Coq Require Import String Ascii.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition table211 :=
  "1RB1RG_1RC0LB_1LD1LB_1RE0LC_0RH0RF_0RG1RD_1RA1RF_1RA1RZ"%string.
Notation parse := G12.GNorm.parse.
Notation slot := G12.GNorm.slot.
Notation run_Z := G12.GEndpoint.run_Z.

Theorem table211_slots :
  String.length table211=55 /\
  (forall q b, slot table211 q b <> None) /\
  (forall q b, parse table211 (q,b)=None -> q=stH /\ b=S1) /\
  slot table211 stH S1=Some (S1,R,None).
Proof.
  split;[reflexivity|]. split; [intros [] []; discriminate|].
  split; [intros [] [] H; try discriminate; split; reflexivity|reflexivity].
Qed.

Definition rename211 (q:Q) :=
  match q with A=>E | B=>F | C=>G | D=>D | E=>A | F=>C | G=>B | stH=>stH end.
Lemma renamed : Perm (flip gm) (parse table211) rename211.
Proof.
  split.
  - intros [] [] H; try discriminate; reflexivity.
  - intros [] [] s d q H; try discriminate; inversion H; reflexivity.
Qed.
Definition named (c:config) : config :=
  (rename211 (fst c),flip_tape (snd c)).
Lemma rename_run : forall c,
    (E,tape0) ==> c -> exists n, c0 -[parse table211]->> n / named c.
Proof.
  intros [q t] H. destruct (with_counter H) as [n R0]. exists n.
  exact (perm_multistep _ _ _ renamed n E tape0 q (flip_tape t)
            (flip_multistep gm n _ _ R0)).
Qed.
Lemma rename_ones : forall c N, ones c N -> ones (named c) N.
Proof.
  intros c N [q [l [r [s [C0 J]]]]]. subst c.
  exists (rename211 q),r,l,s. split; [reflexivity|lia].
Qed.

Definition checkpoint211 := DD (pl blank commonLeft) commonA false commonV.
Theorem from_blank : exists n, c0 -[parse table211]->> n / named checkpoint211.
Proof. exact (rename_run _ (proj2 common_path)). Qed.

Print Assumptions table211_slots.
Print Assumptions from_blank.
