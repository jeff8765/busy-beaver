(** The nine-state extension, with the actual "1RZ" instruction retained in
    [slot]. BusyCoq itself stops immediately before the write. *)
From G12 Require Export GPath.
From Coq Require Import String Ascii.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition champion :=
  "1RB0LF_1RC0LB_1LD1LB_1RE0LC_1RH0RF_0RG1RD_1RA1RF_1RZ0RI_0LB0RD"%string.
Definition sIndex (q:Q) :=
  match q with A=>0 | B=>1 | C=>2 | D=>3 | E=>4 | F=>5 | G=>6 | stH=>7 | stI=>8 end.
Definition stateChar (a:ascii) : option (option Q) :=
  match a with
  | "A"%char => Some (Some A) | "B"%char => Some (Some B)
  | "C"%char => Some (Some C) | "D"%char => Some (Some D)
  | "E"%char => Some (Some E) | "F"%char => Some (Some F)
  | "G"%char => Some (Some G) | "H"%char => Some (Some stH)
  | "I"%char => Some (Some stI) | "Z"%char => Some None
  | _ => None
  end.
Definition slot (s:string) (q:Q) (b:Sym) : option (Sym * dir * option Q) :=
  let k := 7*sIndex q + match b with S0 => 0 | S1 => 3 end in
  match String.get k s, String.get (k+1) s, String.get (k+2) s with
  | Some x,Some y,Some z =>
    match stateChar z with
    | Some next =>
      match x,y with
      | "0"%char,"L"%char => Some (S0,L,next)
      | "0"%char,"R"%char => Some (S0,R,next)
      | "1"%char,"L"%char => Some (S1,L,next)
      | "1"%char,"R"%char => Some (S1,R,next)
      | _,_ => None end
    | None => None end
  | _,_,_ => None end.
Definition parse (s:string) : TM := fun '(q,b) =>
  match slot s q b with
  | Some (w,d,Some q') => Some (w,d,q')
  | _ => None
  end.

Definition championTM := parse champion.
Theorem champion_table :
  String.length champion=62 /\
  (forall q b, slot champion q b <> None) /\
  (forall q b, championTM (q,b)=None -> q=stH /\ b=S0) /\
  slot champion stH S0=Some (S1,R,None).
Proof.
  split; [reflexivity|]. split; [intros [] []; discriminate|].
  split; [intros [] [] H; try discriminate; split; reflexivity|reflexivity].
Qed.

Definition renameE (q:Q) :=
  match q with A=>E | B=>F | C=>G | D=>D | E=>A | F=>C | G=>B | stH=>stH | stI=>stI end.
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
