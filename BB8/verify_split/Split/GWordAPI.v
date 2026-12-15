(** Interface of the independent left-hand word and scalar checkers.
    The two semantic checks are proved in GWords. *)
From Split Require Export GSteps.
From Coq Require Export ZArith.
Open Scope nat_scope.

Inductive op :=
 | ov (x:nat)  (* live_even, pop x copies of X *)
 | op1 (x:nat) (* live_pos, pop x copies of X *)
 | oz          (* live_zero, append Y *)
 | ow.         (* live_fold, append W *)

Inductive strip_step : op -> bits -> bits -> Prop :=
 | ss_ev : forall x l m, Turn l (m++rep X x) -> strip_step (ov x) l m
 | ss_pos : forall x l m, Turn l (m++rep X x) -> strip_step (op1 x) l m
 | ss_zero : forall l m, Turn l m -> strip_step oz l (m++Y)
 | ss_fold : forall l, strip_step ow l (l++W).

Inductive plays : list op -> bits -> bits -> Prop :=
 | pl_nil : forall l, plays [] l l
 | pl_cons : forall i p a b c, strip_step i a b -> plays p b c -> plays (i::p) a c.

Inductive times {A:Type} (R:A->A->Prop) : nat -> A -> A -> Prop :=
 | ti_nil : forall a, times R 0 a a
 | ti_cons : forall q a b c, R a b -> times R q b c -> times R (S q) a c.

Definition view (w:list token) (ns:list Z) := render (fun i=>Z.to_nat (nth i ns 0%Z)) w.
Definition safe (ns:list Z) := Forall (fun z => (0<=z)%Z) ns.

Inductive glue := kill (n:nat) | make (n:nat) | shift (d:Z).
Inductive aligned : list glue -> list Z -> list Z -> Prop :=
 | al_nil : aligned [] [] []
 | al_kill : forall n g a b, aligned g a b -> aligned (kill n::g) (Z.of_nat n::a) b
 | al_make : forall n g a b, aligned g a b -> aligned (make n::g) a (Z.of_nat n::b)
 | al_shift : forall d g a b x, aligned g a b -> aligned (shift d::g) (x::a) ((x+d)%Z::b).

Inductive adjusted (q:nat) : list Z -> list Z -> list Z -> Prop :=
 | adj_nil : adjusted q [] [] []
 | adj_step : forall d ds a b x, adjusted q ds a b ->
      adjusted q (d::ds) (x::a) ((x+Z.of_nat q*d)%Z::b).
