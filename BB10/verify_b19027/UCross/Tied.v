(** At plan 11627 two large counters stop simultaneously. Recover the
    equality 2 z - 5 x = 34 by working backwards through 112 plans.
    A factor of 50 makes all intermediate pullbacks integral. *)
From URepair Require Import Paint Back.
From URound Require Import Amounts Jump Calc Store Execute Context.
Set Default Goal Selector "!".
Open Scope Z_scope.
Definition tie_side : Back.form := ([0;0;0;-250;0;0;100;0],-1700).
Definition test12 vs :=
 match nth_error vs 3 with
 | Some (Item false (Calc.lit x))=>x =? 12
 | _=>false end.
Fixpoint write47 (i:nat) (vs:list item) :=
 match vs with
 | []=>[]
 | t::us=> match i with O=>exact_count (lit 47)::us | S j=>t::write47 j us end
 end.
Lemma tied_value xs : apply_form tie_side xs =
   100*nth 6 xs 0-250*nth 3 xs 0-1700.
Proof.
 destruct xs as [|a [|b [|c [|d [|e [|f [|g [|h xs]]]]]]]];
   unfold apply_form,tie_side;cbn [fst snd linear nth hd tl];try rewrite linear_empty;ring.
Qed.

Lemma test12_ok E vs xs : tally E vs xs -> test12 vs=true -> nth 3 xs 0=12.
Proof.
 intro H. unfold test12. destruct (nth_error vs 3) as [[[|][n|m w p r]]|] eqn:K;try discriminate.
 intro A. apply Z.eqb_eq in A. subst n.
 destruct (lookup_count _ _ _ _ _ H K) as (x & B & C).
 rewrite (nth_error_nth _ _ _ B). exact C.
Qed.
Lemma write47_ok E vs xs i : tally E vs xs -> nth i xs 0=47 -> tally E (write47 i vs) xs.
Proof.
 intro H. revert i. induction H as [|v x vs xs H D IH];intros [|i] A;
  cbn [nth] in A;try discriminate.
 - subst x. constructor;[reflexivity|exact D].
 - constructor;[exact H|apply IH,A].
Qed.
Lemma equal_after E vs xs ys ds q :
 apply_form tie_side xs=0 -> adjusted q ds xs ys ->
 Back.linear (fst tie_side) ds=0 -> tally E vs ys -> test12 vs=true ->
 tally E (write47 6 vs) ys.
Proof.
 intros H A L T N. apply write47_ok;[exact T|].
 assert (B:apply_form tie_side ys=0).
 { unfold apply_form in *. rewrite (copies_linear _ _ _ _ _ A),L. lia. }
 rewrite tied_value in B. pose proof (test12_ok _ _ _ T N). lia.
Qed.

Lemma tail_run n ps a b : executes ps a b -> exists d,executes (skipn n ps) d b.
Proof.
 revert ps a. induction n as [|n IH];intros ps a H.
 - exists a. exact H.
 - inversion H;subst;[exists b;constructor|]. eapply IH;eassumption.
Qed.
Definition linked_tie ps :=
 match pullback (skipn 11515 ps) tie_side with
 | Some (cs,d)=>forallb (Z.eqb 0) cs && (d =? 0)
 | _=>false end.
Lemma vanishing cs : forallb (Z.eqb 0) cs=true ->
 forall xs, Back.linear cs xs=0.
Proof.
 induction cs as [|a cs IH]; cbn [forallb].
 - intros H xs. apply linear_empty.
 - rewrite andb_true_iff,Z.eqb_eq. intros [<- L] [|x xs];[reflexivity|].
   cbn [Back.linear hd tl]. rewrite (IH L). ring.
Qed.
Lemma linked_tie_ok ps a b : executes ps a b -> linked_tie ps=true ->
 apply_form tie_side (amounts b)=0.
Proof.
 intros E. unfold linked_tie. destruct (tail_run 11515 _ _ _ E) as [d J].
 destruct (pullback _ _) as [[cs c]|] eqn:R;try discriminate.
 rewrite Bool.andb_true_iff,Z.eqb_eq. intros [H ->].
 rewrite <-(pullback_ok _ _ _ _ _ J R).
 unfold apply_form. cbn [fst snd]. rewrite (vanishing _ H). ring.
Qed.
Definition tie_step m u b p :=
 let n:=rank b in let s:=Execute.slots b in let ts:=fields b in
 match recur p with
 | None=>None
 | Some r=>
   match quotient (exact_count (heightC s)::ts) r with
   | Some q=>
     match copies m u n s r q (script p),
           adjust_all (rest (Some (which r))) r q ts (shifts r) with
     | Some (k,t),Some vs=>if (Back.linear (fst tie_side) (shifts r) =? 0) && test12 vs &&
        ample (write47 6 vs) then complete k t (joins p) (write47 6 vs) else None
     | _,_=>None end
   | None=>None end
 end.

Lemma tie_step_ok m u E b c p a :
 raw_class -> realizes E b c -> apply_form tie_side (amounts c)=0 -> tie_step m u b p=Some a ->
 exists F d,Context.progress m u E F /\ applied p c d /\ realizes F a d.
Proof.
 destruct b as [n s ts],c as [k xs]. intros M (A & B & S0 & D & L) TE.
 unfold tie_step. cbn [rank Execute.slots fields counters amounts] in *. subst n.
 destruct (recur p) as [r|] eqn:C;[|discriminate].
 - destruct (quotient _ _) as [q|] eqn:Q; [|discriminate].
   destruct (copies _ _ _ _ _ _ _) as [[l t]|] eqn:J;[|discriminate].
   destruct (adjust_all _ _ _ _ _) as [vs|] eqn:K;[|discriminate].
   destruct (_ && _ && _) eqn:G;[|discriminate]. intros H.
   rewrite !Bool.andb_true_iff,Z.eqb_eq in G.
   destruct G as [[G1 G2] G].
   assert (D0:tally E (exact_count (heightC s)::ts) (Z.of_nat (remH k)::xs)).
   { constructor;[exact (proj1 S0)|exact D]. }
   destruct (quotient_ok _ _ _ _ _ A D0 Q) as (e & T & N0 & R).
   destruct (adjust_all_ok _ _ _ _ _ _ _ _ _ A D (fixed_rest _ _ _ _ _ R) T K)
       as (ys & V0 & W).
   pose proof (equal_after _ _ _ _ _ _ TE W G1 V0 G2) as V.
   destruct (copies_ok _ _ _ _ _ _ _ _ _ _ _ _ M A S0 T ltac:(lia) R J)
       as (F & d & P & Y & Z0 & S1).
   destruct (complete_ok _ _ _ _ _ _ _ _ (prog_health P) Y S1
          (tally_later _ _ _ _ (prog_later P) V) H) as (us & D1 & L1 & S2).
   exists F,(Reg d us). split;[exact P|]. split;[|exact S2].
   exact (applied_many _ _ _ _ _ _ _ _ C Z0 W D1 L (ample_ok _ _ _ A V G) L1).
Qed.
Print Assumptions tie_step_ok.
