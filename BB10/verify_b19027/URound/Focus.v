(** A suffix can expose a new seed after old registers lose their
    influence. The coefficient proof works at any modulus with any
    common center for the powers strictly after the pivotal one. *)
From URound Require Export Redraw.
Set Default Goal Selector "!".
Open Scope Z_scope.
Local Opaque Nat.iter f big pulse Nat.pow evalR factorM Q0.

Record history (u:schedule) E F : Prop := History {
 hist_ext:extension (upto E) (table E) (upto F) (table F);
 hist_order:healthy F;
 hist_stamp:forall i,(upto E<=i<upto F)%N -> stamped u (table F) i
}.
Arguments hist_ext {_ _ _} _.
Arguments hist_order {_ _ _} _.
Arguments hist_stamp {_ _ _} _ _ _.
Lemma progress_history m u E F : progress m u E F -> history u E F.
Proof.
 intros P. constructor; [exact (ex_table (prog_later P))|exact (prog_health P)|exact (prog_stamps P)].
Qed.
Lemma combine_history u E F i z G :
 history u E F -> history u (mark_env F i z) G -> history u E G.
Proof.
 intros [X A W] [Y B V]. cbn [mark_env upto table] in Y,V.
 constructor;[eapply ext_trans;eauto|exact B|].
 intros j D. destruct (N.lt_ge_cases j (upto F)) as [L|L].
 - destruct (W j ltac:(lia)) as (k & v & S0 & T & J).
   exists k,v. rewrite (ext_eq Y j ltac:(lia)),(ext_eq Y (N.succ j) ltac:(lia)).
   split;[exact S0|]. split;[exact T|]. eapply wanted_same;[exact (ext_eq Y)|lia|exact J].
 - apply V;lia.
Qed.

Definition centered E k H c :=
 forall i,(k<i<=upto E)%N -> (H | weight (table E) i-c).
Definition focused E k :=
 forall H c, centered E k H c ->
   exists y,cond E H y /\ y O=c-Q0 /\ y (S O)=weight (table E) k-c.
Definition depth_to (k n:N) := N.to_nat (k-n).
Definition width k n := (2+depth_to k n)%nat.
Definition arguments E k n (z:args) c :=
 prepend (c-Q0) (prepend (weight (table E) k-c)
  (fun j=>if (j<?depth_to k n)%nat then weight (table E) (k-N.of_nat j)%N-Q0
           else z (j-depth_to k n)%nat)).
Lemma arguments_old E k n z c j :
 arguments E k n z c (width k n+j)%nat=z j.
Proof.
 unfold arguments,width. cbn [Nat.add prepend].
 rewrite (proj2 (Nat.ltb_ge (depth_to k n+j) (depth_to k n)) ltac:(lia)). replace (depth_to k n+j-depth_to k n)%nat with j by lia.
 reflexivity.
Qed.
Lemma arguments_prior E k n z c i : (n<i<k)%N ->
 arguments E k n z c (width k i)= weight (table E) i-Q0.
Proof.
 intros A. unfold arguments,width. cbn [Nat.add prepend].
 destruct (Nat.ltb_spec (depth_to k i) (depth_to k n)) as [B|B].
 - replace (k-N.of_nat (depth_to k i))%N with i by (unfold depth_to;lia). reflexivity.
 - unfold depth_to in B;lia.
Qed.
Lemma supplied_center m i x H y c :
 raw_row m i=[factorM] -> y O=c-Q0 -> (H|x-c) -> expressed m i x H y.
Proof.
 intros A B [z C]. unfold expressed. rewrite A. cbn [dot]. rewrite B.
 assert (U:precision_of m=prim /\ residue_of m=Q0).
 { destruct m;[split;reflexivity|split;reflexivity|split;reflexivity|discriminate A]. }
 rewrite (proj1 U),(proj2 U).
 change (H*factorM|factorM*(x-Q0)-(factorM*(c-Q0)+0)).
 exists z. replace x with (c+z*H) by lia. ring.
Qed.
Lemma focus_ok u F k z E :
 progress (focus k) u (mark_env F (width k (upto F)) z) E ->
 focused E k.
Proof.
 intros P H c C.
 exists (arguments E k (upto F) z c). split;[|split;reflexivity].
 apply (prog_inputs P).
 - intro j. apply arguments_old.
 - intros i D. cbn [mark_env upto] in D.
   unfold supplied. destruct (N.lt_trichotomy i k) as [L|[L|L]].
   + unfold expressed,raw_row. cbn [precision_of residue_of]. rewrite (proj2 (N.compare_lt_iff _ _) L).
     rewrite basis_dot. change (2+N.to_nat (k-i))%nat with (width k i). rewrite (arguments_prior E k (upto F) z c i ltac:(lia)).
     rewrite Z.sub_diag. apply fits_zero.
   + subst i. unfold expressed,raw_row. cbn [precision_of residue_of]. rewrite N.compare_refl.
     cbn [dot]. change (fits H prim
       (factorM*(weight (table E) k-Q0)-(factorM*(c-Q0)+(factorM*(weight (table E) k-c)+0)))).
     replace (factorM*(weight (table E) k-Q0)-(factorM*(c-Q0)+(factorM*(weight (table E) k-c)+0)))
       with 0 by ring. apply fits_zero.
   + eapply supplied_center with (c:=c);[|reflexivity|apply C;lia].
     unfold raw_row. rewrite (proj2 (N.compare_gt_iff _ _) L). reflexivity.
Qed.

Definition follow_focus u b ps cut k :=
 match replay dormant u b (firstn cut ps) with
 | Some t=>replay (focus k) u (activate (width k (rank t)) t) (skipn cut ps)
 | None=>None end.
Theorem follow_focus_ok u b ps cut k a E c :
 raw_class -> realizes E b c -> follow_focus u b ps cut k=Some a ->
 exists F d,history u E F /\ executes ps c d /\ realizes F a d /\ focused F k.
Proof.
 intros M R. unfold follow_focus.
 destruct (replay _ _ _ _) as [t|] eqn:L;[|discriminate].
 intros T. destruct (replay_ok _ _ _ _ _ L E c M R) as (G & e & P & X & W).
 destruct (activate_ok _ _ _ (width k (rank t)) W) as [z U].
 destruct (replay_ok _ _ _ _ _ T _ _ M U) as (F & d & Y & Z0 & V).
 exists F,d. split.
 - eapply combine_history; [exact (progress_history _ _ _ _ P)|exact (progress_history _ _ _ _ Y)].
 - split;[rewrite <-(firstn_skipn cut ps);eapply executes_cat;eauto|].
   split;[exact V|]. rewrite <-(proj1 (proj2 W)) in Y. eapply focus_ok;eauto.
Qed.
Print Assumptions follow_focus_ok.
