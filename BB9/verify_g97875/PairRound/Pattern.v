(** Decoder for a sequence of groups with two or more resets. It is
    used only to suggest parameters. The equality test at the end is
    the sole link to the actual script. *)
From PairRound Require Export Batches.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition op_dec (a b:op) : {a=b}+{a<>b}.
Proof. decide equality; apply Nat.eq_dec. Defined.

Record groups := Groups { earlier_groups:list nat; pen:nat; final:nat; pairs:nat }.
Definition expand (b:groups) := body (earlier_groups b) (pen b) (final b) (pairs b).
Fixpoint recognize (p:list op) n ns :=
 match p with
 | ov 2::ov 2::t=>recognize t (S n) ns
 | ov 1::oz::op1 1::op1 0::t=>recognize t 0 (n::ns)
 | []=>match ns with
       | k::i::r=>Some (Groups (rev r) i k n)
       | _=>None end
 | _=>None end.
Definition decode p :=
 match recognize p 0 [] with
 | Some c=>if list_eq_dec op_dec p (expand c) then Some c else None
 | None=>None end.
Lemma decode_ok p c : decode p=Some c -> p=expand c.
Proof.
 unfold decode. destruct (recognize p 0 []) as [b|];[|discriminate].
 destruct (list_eq_dec _ _ _);[congruence|discriminate].
Qed.
Print Assumptions decode_ok.
