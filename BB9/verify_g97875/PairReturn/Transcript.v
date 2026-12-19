(** Compact encoding for untrusted word hints. Decoding has no
    mathematical preconditions. In particular no property of a raw
    integer supplied by the generator is taken as an assumption. *)
From PairReturn Require Export Word.
Set Default Goal Selector "!".
Open Scope nat_scope.

(** Each marker is surrounded by fifteen literal units. The arithmetic
    interpreter tracks the remaining count. Read low bits first. *)
Definition hole (k:unitKind) (i:nat) (r:list token) :=
  map bit (rep (unitBits k) 3) ++ mark k i :: map bit (rep (unitBits k) 12) ++ r.
Fixpoint unpack_word (p:positive) (i:nat) : list token :=
  match p with
  | xO q => bit false :: unpack_word q i
  | xI (xO q) => bit true :: unpack_word q i
  | xI (xI (xO q)) => hole XZ i (unpack_word q (S i))
  | xI (xI (xI (xO q))) => hole XX i (unpack_word q (S i))
  | xI (xI (xI (xI (xO q)))) => hole YYYY i (unpack_word q (S i))
  | xI (xI (xI (xI (xI (xO q))))) => mark XZ i::unpack_word q (S i)
  | xI (xI (xI (xI (xI (xI (xO q)))))) => mark XX i::unpack_word q (S i)
  | xI (xI (xI (xI (xI (xI (xI q)))))) => mark YYYY i::unpack_word q (S i)
  | _ => []
  end.
Definition decode_word p := unpack_word p 0.
Fixpoint decode_ops (p:positive) : list op :=
  match p with
  | xO q => ov 0 :: decode_ops q
  | xI (xO q) => ov 2 :: decode_ops q
  | xI (xI (xO q)) => op1 1 :: decode_ops q
  | xI (xI (xI (xO q))) => op1 0 :: decode_ops q
  | xI (xI (xI (xI (xO q)))) => ov 1 :: decode_ops q
  | xI (xI (xI (xI (xI (xO q))))) => oz :: decode_ops q
  | xI (xI (xI (xI (xI (xI (xO q)))))) => ov 3 :: decode_ops q
  | xI (xI (xI (xI (xI (xI (xI q)))))) => ow :: decode_ops q
  | _ => []
  end.

Record row := Row { row_plan:plan; count:nat; dest:positive }.
Definition direct s g k w := Row (Plan (decode_ops s) None g) k w.
Definition jump s shifts which stop stride g w :=
  Row (Plan (decode_ops s) (Some (Recur shifts which stop stride)) g) 0 w.
Definition program_of (xs:list row) := map row_plan xs.

Fixpoint verify_words (m:mode) (w:list token) (xs:list row) (t:list token) : option nat :=
  match xs with
  | [] => if sameWord w t then Some 0 else None
  | a::xs =>
    let w' := decode_word (dest a) in
    if check_plan m (count a) w (row_plan a) w' then
      option_map (Nat.add (count a)) (verify_words m w' xs t)
    else None
  end.

Theorem verify_words_ok : forall m xs w t k, verify_words m w xs t=Some k ->
    checked m k w (program_of xs) t.
Proof.
  intros m xs. induction xs as [|a xs IH]; intros w t k H.
  - cbn [verify_words] in H. destruct (sameWord w t) eqn:E0; [|discriminate].
    apply sameWord_ok in E0. subst t. injection H as <-. constructor.
  - cbn [verify_words] in H.
    destruct (check_plan m (count a) w (row_plan a) (decode_word (dest a)))
      eqn:E0; [|discriminate].
    destruct (verify_words m (decode_word (dest a)) xs t) as [j|] eqn:J;
      [|discriminate].
    injection H as <-. eapply checked_cons; [exact E0|apply IH,J].
Qed.
