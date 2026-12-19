(** Recover precision lost by independent interval calculations.
    Equal pulse centers give correlated errors. The derivative is
    retained up to a chosen checkpoint and its content is measured
    before returning to the cheaper independent calculation. *)
From PairRound Require Export Range.
Set Default Goal Selector "!".
Open Scope Z_scope.
Local Transparent factorM.
Lemma nonzero_factor : factorM<>0.
Proof. unfold factorM;pose proof (amount_pos prim);lia. Qed.
Local Opaque unitB Q0 Z.pow.

Definition integral p (y:args) := forall i,(amount p|y i).
Definition ready_for E p :=
 forall c,congr prim c Q0 -> exists y,cond E (factorM*factorM) y /\
 y O=c-Q0 /\ integral p y.
Definition can_refresh E p := exists y,cond E (factorM*factorM) y /\ integral p y.
Lemma moving_ready u E F p :
 long5 -> progress moving u E F -> ready_for E p -> can_refresh F p.
Proof.
 intros M P H.
 destruct (common_horizon _ _ (beyond_entry _ _ _ O M
              (progress_history _ _ _ _ P) (Nat.le_0_l _))) as (c & D & C).
 destruct (H c D) as (y & A & B & L). exists y. split;[|exact L].
 eapply moving_input; eauto.
Qed.

Definition divisible a w := w mod a=?0.
Definition content t w :=
 match t with lit _=>true | high _ _ _ r=>forallb (divisible w) r end.
Definition precision_ok p q d :=
 contains prim q && contains (increase p d) (increase prim q).
Lemma weight_precision p q d :
 precision_ok p q d=true ->
 (factorM*amount q|factorM*factorM) /\ (factorM*amount q|amount d*amount p).
Proof.
 unfold precision_ok. rewrite andb_true_iff. intros [H X]. split.
 - apply (proj2 (Z.mul_divide_cancel_l _ _ factorM nonzero_factor)).
   apply precision_divides,H.
 - rewrite (Z.mul_comm (amount d)). change (amount prim*amount q|amount p*amount d).
   rewrite <-!precision_add. apply precision_divides,X.
Qed.
Lemma integral_dot p d y r :
 integral p y -> forallb (divisible (amount d)) r=true ->
 (amount d*amount p|dot r y).
Proof.
 revert y. induction r as [|x r IH];intros y H D;[apply Z.divide_0_r|].
 cbn [forallb dot] in *. rewrite andb_true_iff in D. destruct D as [X U].
 apply Z.divide_add_r.
 - unfold divisible in X. apply Z.eqb_eq in X.
   pose proof (amount_pos d). apply Z.mod_divide in X;[|lia].
   destruct X as [a ->]. destruct (H O) as [b ->]. exists (a*b);ring.
 - apply IH;[intro i;apply H|exact U].
Qed.
Record revival E p q d : Prop := Revival {
  revive_weights:precision_ok p q d=true;
  revive_basis:can_refresh E p
}.
Definition mute E := Env (upto E) (table E) quiet.
Definition raised E := Env (upto E) (table E) (fun H y=>cond E (H*factorM) y).
Definition retarget (keep:bool) E := Env (upto E) (table E) (if keep then cond (raised E) else quiet).
Section Update.
Variable keep:bool.
Definition revalue q t :=
 match t with lit c=>lit c | high c s _ r=>high c s q (if keep then r else []) end.
Lemma revalue_ok E p q d t x :
 revival E p q d -> represents E t x -> content t (amount d)=true ->
 represents (retarget keep E) (revalue q t) x.
Proof.
 intros [D [y [H J]]]. destruct t as [c|c s a r];[auto|].
 intros (B & _ & R) C. split;[exact B|].
 destruct (weight_precision _ _ _ D) as [V W].
 assert (Q:congr q x c).
 { unfold congr,fits. rewrite Z.mul_1_l.
   apply (proj1 (Z.mul_divide_cancel_l _ _ factorM nonzero_factor)).
   replace (factorM*(x-c)) with ((factorM*(x-c)-dot r y)+dot r y) by ring.
   apply Z.divide_add_r.
   - eapply Z.divide_trans;[exact V|]. exact (fits_factor _ _ _ (R _ _ H)).
   - eapply Z.divide_trans;[exact W|exact (integral_dot _ _ _ _ J C)]. }
 split;[exact Q|]. destruct keep;[|apply quiet_affine,Q].
 intros K z L. eapply Z.divide_trans;[|exact (fits_factor _ _ _ (R _ _ L))].
 unfold precision_ok in D. apply andb_true_iff in D. apply Z.mul_divide_mono_l,precision_divides,(proj1 D).
Qed.
Definition mcontent a w :=
 match a with absent=>true | live t _=>content t w end.
Definition re_marker q a :=
 match a with absent=>absent | live t n=>live (revalue q t) n end.
Lemma re_marker_ok E p q d a b :
 revival E p q d -> expresses E a b -> mcontent a (amount d)=true ->
 expresses (retarget keep E) (re_marker q a) b.
Proof.
 intros D. destruct a as [|t n], b as [|j k]; cbn [expresses mcontent re_marker];
 try contradiction;try tauto.
 intros [H J] B. split;[eapply revalue_ok;eauto|exact J].
Qed.
Definition re_item q a := Item (loose a) (revalue q (norm a)).
Lemma re_item_ok E p q d a x :
 revival E p q d -> measured E a x -> content (norm a) (amount d)=true ->
 measured (retarget keep E) (re_item q a) x.
Proof.
 intros D. unfold measured,re_item. cbn [loose norm].
 destruct (loose a); [|apply (revalue_ok _ _ _ _ _ _ D)].
 intros (z & A & B) H. exists z. split;[eapply revalue_ok;eauto|exact B].
Qed.
Lemma re_items_ok E p q d ts xs :
 revival E p q d -> tally E ts xs -> forallb (fun a=>content (norm a) (amount d)) ts=true ->
 tally (retarget keep E) (map (re_item q) ts) xs.
Proof.
 intros D H. induction H;[constructor|]. cbn [forallb]. rewrite andb_true_iff.
 intros [A B]. constructor;[eapply re_item_ok;eauto|now apply IHForall2].
Qed.

Definition re_store q s :=
 Store (revalue q (heightC s)) (flagC s) (revalue q (levelC s)) (credit s)
       (re_marker q (front s)) (re_marker q (back s)).
Definition re_bank q b := Bank (rank b) (re_store q (slots b)) (map (re_item q) (fields b)).
Definition refresh p q d b :=
 let w:=amount d in let s:=slots b in
 if precision_ok p q d && content (heightC s) w && content (levelC s) w &&
    mcontent (front s) w && mcontent (back s) w &&
    forallb (fun a=>content (norm a) w) (fields b)
 then Some (re_bank q b) else None.
Lemma refresh_ok E p q d b c a :
 can_refresh E p -> realizes E b c -> refresh p q d b=Some a ->
 realizes (retarget keep E) a c.
Proof.
 intros X (A & B & (H & U & V & f & g & I & J & K) & T & R).
 unfold refresh. cbn zeta. destruct (_ && _) eqn:D;[|discriminate].
 rewrite !andb_true_iff in D. destruct D as [[[[[D L] N0] M] Y] P].
 pose proof (Revival E p q d D X) as Z0.
 intros W;inversion W;subst a. split;[exact A|]. split;[exact B|]. split.
 - split;[exact (revalue_ok _ _ _ _ _ _ Z0 H L)|]. split;[exact U|].
   split;[exact (revalue_ok _ _ _ _ _ _ Z0 V N0)|].
   exists f,g. split;[exact (re_marker_ok _ _ _ _ _ _ Z0 I M)|].
   split;[exact (re_marker_ok _ _ _ _ _ _ Z0 J Y)|exact K].
 - split;[exact (re_items_ok _ _ _ _ _ _ Z0 T P)|exact R].
Qed.

End Update.
Lemma cat_muted u E F G : history u E F -> history u (mute F) G -> history u E G.
Proof.
 intros A [X Y Z0]. apply (combine_history _ _ _ O (fun _=>0) _ A). constructor;assumption.
Qed.
Print Assumptions refresh_ok.
