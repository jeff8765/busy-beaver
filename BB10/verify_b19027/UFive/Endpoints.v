(** Check both literal encodings. At the exit the second marker
    can denote any number of XX pairs. *)
From UFive Require Export Passage.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition word_entry := decode_word (0x94921292929)%positive.
Definition word140 := decode_word (0x94900b)%positive.
Definition word_end := decode_word (0x2572924a50b)%positive.
Definition prior := hole XZ 0 [].

Lemma start_word : view word_entry [] = commonLeft.
Proof. vm_compute. reflexivity. Qed.

Lemma after_mark k :
  rep (X++X) k ++ (xr 23 ++ P) = xr (2*k+23) ++ P.
Proof.
  induction k as [|k IH]; [reflexivity|].
  replace (2*S k+23) with (S (S (2*k+23))) by lia.
  change (X++X++(rep (X++X) k ++ (xr 23++P)) =
          X++X++(xr (2*k+23)++P)).
  rewrite IH. reflexivity.
Qed.
Lemma end_word : forall ns, exists w n, view word_end ns = last_word w n.
Proof.
  intro ns. set (v:=fun i=>Z.to_nat (nth i ns 0%Z)).
  exists (render v prior), (6+(2*v 1+23)).
  change (render v (prior ++ map bit ending ++
    map bit (xr 6) ++ mark XX 1 :: map bit (xr 23 ++ P)) =
    last_word (render v prior) (6+(2*v 1+23))).
  rewrite !w_render_cat,!w_render_literal.
  cbn [render expand unitBits]. rewrite w_render_literal,after_mark.
  reflexivity.
Qed.
Print Assumptions end_word.
