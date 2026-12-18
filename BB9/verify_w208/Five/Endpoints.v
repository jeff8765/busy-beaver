(** The four distinct boundary words in the certified tape itinerary. *)
From Five Require Export Passage.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition word_entry := decode_word (10209693608233)%positive.
Definition word_three := decode_word (628396043)%positive.
Definition word_two := decode_word (9736203)%positive.
Definition word_end := decode_word (1499296931)%positive.

Lemma start_word : view word_entry [] = commonLeft.
Proof. vm_compute. reflexivity. Qed.
Lemma end_word : forall ns, exists powers, view word_end ns = last_word powers.
Proof. apply final_link. vm_compute. reflexivity. Qed.
