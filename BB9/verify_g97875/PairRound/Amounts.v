(** A leading P may carry arbitrary independent excess. The marked
    lower bound is shifted throughout but never used as an exact count,
    as the limiting marker of a repetition, or in a deletion. *)
From PairReturn Require Export Join.
From PairRound Require Export Store.
Set Default Goal Selector "!".
Open Scope Z_scope.

Record item := Item { loose:bool; norm:scalar }.
Definition exact_count := Item false.
Definition least_count := Item true.
Definition measured E t x :=
 if loose t then exists y, represents E (norm t) y /\ y<=x
 else represents E (norm t) x.
Definition tally E := Forall2 (measured E).
Definition ample ts := forallb (fun t=>geqC (norm t) 0) ts.
Definition increment t d := Item (loose t) (plusC (norm t) d).
Definition multiple t q d := Item (loose t) (addC (norm t) (mulC d q)).

Lemma tally_later E F ts xs : later E F -> tally E ts xs -> tally F ts xs.
Proof.
 intros U D. induction D;[constructor|].
 constructor;[|assumption]. unfold measured in *. destruct (loose x).
 - destruct H as (z & A & B). exists z;split;[eapply rep_later;eauto|exact B].
 - eapply rep_later;eauto.
Qed.
Lemma ample_ok E ts xs : healthy E -> tally E ts xs -> ample ts=true -> safe xs.
Proof.
 intros A D. induction D; [constructor|]. unfold ample. cbn [forallb].
 rewrite andb_true_iff. intros [B C]. constructor;[|apply IHD;assumption].
 unfold measured in H. destruct (loose x).
 - destruct H as (z & U & V). pose proof (geq_ok _ _ _ _ A U B);lia.
 - exact (geq_ok _ _ _ _ A H B).
Qed.
Lemma increment_ok E t x d : healthy E -> measured E t x ->
 measured E (increment t d) (x+d).
Proof.
 intros A. unfold measured,increment. cbn [norm loose].
 destruct (loose t); [|apply plus_ok;assumption].
 intros (y & U & V). exists (y+d). split;[apply plus_ok;assumption|lia].
Qed.
Lemma multiple_ok E t x q n d : healthy E -> measured E t x -> natural E q n ->
 measured E (multiple t q d) (x+Z.of_nat n*d).
Proof.
 intros A B D. unfold measured,multiple in *. cbn [norm loose]. rewrite Z.mul_comm.
 destruct (loose t).
 - destruct B as (y & U & V). exists (y+d*Z.of_nat n).
   split;[apply add_ok;auto using mul_ok|lia].
 - apply add_ok;auto using mul_ok.
Qed.

Definition literal_item k := exact_count (lit (Z.of_nat k)).
Definition permits t k := negb (loose t) && equalC (norm t) (Z.of_nat k).
Lemma permits_ok E t x k : measured E t x -> permits t k=true -> x=Z.of_nat k.
Proof.
 unfold measured,permits. destruct (loose t); [discriminate|].
 cbn. intros U V; eapply equal_ok;eauto.
Qed.
Fixpoint align (g:list glue) ts : option (list item) :=
 match g,ts with
 | [],[]=>Some []
 | make k::g,_=>option_map (cons (literal_item k)) (align g ts)
 | kill k::g,t::ts=>if permits t k then align g ts else None
 | GWordAPI.shift d::g,t::ts=>option_map (cons (increment t d)) (align g ts)
 | _,_=>None end.
Lemma align_ok E g ts xs vs :
 healthy E -> tally E ts xs -> align g ts=Some vs ->
 exists ys,tally E vs ys /\ aligned g xs ys.
Proof.
 revert ts xs vs. induction g as [|a g IH];intros ts xs vs A D.
 - destruct D;[|discriminate]. intros H;inversion H;subst. exists (@nil Z);split;constructor.
 - destruct a as [k|k|d].
   + inversion D as [|x y ts0 ys0 H1 H2];subst;[discriminate|]. cbn [align].
     destruct (permits _ _) eqn:B;[|discriminate].
     intro J. destruct (IH _ _ _ A H2 J) as (ys & U & V).
     exists ys;split;[exact U|]. rewrite (permits_ok _ _ _ _ H1 B). constructor; exact V.
   + cbn [align]. destruct (align g ts) as [s|] eqn:B;[|discriminate].
     intros H;inversion H;subst vs. destruct (IH _ _ _ A D B) as (ys & U & V).
     exists (Z.of_nat k::ys). split;[constructor;[reflexivity|exact U]|constructor;exact V].
   + inversion D as [|x y ts0 ys0 H1 H2];subst;[discriminate|]. cbn [align].
     destruct (align _ _) as [s|] eqn:B;[|discriminate].
     intros H;inversion H;subst vs. destruct (IH _ _ _ A H2 B) as (ys & U & V).
     eexists. split;[constructor;[eapply increment_ok;[exact A|exact H1]|exact U]|].
     constructor;exact V.
Qed.
Print Assumptions align_ok.
