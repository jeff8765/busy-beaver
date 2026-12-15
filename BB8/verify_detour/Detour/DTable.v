(** A longer run with the same number of ones. Working labels
    keep E as the initial state and reflect the printed table. *)
From Split Require Export GEndpoint.
From Coq Require Import String Ascii.
Set Default Goal Selector "!".
Local Open Scope nat_scope.

Definition detour :=
  "1RB1RH_1RC0LB_1LD1LB_1RF0RE_1RZ1LF_0LC0RG_0RH1RD_1RA1RG"%string.
Definition detourTM := parse detour.
Definition dm : TM := fun '(q,s) =>
  match q,s with
  | A,S0 => None
  | A,S1 => Some (S1,R,stH)
  | B,S0 => Some (S0,L,C)
  | B,S1 => Some (S1,L,D)
  | C,S0 => Some (S1,L,E)
  | C,S1 => Some (S1,L,B)
  | D,S0 => Some (S1,L,stH)
  | D,S1 => Some (S0,L,A)
  | E,S0 => Some (S1,L,G)
  | E,S1 => Some (S1,L,C)
  | F,S0 => Some (S1,R,D)
  | F,S1 => Some (S1,R,G)
  | G,S0 => Some (S1,L,F)
  | G,S1 => Some (S0,R,G)
  | stH,S0 => Some (S0,R,F)
  | stH,S1 => Some (S0,L,B)
  end.
Theorem detour_table :
  String.length detour=55 /\
  (forall q b, slot detour q b <> None) /\
  (forall q b, detourTM (q,b)=None -> q=E /\ b=S0) /\
  slot detour E S0=Some (S1,R,None).
Proof.
  split; [reflexivity|]. split; [intros [] []; discriminate|].
  split; [intros [] [] H; try discriminate; split; reflexivity|reflexivity].
Qed.

Definition printed (q:Q) :=
  match q with A=>E | B=>G | C=>stH | D=>D | E=>A | F=>C | G=>B | stH=>F end.
Lemma detour_perm : Perm (flip dm) detourTM printed.
Proof.
  split.
  - intros [] [] H; try discriminate; reflexivity.
  - intros [] [] s d q H; try discriminate; inversion H; reflexivity.
Qed.
Definition normalD (c:config) : config :=
  (printed (fst c),flip_tape (snd c)).
Lemma normalize_detour : forall n c,
    Eblank -[dm]->> n / c -> c0 -[detourTM]->> n / normalD c.
Proof.
  intros n [q t] R0.
  exact (perm_multistep _ _ _ detour_perm n E tape0 q (flip_tape t)
            (flip_multistep dm n _ _ R0)).
Qed.

(** In G12-8S only F0 leads to D. It has just written a one on
    the left. In the new machine D1 visits that one before returning
    to its original target. The other running transitions cost one. *)
Definition image q :=
  match q with A=>stH | stH=>D | _=>q end.
Definition embed (c:config) : config := (image (fst c),snd c).
Definition invariant (c:config) : Prop :=
  match c with (D,(l,_,_)) => Streams.hd l=S1 | _=>True end.
Definition extra (c:config) :=
  match c with (D,(_,S1,_)) => 1 | _=>0 end.
Lemma preserve : forall c d, c -[gm]-> d -> invariant d.
Proof.
  intros c d H. destruct H as [q q' s b l r T|q q' s b l r T];
    destruct q,s;cbn [gm] in T;inversion T;subst;try exact I;reflexivity.
Qed.
Lemma simulate_step : forall c d, invariant c -> c -[gm]-> d ->
    embed c -[dm]->> (1+2*extra c) / embed d.
Proof.
  intros c d G H. destruct H as [q q' s b l r T|q q' s b l r T];
    destruct q,s;cbn [gm] in T;inversion T;subst;
    cbn [embed fst snd image extra invariant] in *;
    try solve [eapply multistep_S;[apply @step_left;reflexivity|constructor]];
    try solve [eapply multistep_S;[apply @step_right;reflexivity|constructor]].
  destruct l as [x u]. cbn in G. subst x.
  eapply multistep_S;[apply @step_left;reflexivity|].
  eapply multistep_S;[apply @step_right;reflexivity|].
  eapply multistep_S;[apply @step_right;reflexivity|].
  constructor.
Qed.
