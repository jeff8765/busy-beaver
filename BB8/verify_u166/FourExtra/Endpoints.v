(** The terminal word has one arbitrary P-power. The certificate
    keeps fifteen P blocks explicit around the marker. *)
From FourExtra Require Export Passage.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition word_entry := decode_word (10209693608233)%positive.
Definition word_three := decode_word (628396043)%positive.
Definition word_two := decode_word (9736203)%positive.
Definition word_end := decode_word (0x1292944b)%positive.

Lemma start_word : view word_entry []=commonLeft.
Proof. vm_compute;reflexivity. Qed.

Definition stop_tokens :=
  map bit (rep P 15) ++ mark XZ 0 :: map bit ([true]++lockR).

Lemma end_word : forall ns, exists x, view word_end ns=exit211 x.
Proof.
  assert (K:sameWord (packWord word_end) (packWord stop_tokens)=true).
  { vm_compute. reflexivity. }
  apply sameWord_ok in K. intro ns. exists (15+Z.to_nat (nth 0 ns 0%Z)).
  unfold view,exit211,leftR.
  rewrite <- (packWord_ok _ word_end),K,packWord_ok.
  unfold stop_tokens. rewrite w_render_cat,w_render_literal.
  cbn [render expand unitBits]. rewrite w_render_literal,w_rep_add,!app_assoc.
  reflexivity.
Qed.
Print Assumptions end_word.
