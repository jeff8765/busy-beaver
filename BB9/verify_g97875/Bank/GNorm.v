(** The nine-state extension, with the actual "1RZ" instruction retained in
    [slot]. BusyCoq itself stops immediately before the write. *)
From Bank Require Export GPath.
From Coq Require Import String Ascii.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition champion :=
  "1RB1LF_0LC1LI_1LD1LB_1LE1LA_1LF0RE_1RG1RE_1LH0RF_1RZ0LB_1LH1RF"%string.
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
Lemma normalized_run : forall n c,
    Iblank -[gm]->> n / c -> c0 -[championTM]->> n / normalized c.
Proof.
  intros n [q t] R0.
  exact (perm_multistep _ _ _ champion_perm n stI tape0 q t R0).
Qed.
Lemma normalize_ones : forall c N, ones c N -> ones (normalized c) N.
Proof.
  intros c N [q [l [r [s [C0 J]]]]]. subst c.
  exists (renameI q),l,r,s. split; [reflexivity|lia].
Qed.
