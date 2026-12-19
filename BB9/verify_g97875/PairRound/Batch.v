(** Repetitions containing resets. Only the penultimate and final
    producers of the last copy are needed at the boundary. *)
From PairRound Require Export Pattern Regular Pop.
Set Default Goal Selector "!".
Open Scope Z_scope.
Local Opaque Nat.iter f big pulse Nat.pow evalR factorM Q0.

Definition resettable s :=
 negb (flagC s) && (0<?credit s)%nat && oddC (heightC s) false &&
   geqC (heightC s) 4 && geqC (levelC s) 5.
Definition batch m (u:schedule) n s q ns i k c :=
 let r:=drift ns i k c in
 let z:=climbC (levelC s) q r in
 let j:=offsetC (Regular.prior z r) (list_sum ns+i)%nat in
 if resettable s && asks (u (N.succ n)) j then
    let h:=unpack m (N.succ n) j 8 in
    let a:=offsetC j k in
    Some (Store h false z 2 (live a 6) (live a 4))
 else None.

Lemma batch_ok m u E s b q e ns i k c t :
 raw_class -> healthy E -> sound E s b -> natural E q e -> (1<=e)%nat ->
 batch m u (upto E) s q ns i k c=Some t ->
 exists F d, progress m u E F /\ upto F=N.succ (upto E) /\
             times (follows (body ns i k c)) e b d /\ sound F t d.
Proof.
 destruct b as [h z v]. intros M A S0 Q N0. pose proof (sound_base _ _ _ S0) as B.
 destruct S0 as (H & O & J & a & b & U & V & K).
 cbn [remH flag vec] in *. subst z.
 unfold batch. cbn zeta. destruct (_ && _) eqn:D;[|discriminate].
 rewrite andb_true_iff in D. destruct D as [R D].
 unfold resettable in R. rewrite !andb_true_iff, negb_true_iff, Nat.ltb_lt in R.
 destruct R as [[[[Z0 C] Y] G] L]. rewrite Z0 in J.
 assert (Good:good 4 h).
 { split; [apply odd_false_even;rewrite <-nat_odd_Z;exact (odd_ok _ _ _ _ H Y)|
            exact (at_least _ _ _ 4 A H G)]. }
 set (l:=vlevel false v). pose proof (at_least E _ l 5 A J L) as J5.
 assert (Len:(length v=l+1)%nat) by (unfold l,vlevel in *;lia).
 destruct (credit s) as [|r] eqn:Dr;[lia|].
 destruct (run_batch ns i k c _ _ _ _ _ _ _ _ N0 K Len Good J5)
      as (w & h' & v' & X & E0 & P & W & _ & T).
 pose proof (climb_ok _ _ _ _ _ (drift ns i k c) A J Q) as Y0.
 pose proof (Regular.prior_ok _ _ _ _ _ A Y0 N0) as Y1.
 pose proof (offset_ok _ _ _ (list_sum ns+i)%nat A Y1) as Y2.
 fold l in Y2. replace (l+(e-1)*drift ns i k c+(list_sum ns+i)%nat)%nat
   with (penultimate ns i k c l e) in Y2 by (unfold penultimate,shot;lia).
 destruct (exposed m u E _ _ 8 v' M A B Y2 D X) as (F & F0 & R).
 intros E1;inversion E1;subst t. eexists. exists (State h' false w).
 split;[exact F|]. split;[reflexivity|]. split;[rewrite Z0;exact T|].
 unfold sound. cbn [heightC flagC levelC credit front back remH flag vec].
 split.
 - unfold natural. replace (Z.of_nat h') with
    (Z.of_nat (raw (penultimate ns i k c l e) v')-2*Z.of_nat (penultimate ns i k c l e)+ -Z.of_nat 8)
    by lia. exact R.
 - split;[reflexivity|]. split.
   + replace (vlevel false w) with (l+e*drift ns i k c)%nat by (unfold vlevel in *;lia).
     eapply nat_later;[exact (prog_later F)|exact Y0].
   + exists (stored (penultimate ns i k c l e+k) 6),(stored (penultimate ns i k c l e+k) 4).
     pose proof (nat_later _ _ _ _ (prog_later F) (offset_ok _ _ _ k A Y2)) as R0.
     split;[split;[exact R0|reflexivity]|]. split;[split;[exact R0|reflexivity]|].
     rewrite F0. exact P.
Qed.
Definition copies m u n s r q p :=
 match inspect p (flagC s) (parity (heightC s)) with
 | Some l=>option_map (pair n) (Regular.ordinary s r q l)
 | None=>match Pattern.decode p with
    | Some (Groups ns i k c)=>
         option_map (pair (N.succ n)) (batch m u n s q ns i k c)
    | None=>None end
 end.
Lemma copies_ok m u E s b r q e p xs n t :
 raw_class -> healthy E -> sound E s b -> natural E q e -> (1<=e)%nat ->
 fixed (Some (which r)) r e (Z.of_nat (remH b)::xs) ->
 copies m u (upto E) s r q p=Some (n,t) ->
 exists F d, progress m u E F /\ upto F=n /\ times (follows p) e b d /\ sound F t d.
Proof.
 intros M A S0 Q N0 B. unfold copies. destruct (inspect _ _ _) as [l|] eqn:W.
 - destruct (Regular.ordinary _ _ _ _) as [z|] eqn:D;[|discriminate].
   intros R;inversion R;subst n t.
   destruct (Regular.ordinary_ok _ _ _ _ _ _ _ _ _ _ A S0 Q N0 B W D) as (d & U & V).
   exists E,d. split;[exact (prog_refl m u E A)|auto].
 - destruct (Pattern.decode p) as [[ns i k c]|] eqn:G; [|discriminate].
   destruct (batch _ _ _ _ _ _ _ _ _) as [z|] eqn:D;[|discriminate].
   intros R;inversion R;subst n t. rewrite (Pattern.decode_ok _ _ G).
   exact (batch_ok _ _ _ _ _ _ _ _ _ _ _ _ M A S0 Q N0 D).
Qed.
Print Assumptions copies_ok.
