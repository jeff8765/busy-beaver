(** Word-level proof plan. A recurrence count is computed as
    (reg[which]-stop)/stride with reg[0]=h and reg[1..]=marker counts. *)
From G12 Require Export GWords.
Set Default Goal Selector "!".
Open Scope nat_scope.

Record recurrence := Recur {
  shifts : list Z;
  which : nat;
  stop : Z;
  stride : Z
}.
Record plan := Plan {
  script : list op;
  recur : option recurrence;
  joins : list glue
}.
Definition left_ok (w:list token) (a:plan) (w':list token) :=
 check_word w (script a) (option_map shifts (recur a)) (joins a) w'.
Inductive route : list token -> list plan -> list token -> Prop :=
| route_nil : forall w, route w [] w
| route_cons : forall w a w' t w'',
     left_ok w a w'=true -> route w' t w'' -> route w (a::t) w''.

Definition literals (w:bits) := map bit w.
Definition first_word := literals commonLeft.
Definition final_word :=
 literals (rep P 13++X++Y++Y++W)++[mark XX 0]++literals (X++Zb)++
 [mark XX 1]++literals (X++Zb)++[mark XZ 2].
