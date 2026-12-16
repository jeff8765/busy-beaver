(** * KOnes.v : counting ones (textually the same as BB7/verify/Defs.v). *)
From BB8 Require Import Individual82.
From Coq Require Import List.
Import ListNotations.

(** Counting ones (textually the same as BB7/verify/Defs.v). *)
Definition sym_val (s : Sym) : nat :=
  match s with
  | S0 => 0
  | S1 => 1
  end.

Fixpoint count1 (xs : list Sym) : nat :=
  match xs with
  | [] => 0
  | x :: t => sym_val x + count1 t
  end.

Definition ones (c : Q * tape) (N : nat) : Prop :=
  exists (q : Q) (L R : list Sym) (s : Sym),
    c = (q, (L *> const S0, s, R *> const S0)) /\ N = count1 L + sym_val s + count1 R.
