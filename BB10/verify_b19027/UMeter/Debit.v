(** A compressed crossing of n markers costs at most 32n
    units. This deliberately charges every step on that crossing,
    even when the tape still carries a one behind the head. *)
From UMeter Require Export Fast.
From Coq Require Import List.
Import ListNotations.
Set Default Goal Selector "!".
Open Scope nat_scope.
Definition per s := (s+1)*32.
Definition within s (v:nat->nat) := forall i, v i<=s.
Lemma per_large s : 3<=per s.
Proof. unfold per;lia. Qed.
Ltac bill :=
 intros;repeat (first [solve [apply way_refl] |
   eapply pay;[first [eapply @step_left;reflexivity|eapply @step_right;reflexivity]|]]).
Lemma gxx l r : way 32 (l {{G}}> pr (X++X) r) (pl l (X++X) {{G}}> r).
Proof. bill. Qed.
Lemma g11 l r : way 32 (l {{G}}> pr (midBits CXX) r) (pl l (Y++Y) {{G}}> r).
Proof. bill. Qed.
Lemma cxx l r : way 32 (pl l (X++X) <{{C}} r) (l <{{C}} pr (midBits CXX) r).
Proof. bill. Qed.
Lemma xy l r : way 32 (pl l (X++Y) <{{B}} r) (pl l (Y++X) {{F}}> r).
Proof. bill. Qed.

Lemma many_right q a b (H:forall l r, way 32 (l {{q}}> pr a r) (pl l b {{q}}> r)) :
 forall n l r, way (n*32) (l {{q}}> pr (rep a n) r) (pl l (rep b n) {{q}}> r).
Proof.
 induction n as [|n IH];intros l r;[constructor|].
 cbn [rep]. rewrite pr_cat,pl_cat,Nat.mul_succ_l,Nat.add_comm.
 eapply join;[apply H|apply IH].
Qed.
Lemma many_left q a b (H:forall l r, way 32 (pl l a <{{q}} r) (l <{{q}} pr b r)) :
 forall n l r, way (n*32) (pl l (rep a n) <{{q}} r) (l <{{q}} pr (rep b n) r).
Proof.
 induction n as [|n IH];intros l r;[constructor|].
 cbn [rep]. rewrite pr_cat,pl_cat,Nat.mul_succ_l.
 eapply join;[apply IH|apply H].
Qed.
Lemma enlarge s v i c d : within s v -> way (v i * 32) c d -> way (per s) c d.
Proof.
 intros H W. eapply way_more;[exact W|]. pose proof (H i). unfold per;lia.
Qed.
Lemma unit_price s v out l r q b c :
 ordinary l r q b=Some c ->
 way (per s) (tq q,(leftStack v l,tb b,rightStack v r out)) (readCursor v out c).
Proof.
 intros H. eapply way_more;[|apply per_large].
 destruct q,b;try discriminate;injection H as <-;
 apply single_hop,hop_step; (apply step_left || apply step_right);reflexivity.
Qed.
Lemma cross_price s v out c d : within s v -> cross c=Some d ->
 way (per s) (readCursor v out c) (readCursor v out d).
Proof.
 intros V. destruct c as [l r [] q];intro H.
 - destruct r as [|[b|k i] r]; [discriminate| |].
   + exact (unit_price s v out l r q b d H).
   + destruct q,k;try discriminate; injection H as <-.
     * eapply way_more;[exact (compact_goes_rep F _ _ compact_goes_XX (v i) _ _)|lia].
     * eapply way_more;[exact (compact_goes_rep F _ _ compact_goes_Bp (v i) _ _)|lia].
     * apply (enlarge s v i _ _ V). exact (many_right G _ _ gxx (v i) _ _).
     * apply (enlarge s v i _ _ V). exact (many_right G _ _ g11 (v i) _ _).
 - destruct l as [|[b|k i] l].
   + exact (unit_price s v out [] r q false d H).
   + exact (unit_price s v out l r q b d H).
   + destruct q,k;try discriminate; injection H as <-.
     * eapply way_more;[exact (compact_back_rep B _ _
         (compact_back_cat B _ _ _ _ compact_back_X compact_back_X) (v i) _ _)|lia].
     * eapply way_more;[exact (compact_back_rep B _ _ compact_back_P (v i) _ _)|lia].
     * apply (enlarge s v i _ _ V). exact (many_left C _ _ cxx (v i) _ _).
Qed.
Lemma walk_price s n v out c d : within s v -> walk n c=Some d ->
 way (n*per s) (readCursor v out c) (readCursor v out d).
Proof.
 revert c. induction n as [|n IH];intros c V H.
 - injection H as <-. constructor.
 - cbn [walk] in H. destruct (cross c) as [e|] eqn:J;[|discriminate].
   rewrite Nat.mul_succ_l,Nat.add_comm. eapply join;[apply cross_price; eassumption|apply IH;assumption].
Qed.
Print Assumptions walk_price.
