(** Retained the parser from GNorm. *)
From BB10 Require Export Individual102 KOnes KUniq.
From Coq Require Import Lia List.
Import ListNotations.
From Coq Require Import String Ascii.
Open Scope nat_scope.

Definition sIndex (q:Q) :=
  match q with A=>0 | B=>1 | C=>2 | D=>3 | E=>4 | F=>5 | G=>6 | stH=>7 | stI=>8 | stJ=>9 end.
Definition stateChar (a:ascii) : option (option Q) :=
  match a with
  | "A"%char => Some (Some A) | "B"%char => Some (Some B)
  | "C"%char => Some (Some C) | "D"%char => Some (Some D)
  | "E"%char => Some (Some E) | "F"%char => Some (Some F)
  | "G"%char => Some (Some G) | "H"%char => Some (Some stH)
  | "I"%char => Some (Some stI) | "J"%char => Some (Some stJ) | "Z"%char => Some None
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
