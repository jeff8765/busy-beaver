(** Start recording derivatives close to the decisive power.
    Every live register first receives its own independent direction.
    If any such direction reaches the boundary the endpoint check
    will reject the passage. *)
From PairRound Require Export Execute.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque factorM unitB Q0.

Definition redraw i t :=
 match t with lit c=>lit c | high c s p _=>high c s p (basis_row i) end.
Definition difference t x :=
 match t with lit _=>0%Z | high c _ _ _=>(x-c)%Z end.
Definition pinned E F i d :=
 upto F=upto E /\ table F=table E /\ forall H y, cond F H y -> y i=d.
Lemma redraw_ok E F i t x :
 represents E t x -> pinned E F i (difference t x) -> represents F (redraw i t) x.
Proof.
 destruct t as [c|c s p r];[auto|]. intros (A & B & _) (C & D & U).
 split;[rewrite C,D;exact A|]. split;[exact B|].
 intros H y L. rewrite basis_dot,(U H y L). cbn [difference].
 rewrite Z.sub_diag. apply fits_zero.
Qed.
Definition replace_marker i a :=
 match a with absent=>absent | live t n=>live (redraw i t) n end.
Lemma marker_pin E a b : expresses E a b ->
 exists d,forall F i,pinned E F i d -> expresses F (replace_marker i a) b.
Proof.
 destruct a as [|t n], b as [|j k]; cbn [expresses];intros H;try contradiction.
 - exists 0%Z. intros;exact I.
 - destruct H as [H ->]. exists (difference t (Z.of_nat j)).
   intros F i D. split;[eapply redraw_ok;eauto|reflexivity].
Qed.
Definition replace_item i a := Item (loose a) (redraw i (norm a)).
Lemma item_pin E a x : measured E a x ->
 exists d,forall F i,pinned E F i d -> measured F (replace_item i a) x.
Proof.
 unfold measured,replace_item. cbn [loose norm]. destruct (loose a).
 - intros (z & A & B). exists (difference (norm a) z).
   intros F i D. exists z. split;[eapply redraw_ok;eauto|exact B].
 - intro A. exists (difference (norm a) x). intros F i D. eapply redraw_ok;eauto.
Qed.

Definition prepend (d:Z) (u:args) : args := fun i=>match i with 0=>d | S n=>u n end.
Definition fixed_from E F i (z:args) := forall j,pinned E F (i+j) (z j).
Lemma fixed_first_arg E F i z : fixed_from E F i z -> pinned E F i (z 0).
Proof. intro U. specialize (U 0). now rewrite Nat.add_0_r in U. Qed.
Lemma fixed_next E F i z : fixed_from E F i z -> fixed_from E F (S i) (tail z).
Proof. intros U j. unfold tail. replace (S i+j) with (i+S j) by lia. apply U. Qed.
Fixpoint replace_items i ts :=
 match ts with
 | []=>[]
 | a::t=>replace_item i a::replace_items (S i) t end.
Lemma items_pin E ts xs : tally E ts xs ->
 exists z,forall F i,fixed_from E F i z -> tally F (replace_items i ts) xs.
Proof.
 intro D. induction D as [|a x ts xs A B IH].
 - exists (fun _ : nat=>0%Z). intros;constructor.
 - destruct (item_pin _ _ _ A) as [d H]. destruct IH as [z G].
   exists (prepend d z). intros F i U. constructor.
   + apply H. exact (fixed_first_arg _ _ _ _ U).
   + apply G. exact (fixed_next _ _ _ _ U).
Qed.

Definition replace_store i s :=
 Store (redraw i (heightC s)) (flagC s) (redraw (S i) (levelC s)) (credit s)
  (replace_marker (S (S i)) (front s)) (replace_marker (S (S (S i))) (back s)).
Definition activate i b :=
 Bank (rank b) (replace_store i (slots b)) (replace_items (S (S (S (S i)))) (fields b)).
Definition mark_env E i (z:args) :=
 Env (upto E) (table E) (fun _ y=>forall j,y (i+j)=z j).
Lemma mark_env_ok E i z : fixed_from E (mark_env E i z) i z.
Proof. intros j. split;[reflexivity|]. split;[reflexivity|]. intros H y A;apply A. Qed.
Lemma activate_ok E b c i : realizes E b c ->
 exists z, realizes (mark_env E i z) (activate i b) c.
Proof.
 intros (A & B & (D & U & V & f & g & X & Y & L) & C & R).
 destruct (items_pin _ _ _ C) as [v W].
 destruct (marker_pin _ _ _ X) as [a P]. destruct (marker_pin _ _ _ Y) as [d T].
 set (z:=prepend (difference (heightC (slots b)) (Z.of_nat (remH (counters c))))
   (prepend (difference (levelC (slots b)) (Z.of_nat (vlevel (flag (counters c)) (vec (counters c)))))
    (prepend a (prepend d v)))).
 exists z. pose proof (mark_env_ok E i z) as I0.
 pose proof (fixed_next _ _ _ _ I0) as I1.
 pose proof (fixed_next _ _ _ _ I1) as I2.
 pose proof (fixed_next _ _ _ _ I2) as I3.
 pose proof (fixed_next _ _ _ _ I3) as I4.
 split;[exact A|]. split;[exact B|]. split.
 - split;[exact (redraw_ok _ _ _ _ _ D (fixed_first_arg _ _ _ _ I0))|].
   split;[exact U|].
   split;[exact (redraw_ok _ _ _ _ _ V (fixed_first_arg _ _ _ _ I1))|].
   exists f,g. split;[exact (P _ _ (fixed_first_arg _ _ _ _ I2))|].
   split;[exact (T _ _ (fixed_first_arg _ _ _ _ I3))|exact L].
 - split;[exact (W _ _ I4)|exact R].
Qed.
Print Assumptions activate_ok.
