(** Recover the copy count from the indicated register. At its endpoint
    the a priori affine bounds may cancel, so use the proved exact stop
    value for that register. *)
From PairRound Require Export Amounts.
Set Default Goal Selector "!".
Open Scope Z_scope.

Lemma lookup_count E ts xs i t : tally E ts xs -> nth_error ts i=Some t ->
 exists x, nth_error xs i=Some x /\ measured E t x.
Proof.
 intros D. revert i. induction D;intros [|i];cbn [nth_error]; try discriminate.
 - intros H0;inversion H0;subst. exists y;auto.
 - apply IHD.
Qed.
Definition quotient ts (r:recurrence) : option scalar :=
 match nth_error ts (which r) with
 | Some (Item false t)=>
   match divideC (stride r) (plusC t (-stop r)) with
   | Some q=>if geqC q 2 then Some q else None
   | None=>None end
 | _=>None end.
Definition limit (r:recurrence) q := stop r+Z.of_nat q*stride r.
Definition fixed (i:option nat) r q (xs:list Z) :=
 match i with
 | None=>True
 | Some j=>nth_error xs j=Some (limit r q) end.
Lemma quotient_ok E ts xs r t :
 healthy E -> tally E ts xs -> quotient ts r=Some t ->
 exists q, natural E t q /\ (2<=q)%nat /\ fixed (Some (which r)) r q xs.
Proof.
 intros A D. unfold quotient.
 destruct (nth_error ts (which r)) as [[[] v]|] eqn:B;try discriminate.
 destruct (divideC _ _) as [w|] eqn:L;[|discriminate].
 destruct (geqC _ _) eqn:C;[|discriminate].
 intros J;inversion J;subst t.
 destruct (lookup_count _ _ _ _ _ D B) as (x & H & U).
 change (represents E v x) in U.
 destruct (divide_ok _ _ _ _ _ (plus_ok _ _ _ (-stop r) A U) L)
     as (_ & y & V & W).
 pose proof (geq_ok _ _ _ _ A W C) as G.
 destruct (natural_ok _ _ _ _ A W C ltac:(lia)) as (q & P & T).
 exists q. split;[exact T|]. split;[lia|]. cbn [fixed]. rewrite H.
 f_equal. unfold limit. rewrite P;nia.
Qed.
Definition rest i :=
 match i with Some (S j)=>Some j | _=>None end.
Lemma fixed_rest i r q x xs : fixed i r q (x::xs) -> fixed (rest i) r q xs.
Proof. destruct i as [[|i]|];cbn [fixed rest nth_error];auto. Qed.
Definition selected i :=
 match i with Some O=>true | _=>false end.
Lemma fixed_first i r q x xs : fixed i r q (x::xs) ->
 selected i=true -> x=limit r q.
Proof.
 destruct i as [[|i]|];cbn [fixed selected nth_error];intros;congruence.
Qed.
Definition adjust_one i r q t d :=
 if selected i then
   if d=? -stride r then Some (exact_count (lit (stop r))) else None
 else Some (multiple t q d).
Lemma adjust_one_ok E i r t x xs n q d v :
 healthy E -> measured E t x -> fixed i r n (x::xs) -> natural E q n ->
 adjust_one i r q t d=Some v -> measured E v (x+Z.of_nat n*d).
Proof.
 intros A D B J. unfold adjust_one. destruct (selected i) eqn:C.
 - destruct (Z.eqb_spec d (-stride r)) as [->|];[|discriminate].
   intros H;inversion H;subst v.
   rewrite (fixed_first _ _ _ _ _ B C).
   change (limit r n + Z.of_nat n * -stride r=stop r). unfold limit;ring.
 - intros H;inversion H;subst v. eapply multiple_ok;eauto.
Qed.
Fixpoint adjust_all i r q ts ds :=
 match ts,ds with
 | [],[]=>Some []
 | t::us,d::ds=>
    match adjust_one i r q t d,adjust_all (rest i) r q us ds with
    | Some v,Some vs=>Some (v::vs)
    | _,_=>None end
 | _,_=>None end.
Lemma adjust_all_ok E i r n q ts xs ds vs :
 healthy E -> tally E ts xs -> fixed i r n xs -> natural E q n ->
 adjust_all i r q ts ds=Some vs ->
 exists ys,tally E vs ys /\ adjusted n ds xs ys.
Proof.
 intros A D. revert i ds vs. induction D as [|t x ts xs U V IH];
   intros i [|d ds] vs B J; cbn [adjust_all]; try discriminate.
 - intros H;inversion H;subst. exists (@nil Z);split;constructor.
 - destruct (adjust_one _ _ _ _ _) as [z|] eqn:C;[|discriminate].
   destruct (adjust_all _ _ _ _ _) as [zs|] eqn:L;[|discriminate].
   intros H;inversion H;subst vs.
   destruct (IH _ _ _ (fixed_rest _ _ _ _ _ B) J L) as (ys & R & S0).
   exists (x+Z.of_nat n*d::ys). split.
   + constructor;[eapply adjust_one_ok;eauto|exact R].
   + constructor;exact S0.
Qed.

Definition final_head r q h d :=
 if Nat.eqb (which r) 0 then
   if d=? -stride r then Some (lit (stop r)) else None
 else Some (addC h (mulC d q)).
Lemma final_head_ok E r q n t h xs d v :
 healthy E -> natural E t h -> fixed (Some (which r)) r n (Z.of_nat h::xs) ->
 natural E q n -> final_head r q t d=Some v ->
 represents E v (Z.of_nat h+Z.of_nat n*d).
Proof.
 intros A D B J. unfold final_head. destruct (Nat.eqb_spec (which r) O) as [C|C].
 - destruct (Z.eqb_spec d (-stride r)) as [->|];[|discriminate].
   intros H;inversion H;subst v. rewrite C in B.
   rewrite (fixed_first _ _ _ _ _ B eq_refl). cbn [represents]. unfold limit;ring.
 - intros H;inversion H;subst v. rewrite Z.mul_comm. apply add_ok;auto using mul_ok.
Qed.
Print Assumptions adjust_all_ok.
