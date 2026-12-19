(** The counter interpreter for a checked word script. Each success
    produces an actual execution, retaining the ordered power ledger
    and all requested comparison and congruence facts. *)
From PairRound Require Export Direct Batch.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque Nat.iter f big pulse Nat.pow evalR factorM Q0.

Record bank := Bank { rank:N; slots:store; fields:list item }.
Definition realizes E b c :=
 healthy E /\ upto E=rank b /\ sound E (slots b) (counters c) /\
 tally E (fields b) (amounts c) /\ safe (amounts c).

Definition complete n s g ts :=
 match Amounts.align g ts with
 | Some vs=>if ample vs then Some (Bank n s vs) else None
 | None=>None end.
Lemma complete_ok E n s g ts d xs b :
 healthy E -> upto E=n -> sound E s d -> tally E ts xs ->
 complete n s g ts=Some b ->
 exists ys,aligned g xs ys /\ safe ys /\ realizes E b (Reg d ys).
Proof.
 intros A B S0 D. unfold complete.
 destruct (Amounts.align _ _) as [vs|] eqn:L;[|discriminate].
 destruct (ample _) eqn:C;[|discriminate].
 intros R;inversion R;subst b. destruct (align_ok _ _ _ _ _ A D L) as (ys & V & W).
 pose proof (ample_ok _ _ _ A V C) as G.
 exists ys. split;[exact W|]. split;[exact G|].
 unfold realizes. cbn [rank slots fields counters amounts]. repeat (split;[assumption|]);assumption.
Qed.

Definition stepC m u b p :=
 let n:=rank b in let s:=slots b in let ts:=fields b in
 match recur p with
 | None=>match Direct.direct m u n s [] (script p) with
   | Some (k,t)=>complete k t (joins p) ts
   | None=>None end
 | Some r=>
   match quotient (exact_count (heightC s)::ts) r with
   | Some q=>
     match copies m u n s r q (script p),
           adjust_all (rest (Some (which r))) r q ts (shifts r) with
     | Some (k,t),Some vs=>if ample vs then complete k t (joins p) vs else None
     | _,_=>None end
   | None=>None end
 end.

Lemma stepC_ok m u E b c p a :
 raw_class -> realizes E b c -> stepC m u b p=Some a ->
 exists F d,progress m u E F /\ applied p c d /\ realizes F a d.
Proof.
 destruct b as [n s ts],c as [k xs]. intros M (A & B & S0 & D & L).
 unfold stepC. cbn [rank slots fields counters amounts] in *. subst n.
 destruct (recur p) as [r|] eqn:C.
 - destruct (quotient _ _) as [q|] eqn:Q; [|discriminate].
   destruct (copies _ _ _ _ _ _ _) as [[l t]|] eqn:J;[|discriminate].
   destruct (adjust_all _ _ _ _ _) as [vs|] eqn:K;[|discriminate].
   destruct (ample vs) eqn:G;[|discriminate]. intros H.
   assert (D0:tally E (exact_count (heightC s)::ts) (Z.of_nat (remH k)::xs)).
   { constructor;[exact (proj1 S0)|exact D]. }
   destruct (quotient_ok _ _ _ _ _ A D0 Q) as (e & T & N0 & R).
   destruct (adjust_all_ok _ _ _ _ _ _ _ _ _ A D (fixed_rest _ _ _ _ _ R) T K)
       as (ys & V & W).
   destruct (copies_ok _ _ _ _ _ _ _ _ _ _ _ _ M A S0 T ltac:(lia) R J)
       as (F & d & P & Y & Z0 & S1).
   destruct (complete_ok _ _ _ _ _ _ _ _ (prog_health P) Y S1
          (tally_later _ _ _ _ (prog_later P) V) H) as (us & D1 & L1 & S2).
   exists F,(Reg d us). split;[exact P|]. split;[|exact S2].
   exact (applied_many _ _ _ _ _ _ _ _ C Z0 W D1 L (ample_ok _ _ _ A V G) L1).
 - destruct (Direct.direct _ _ _ _ _ _) as [[l t]|] eqn:J;[|discriminate].
   intros H. destruct (direct_ok _ _ _ _ _ _ _ _ _ M A S0 J)
         as (F & d & P & Y & Z0 & S1).
   destruct (complete_ok _ _ _ _ _ _ _ _ (prog_health P) Y S1
          (tally_later _ _ _ _ (prog_later P) D) H) as (us & D1 & L1 & S2).
   exists F,(Reg d us). split;[exact P|]. split;[|exact S2].
   exact (applied_once _ _ _ _ _ C Z0 D1 L L1).
Qed.

Fixpoint replay m u b ps :=
 match ps with
 | []=>Some b
 | p::ps=>match stepC m u b p with Some a=>replay m u a ps | None=>None end
 end.
Definition passage m u b ps a :=
 forall E c,raw_class -> realizes E b c ->
 exists F d,progress m u E F /\ executes ps c d /\ realizes F a d.
Theorem replay_ok m u b ps a :
 replay m u b ps=Some a -> passage m u b ps a.
Proof.
 revert b. induction ps as [|p ps IH];intros b;cbn [replay].
 - intros H;inversion H;subst b. intros E c M R.
   exists E,c. split;[apply prog_refl;exact (proj1 R)|]. split;[constructor|assumption].
 - destruct (stepC _ _ _ _) as [t|] eqn:X;[|discriminate].
   intros H E c M R. destruct (stepC_ok _ _ _ _ _ _ _ M R X) as (F & d & P & U & D).
   destruct (IH t H F d M D) as (G & e & L & V & W).
   exists G,e. split;[eapply prog_trans;eauto|]. split;[eapply ex_cons;eauto|assumption].
Qed.
Theorem passage_join m u b ps a qs t :
 passage m u b ps a -> passage m u a qs t -> passage m u b (ps++qs) t.
Proof.
 intros X Y E c M R. destruct (X E c M R) as (F & d & P & U & D).
 destruct (Y F d M D) as (G & e & L & V & W).
 exists G,e. split;[eapply prog_trans;eauto|]. split;[eapply executes_cat;eauto|assumption].
Qed.
Print Assumptions replay_ok.
