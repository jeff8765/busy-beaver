From Coq Require Export Lia PeanoNat List.
Ltac split_division x d :=
  let h:=fresh "Id" in let e:=fresh "Lim" in
  let u:=fresh "rem" in let v:=fresh "quot" in
  let w:=fresh "W" in let z:=fresh "Z0" in
  pose proof (Nat.div_mod x d ltac:(lia)) as h;
  pose proof (Nat.mod_upper_bound x d ltac:(lia)) as e;
  remember (x mod d) as u eqn:w in *; clear w;
  remember (x/d) as v eqn:z in *; clear z.
Ltac residues :=
  repeat match goal with
    | |- context[?x mod ?d] => split_division x d
    | H:context[?x mod ?d] |- _ => split_division x d
    | |- context[?x / ?d] => split_division x d
    | H:context[?x / ?d] |- _ => split_division x d
  end; lia.
