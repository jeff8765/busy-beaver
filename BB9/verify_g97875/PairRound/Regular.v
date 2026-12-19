(** Ordinary repeated scripts. It suffices to check the first and last
    input heights. The finite scan also determines which two calls
    survive in the register file after the last repetition. *)
From PairRound Require Export Jump.
Set Default Goal Selector "!".
Open Scope Z_scope.
Local Opaque Nat.iter f big pulse Nat.pow evalR factorM Q0.

Definition prior t d := plusC t (-Z.of_nat d).
Lemma prior_ok E t a n d :
 healthy E -> natural E t (a+n*d) -> (1<=n)%nat ->
 natural E (prior t d) (a+(n-1)*d).
Proof.
 intros A B N0. unfold natural,prior.
 replace (Z.of_nat (a+(n-1)*d)) with (Z.of_nat (a+n*d) + -Z.of_nat d) by nia.
 now apply plus_ok.
Qed.
Definition first_check t l :=
 match visits l with
 | None=>true
 | Some a=>geqC (offsetC t (initial a)) 5 end.
Lemma first_good E t j l : healthy E -> natural E t j ->
 first_check t l=true -> first_ok j l.
Proof.
 intros A B. unfold first_check,first_ok. destruct (visits l) as [a|];[|auto].
 apply (at_least _ _ _ 5 A (offset_ok _ _ _ (initial a) A B)).
Qed.

Definition walked s l h j :=
 match visits l with
 | None=>Store h (endZ l) j (credit s) (front s) (back s)
 | Some a=>
   let b:=prior j (gainJ l) in
   Store h (endZ l) j 2 (live (offsetC b (penult a)) 6) (live (offsetC b (latest a)) 4)
 end.
Lemma walked_ok E s l h j h' v a b n k :
 healthy E -> (1<=n)%nat ->
 natural E h h' -> natural E j (k+n*gainJ l) -> vlevel (endZ l) v=(k+n*gainJ l)%nat ->
 expresses E (front s) a -> expresses E (back s) b ->
 final_tags k l n (current E) (credit s) a b v ->
 sound E (walked s l h j) (State h' (endZ l) v).
Proof.
 intros A N0 H J M U V. unfold final_tags,walked.
 destruct (visits l) as [i|];intros D;
 unfold sound;cbn [heightC levelC flagC credit front back remH flag vec];rewrite M;
 (split;[exact H|]);(split;[reflexivity|]);(split;[exact J|]).
 - pose proof (prior_ok _ _ _ _ _ A J N0) as C.
   exists (stored (k+(n-1)*gainJ l+penult i) 6),(stored (k+(n-1)*gainJ l+latest i) 4).
   split;[split;[apply offset_ok;auto|reflexivity]|].
   split;[split;[apply offset_ok;auto|reflexivity]|exact D].
 - exists a,b;auto.
Qed.

Definition ordinary s r q l :=
 match final_head r q (heightC s) (gainH l) with
 | Some h=>
   if reliable (heightC s) && repeatable (flagC s) l &&
      geqC (heightC s) (needH l) && geqC (plusC h (-gainH l)) (needH l) &&
      first_check (levelC s) l
   then Some (walked s l h (climbC (levelC s) q (gainJ l))) else None
 | None=>None end.
Lemma ordinary_ok E s c r q n l p xs t :
 healthy E -> sound E s c -> natural E q n -> (1<=n)%nat ->
 fixed (Some (which r)) r n (Z.of_nat (remH c)::xs) ->
 inspect p (flagC s) (parity (heightC s))=Some l ->
 ordinary s r q l=Some t ->
 exists d, times (follows p) n c d /\ sound E t d.
Proof.
 destruct c as [h z v].
 intros A (H & Z0 & J & a & b & U & V & K) Q N0 D R.
 cbn [remH flag vec] in *. subst z.
 unfold ordinary. destruct (final_head _ _ _ _) as [h'|] eqn:G;[|discriminate].
 destruct (_ && _) eqn:X;[|discriminate].
 rewrite !andb_true_iff in X. destruct X as [[[[X B] C] L] W].
 pose proof (final_head_ok _ _ _ _ _ _ _ _ _ A H D Q G) as F.
 pose proof (geq_ok _ _ _ _ A (plus_ok _ _ _ (-gainH l) A F) L) as M.
 assert (M0:needH l <= Z.of_nat h + Z.of_nat (n-1)*gainH l).
 { rewrite Nat2Z.inj_sub by lia. nia. }
 destruct (regular_script p l _ h (flagC s) _ _ _ _ _ _ n
          K eq_refl R (parity_ok _ _ _ H X) N0 B (geq_ok _ _ _ _ A H C) M0
          (first_good _ _ _ _ A J W)) as (y & w & S0 & T & P & I).
 intros E0;inversion E0;subst t. exists (State y (endZ l) w).
 split;[exact S0|].
 eapply walked_ok;[exact A|exact N0| |eapply climb_ok;eauto|exact P|exact U|exact V|exact I].
 unfold natural. rewrite T;exact F.
Qed.
Print Assumptions ordinary_ok.
