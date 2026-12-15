(** Bare counter dynamics. The left and the right side use the same script. *)
From Split Require Export GWordAPI.
From Coq Require Export Sorting.Sorted.
Set Default Goal Selector "!".
Open Scope nat_scope.

Record regs := State { remH:nat; flag:bool; vec:list nat }.
Inductive pulse_step : op -> regs -> regs -> Prop :=
| ps_fold : forall z a v, v<>[] -> pulse_step ow (State 0 z (a::v)) (State a z v)
| ps_even : forall x h z v, 0<h -> Nat.even h=true ->
    pulse_step (ov x) (State h z v)
      (State (h-2+x) (negb z) (if z then v++[4] else v))
| ps_pos : forall x h v, Nat.odd h=true ->
    pulse_step (op1 x) (State h false v) (State (h-1+x) false (f (vlevel false v) v))
| ps_zero : forall h a v, Nat.odd h=true ->
    pulse_step oz (State h true (a::v))
      (State (a-1) false (Nat.iter (h+1) (f (length v)) (v++[4]))).
Inductive follows : list op -> regs -> regs -> Prop :=
| fol_nil : forall s, follows [] s s
| fol_cons : forall i p a b c, pulse_step i a b -> follows p b c -> follows (i::p) a c.

Lemma follows_cat : forall p u a b c, follows p a b -> follows u b c -> follows (p++u) a c.
Proof.
 intros p u a b c E. induction E;intros F;[exact F|].
 cbn [app]. eapply fol_cons;[eassumption|]. apply IHE;assumption.
Qed.

(** The visits to f_j are in reverse order. Padding steps add no visit. *)
Inductive trail (v:list nat) : list nat -> list nat -> Prop :=
| tr_nil : trail v [] v
| tr_pad : forall p w, trail v p w -> trail v p (w++[4])
| tr_call : forall p w k, trail v p w -> length w=k+1 -> trail v (k::p) (f k w).

Record sites := Sites { initial : nat; penult : nat; latest : nat }.
Record slope := Slope {
  gainH : Z;         (* signed change of h *)
  needH : Z;         (* minimal h before this iteration *)
  gainJ : nat;       (* increase in vlevel *)
  endZ : bool;       (* output tail *)
  visits : option sites
}.
Definition repeatable (z:bool) (s:slope) :=
 Bool.eqb z (endZ s) && Z.even (gainH s).
Definition accounts (s:slope) (j q:nat) (p:list nat) :=
 match visits s with
 | None => p=[]
 | Some a =>
    let b:=j+(q-1)*gainJ s in
    exists tail, p=(b+latest a)::(b+penult a)::tail /\
        last p 0=j+initial a /\ StronglySorted ge p
 end.
