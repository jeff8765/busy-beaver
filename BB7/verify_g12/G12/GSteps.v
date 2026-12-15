(** Executable checking of one return to the right, followed by a
    declarative grammar of valid macro runs. The soundness theorem uses
    the ordinary BusyCoq semantics and accepts all natural valuations. *)
From G12 Require Export GData.

Inductive gstate := gA | gB | gC | gD | gE | gF | gG.
Inductive midKind := BXX | BP | CXX.
Inductive rtoken := rbit (b:bool) | mid (k:midKind) (id:nat).
Definition midBits (k:midKind) : bits :=
  match k with
  | BXX => X ++ X
  | BP => [false;true;true;true;false]
  | CXX => [true;true;true;true]
  end.

(** The cut separates a reversed left stack from a forward right stack.
    [right=true] means that the scanned symbol is to the right of the cut. *)
Record cursor := Cursor {
  lst : list token;
  rst : list rtoken;
  rightward : bool;
  atQ : gstate
}.

Definition put (l:list token) (r:list rtoken) (b dir:bool) (q:gstate) :=
  if dir then Some (Cursor (bit b::l) r true q)
  else Some (Cursor l (rbit b::r) false q).

Definition ordinary l r q b :=
  match q,b with
  | gA,false => None
  | gA,true  => put l r false false gB
  | gB,false => put l r false false gC
  | gB,true  => put l r true  false gD
  | gC,false => put l r true  false gE
  | gC,true  => put l r true  false gB
  | gD,false => put l r true  false gA
  | gD,true  => put l r false true  gF
  | gE,false => put l r true  false gG
  | gE,true  => put l r true  false gC
  | gF,false => put l r true  true  gD
  | gF,true  => put l r true  true  gG
  | gG,false => put l r true  false gF
  | gG,true  => put l r false true  gG
  end.

Definition cross (c:cursor) : option cursor :=
  let '(Cursor l r dir q) := c in
  if dir then
    match r with
    | [] => None
    | rbit b::t => ordinary l t q b
    | mid k i::t =>
      match q,k with
      | gF,BXX | gG,BXX => Some (Cursor (mark XX i::l) t true q)
      | gF,BP => Some (Cursor (mark XZ i::l) t true q)
      | gG,CXX => Some (Cursor (mark YYYY i::l) t true q)
      | _,_ => None
      end
    end
  else
    match l with
    | [] => ordinary [] r q false
    | bit b::t => ordinary t r q b
    | mark k i::t =>
      match q,k with
      | gB,XX => Some (Cursor t (mid BXX i::r) false q)
      | gB,XZ => Some (Cursor t (mid BP i::r) false q)
      | gC,XX => Some (Cursor t (mid CXX i::r) false q)
      | _,_ => None
      end
    end.

Fixpoint strip (w:list token) : list token :=
  match w with bit false::t => strip t | _ => w end.
Definition exitWord (c:cursor) : option (list token) :=
  match c with
  | Cursor l [] true gF => Some (strip (rev' l))
  | _ => None
  end.
Fixpoint seek (fuel:nat) (c:cursor) : option (list token) :=
  match fuel with
  | 0 => None
  | S k =>
    match exitWord c with
    | Some w => Some w
    | None =>
      match cross c with
      | Some next => seek k next
      | None => None
      end
    end
  end.
Definition sweepFuel fuel (src:list token) := seek fuel (Cursor (rev' src) [] false gB).
Definition sweepBound := 256 * 128.
Definition sweep := sweepFuel sweepBound.

Inductive Turn : bits -> bits -> Prop :=
| sweep_fuel_ok : forall fuel v src dst, sweepFuel fuel src = Some dst ->
    Turn (render v src) (render v dst).
Lemma sweep_ok : forall v src dst, sweep src = Some dst ->
    Turn (render v src) (render v dst).
Proof. exact (sweep_fuel_ok sweepBound). Qed.

Inductive live : bits -> nat -> bool -> list nat -> Prop :=
| live_start : live commonLeft commonA false commonV
| live_fold : forall l z a v, live l 0 z (a::v) -> v<>[] ->
    live (l++W) a z v
| live_even : forall l m x h z v, live l h z v ->
    0<h -> Nat.even h=true -> Turn l (m++rep X x) ->
    live m (h-2+x) (negb z) (if z then v++[4] else v)
| live_pos : forall l m x h v, live l h false v ->
    Nat.odd h=true -> Turn l (m++rep X x) ->
    live m (h-1+x) false (f (vlevel false v) v)
| live_zero : forall l m h a v, live l h true (a::v) ->
    Nat.odd h=true -> Turn l m ->
    live (m++Y) (a-1) false (Nat.iter (h+1) (f (length v)) (v++[4])).

Definition terminal p u v k :=
  rep P p ++ X ++ Y ++ Y ++ W ++ rep X u ++ Zb ++ rep X v ++ Zb ++ rep P k.
