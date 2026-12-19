(** Data shared by the concrete machine proof and the finite certificate.
    All bit lists have their ordinary left-to-right orientation. *)
From Coq Require Export List Bool PeanoNat Lia.
Export ListNotations.
Open Scope nat_scope.

Definition bits := list bool.
Definition X : bits := [true;false].
Definition Y : bits := [false;false].
Definition Zb : bits := [true;true;false].
Definition W : bits := Zb ++ Zb.
Definition P : bits := X ++ Zb.
Fixpoint rep (w:bits) (n:nat) : bits :=
  match n with 0 => [] | S m => w ++ rep w m end.

Inductive unitKind := XX | XZ | YYYY.
Inductive token := bit (b:bool) | mark (k:unitKind) (id:nat).
Definition unitBits (k:unitKind) : bits :=
  match k with XX => X ++ X | XZ => P | YYYY => Y ++ Y end.
Definition expand (v:nat->nat) (x:token) : bits :=
  match x with bit b => [b] | mark k i => rep (unitBits k) (v i) end.
Fixpoint render (v:nat->nat) (src:list token) : bits :=
  match src with [] => [] | t::ts => expand v t ++ render v ts end.

(** Positive-tail D stores its last exponent r as r+1.
    Zero-tail D stores only the interior entries. *)
Definition vlevel (z:bool) (v:list nat) : nat :=
  if z then length v else length v - 1.

(** Pair arguments are implicitly padded with 4. The recursive function
    uses the pair count as its structural argument. *)
Definition emptyF (v:list nat) := [2 * hd 0 v + 6].
Fixpoint evalR (j:nat) (v:list nat) (n:nat) {struct j} : list nat :=
  match j with
  | 0 => [n+2]
  | S k =>
      let fk := match k with
                | 0 => emptyF
                | S _ => fun w => evalR k w 12
                end in
      (hd 4 (tl v)-2) :: Nat.iter (hd 4 v+1) fk (evalR k (tl (tl v)) n)
  end.
Definition f (j:nat) : list nat -> list nat :=
  match j with 0 => emptyF | S _ => fun v => evalR j v 12 end.
Lemma evalR_succ : forall j v n, evalR (S j) v n =
  (hd 4 (tl v)-2) :: Nat.iter (hd 4 v+1) (f j) (evalR j (tl (tl v)) n).
Proof. reflexivity. Qed.

Definition originalV := evalR 2 [4;4;4;4] 12.
Definition thirdV := f 2 (f 2 (f 2 originalV)).
Definition commonA := hd 0 thirdV.
Definition commonV := f 3 (f 3 (tl thirdV ++ [4;4])).
Definition commonLeft := rep P 3 ++ X ++ Y ++ X ++ X ++ X ++ Zb.
