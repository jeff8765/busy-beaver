(** Small abstract register file. The actual vector remains a parameter
    throughout the calculation. *)
From PairRound Require Export Context.
Set Default Goal Selector "!".
Open Scope Z_scope.
Local Opaque Nat.iter f big pulse Nat.pow evalR factorM Q0.

Lemma nat_odd_Z n : Z.odd (Z.of_nat n)=Nat.odd n.
Proof.
 apply Bool.eq_true_iff_eq. rewrite Z.odd_spec,Nat.odd_spec.
 split; intros [k H].
 - exists (Z.to_nat k). lia.
 - exists (Z.of_nat k). lia.
Qed.
Definition parity t :=
 match t with lit c | high c _ _ _=>Z.odd c end.
Definition reliable t :=
 match t with lit _=>true | high _ _ p _=>(0<?bits p)%N end.
Lemma parity_ok E t h : natural E t h -> reliable t=true -> Nat.odd h=parity t.
Proof.
 intros A D. rewrite <-nat_odd_Z. apply (odd_ok E t _ _ A).
 destruct t; cbn [oddC reliable parity] in *; rewrite Bool.eqb_reflx; auto.
 rewrite D;reflexivity.
Qed.
Lemma is_odd E t h : natural E t h -> oddC t true=true -> Nat.odd h=true.
Proof. intros A B. rewrite <-nat_odd_Z. exact (odd_ok _ _ _ _ A B). Qed.
Lemma at_least E t h k : healthy E -> natural E t h -> geqC t (Z.of_nat k)=true ->
 (k<=h)%nat.
Proof. intros A B D. pose proof (geq_ok _ _ _ _ A B D);lia. Qed.

Definition offsetC t k := plusC t (Z.of_nat k).
Definition climbC t q k := addC t (mulC (Z.of_nat k) q).
Lemma offset_ok E t j k : healthy E -> natural E t j ->
 natural E (offsetC t k) (j+k).
Proof.
 intros A B. unfold natural,offsetC. rewrite Nat2Z.inj_add. now apply plus_ok.
Qed.
Lemma down_ok E t j k : healthy E -> natural E t j -> (j=k+1)%nat ->
 natural E (plusC t (-1)) k.
Proof.
 intros A B L. unfold natural. replace (Z.of_nat k) with (Z.of_nat j+(-1)) by lia.
 now apply plus_ok.
Qed.
Lemma climb_ok E t q j n k : healthy E -> natural E t j -> natural E q n ->
 natural E (climbC t q k) (j+n*k).
Proof.
 intros A B D. unfold natural,climbC. rewrite Nat2Z.inj_add,Nat2Z.inj_mul,Z.mul_comm.
 apply add_ok; auto using mul_ok.
Qed.

Inductive marker := absent | live (j:scalar) (b:nat).
Definition age a :=
 match a with absent=>absent | live j b=>live j (b+2) end.
Definition expresses E a b :=
 match a,b with
 | absent,unseen=>True
 | live t c,stored j d=>natural E t j /\ c=d
 | _,_=>False
 end.
Lemma aged E a b : expresses E a b -> expresses E (age a) (decremented b).
Proof.
 destruct a,b;cbn [expresses age decremented];intuition congruence.
Qed.
Lemma expr_later E F a b : later E F -> expresses E a b -> expresses F a b.
Proof. intros A. destruct a,b; cbn [expresses]; intuition; eapply nat_later; eauto. Qed.
Lemma unlive E t c a : expresses E (live t c) a ->
 exists j,a=stored j c /\ natural E t j.
Proof.
 destruct a as [|j d];[intros []|]. intros [B ->]. exists j;auto.
Qed.
Definition current E := table E (upto E).
Record store := Store {
 heightC:scalar; flagC:bool; levelC:scalar;
 credit:nat; front:marker; back:marker
}.
Definition sound E s r :=
 natural E (heightC s) (remH r) /\ flagC s=flag r /\
 natural E (levelC s) (vlevel (flag r) (vec r)) /\
 exists a b, expresses E (front s) a /\ expresses E (back s) b /\
             kept (current E) (credit s) a b (vec r).
Lemma sound_valid E s r : sound E s r -> valid (vec r).
Proof. intros (_ & _ & _ & a & b & _ & _ & _ & H & _). exact H. Qed.
Lemma sound_base E s r : sound E s r -> (base<=current E)%nat.
Proof. intros (_ & _ & _ & a & b & _ & _ & H & _). exact H. Qed.
Definition post h z j s offsets :=
 match offsets with
 | []=>Store h z j (credit s) (front s) (back s)
 | [k]=>Store h z j 2 (age (back s)) (live (offsetC (levelC s) k) 4)
 | k::l::_=>Store h z j 2 (live (offsetC (levelC s) l) 6) (live (offsetC (levelC s) k) 4)
 end.
Definition legal t (ps:list nat) :=
 match ps with []=>true | _=>geqC (offsetC t (last ps O)) 5 end.
Lemma legal_ok E t j ps : healthy E -> natural E t j -> legal t ps=true ->
 level_ok j ps.
Proof.
 intros A B D. destruct ps as [|k ps];[exact I|].
 exact (at_least _ _ _ 5 A (offset_ok _ _ _ _ A B) D).
Qed.
Lemma post_ok E h z j s ps a b h' w l :
 healthy E -> natural E (levelC s) l ->
 expresses E (front s) a -> expresses E (back s) b ->
 natural E h h' -> natural E j (vlevel z w) ->
 after_calls (map (Nat.add l) ps) (current E) (credit s) a b w ->
 sound E (post h z j s ps) (State h' z w).
Proof.
 intros A L U V J M D.
 destruct ps as [|k [|i p]];
 cbn [sound post heightC flagC levelC credit front back remH flag vec map after_calls] in *;
 (split;[exact J|]); (split;[reflexivity|]); (split;[exact M|]).
 - exists a,b;auto.
 - exists (decremented b),(stored (l+k) 4).
   split;[apply aged;assumption|]. split;[split;[eapply offset_ok;eauto|reflexivity]|exact D].
 - exists (stored (l+i) 6),(stored (l+k) 4).
   split;[split;[eapply offset_ok;eauto|reflexivity]|].
   split;[split;[eapply offset_ok;eauto|reflexivity]|exact D].
Qed.

Definition straight p s :=
 let t:=heightC s in
 match rawScan p (flagC s) (parity t) with
 | Some r=>
   if reliable t && geqC t (minHead r) && legal (levelC s) (offsets r) then
    Some (post (plusC t (deltaH r)) (outTail r) (offsetC (levelC s) (deltaJ r)) s (offsets r))
   else None
 | None=>None end.
Lemma straight_ok E s r p t :
 healthy E -> sound E s r -> straight p s=Some t ->
 exists d, follows p r d /\ sound E t d.
Proof.
 destruct r as [h z v]. intros A (H & Z0 & J & a & b & U & V & K).
 cbn [remH flag vec] in *. subst z.
 unfold straight. cbn zeta.
 destruct (rawScan p (flagC s) (parity (heightC s))) as [sc|] eqn:D;[|discriminate].
 destruct (_ && _) eqn:B;[|discriminate]. rewrite !andb_true_iff in B.
 destruct B as [[G P] L]. intros W;inversion W;subst t.
 destruct (local_scan p sc _ h (flagC s) _ _ _ _ _ _ K eq_refl D
             (parity_ok _ _ _ H G) (geq_ok _ _ _ _ A H P) (legal_ok _ _ _ _ A J L))
   as (h' & w & X & Y & R & I0).
 exists (State h' (outTail sc) w). split;[exact X|].
 eapply post_ok; [exact A|exact J|exact U|exact V| | |exact I0].
 - unfold natural. rewrite Y. apply plus_ok;assumption.
 - rewrite R. apply offset_ok;assumption.
Qed.
Print Assumptions straight_ok.
