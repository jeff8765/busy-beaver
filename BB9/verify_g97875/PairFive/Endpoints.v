(** The four distinct boundary words in the certified tape itinerary. *)
From PairFive Require Export Passage.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition word_entry := decode_word (0x94921292929)%positive.
Definition word64 := decode_word (0x12b840b)%positive.
Definition word75 := decode_word (0x2574900b)%positive.
Definition word_end := decode_word (0x4ae912940b)%positive.

Lemma start_word : view word_entry [] = commonLeft.
Proof. vm_compute. reflexivity. Qed.
Lemma end_word : forall ns, exists powers, view word_end ns = last_word powers.
Proof. apply final_link. vm_compute. reflexivity. Qed.
