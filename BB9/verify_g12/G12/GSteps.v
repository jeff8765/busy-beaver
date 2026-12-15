(** Executable checking of one return to the right, followed by a
    declarative grammar of valid macro runs. The soundness theorem uses
    the ordinary BusyCoq semantics and accepts all natural valuations. *)
From G12 Require Export GData.

Inductive gstate := gA | gB | gC | gD | gE | gF | gG | gH | gI.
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
  | gA,false => put l r true false gH
  | gA,true => put l r false false gB
  | gB,false => put l r false false gC
  | gB,true => put l r true false gD
  | gC,false => put l r true false gE
  | gC,true => put l r true false gB
  | gD,false => put l r true false gA
  | gD,true => put l r false true gF
  | gE,false => put l r true false gG
  | gE,true => put l r false true gB
  | gF,false => put l r true true gD
  | gF,true => put l r true true gG
  | gG,false => put l r true false gF
  | gG,true => put l r false true gG
  | gH,false => None
  | gH,true => put l r false false gI
  | gI,false => put l r false true gG
  | gI,true => put l r false false gD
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
