From Split Require Export GCounter GPlan.
From SplitCert Require Export Dominance.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition vals (l:list Z) := map (number l).
Definition running (w:list token) (ms:list Z) (r:regs) :=
 live (view w ms) (remH r) (flag r) (vec r).
Record engine (A:Type) := Engine {
  nvar : A -> nat;
  headH : A -> lin;
  pass : list op -> A -> list lin -> option (A*list lin);
  jump : list op -> lin -> A -> list lin -> option (A*list lin)
}.
Arguments nvar {A} _ _.
Arguments headH {A} _ _.
Arguments pass {A} _ _ _ _.
Arguments jump {A} _ _ _ _ _.
Record sound {A:Type} (E:engine A) (ok:A->list Z->regs->Prop) : Prop := {
 denoted : forall x l r, ok x l r -> spaced l /\ length l=nvar E x /\
      number l (headH E x)=Z.of_nat (remH r);
 pass_ok : forall p x m y n l r, ok x l r -> pass E p x m=Some (y,n) ->
      exists t s, ok y t s /\ vals t n=vals l m /\ follows p r s;
 jump_ok : forall p u x m y n l r q, ok x l r -> 2<=q -> number l u=Z.of_nat q ->
      jump E p u x m=Some (y,n) ->
      exists t s, ok y t s /\ vals t n=vals l m /\ times (follows p) q r s
}.
