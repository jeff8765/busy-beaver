(** Each pop consumes one saved level. The subtraction is interpreted
    in Z first, with an explicit lower-bound test before returning to nat. *)
From PairRound Require Export Store.
Set Default Goal Selector "!".
Open Scope Z_scope.
Local Opaque Nat.iter f big pulse Nat.pow evalR factorM Q0.

Definition unpack m n t c :=
 plusC (subC (fresh m n) (mulC 2 t)) (-Z.of_nat c).
Lemma exposed m u E t j c v :
 raw_class -> healthy E -> (base<=current E)%nat ->
 natural E t j -> asks (u (N.succ (upto E))) t=true ->
 source (current E) j v ->
 let F:=insert E m (raw j v) in
 progress m u E F /\ current F=raw j v /\
 represents F (unpack m (upto F) t c) (Z.of_nat (raw j v)-2*Z.of_nat j + -Z.of_nat c).
Proof.
 intros M A B J D G F.
 destruct (insert_ok m u E t j v M A B J D G) as (P & L & H).
 pose proof (prog_health P) as Y. split;[exact P|]. split;[exact L|].
 apply plus_ok;[exact Y|]. eapply sub_ok; [exact Y|exact H|].
 apply mul_ok. eapply nat_later; [exact (prog_later P)|exact J].
Qed.
Lemma nat_sub_ok E t x y j :
 healthy E -> represents E t (Z.of_nat x-2*Z.of_nat j + -Z.of_nat y) ->
 geqC t 0=true -> natural E t (x-(2*j+y)).
Proof.
 intros A B D. pose proof (geq_ok _ _ _ _ A B D).
 unfold natural. replace (Z.of_nat (x-(2*j+y))) with
 (Z.of_nat x-2*Z.of_nat j + -Z.of_nat y) by lia. exact B.
Qed.

Definition pop m (u:schedule) n s o : option store :=
 match credit s,front s with
 | S d,live t c=>
   if asks (u (N.succ n)) t then
    let j:=plusC (levelC s) (-1) in
    match o with
    | ow=>
      let h:=unpack m (N.succ n) t c in
      if equalC (heightC s) 0 && geqC h 0
      then Some (Store h (flagC s) j d (back s) absent) else None
    | oz=>
      let h:=unpack m (N.succ n) t (c+1) in
      if flagC s && oddC (heightC s) true && geqC j 5 && geqC h 0
      then Some (Store h false j 2 (live j 6) (live j 4)) else None
    | _=>None end
   else None
 | _,_=>None end.
Lemma pop_ok m u E s r o t :
 raw_class -> healthy E -> sound E s r -> pop m u (upto E) s o=Some t ->
 exists F d, progress m u E F /\ upto F=N.succ (upto E) /\
             pulse_step o r d /\ sound F t d.
Proof.
 destruct s as [a z b k y g],r as [h f v].
 intros M A S0. pose proof (sound_base _ _ _ S0) as B.
 destruct S0 as (H & Z0 & J & w & l & U & V & K).
 unfold pop. cbn [heightC flagC levelC credit front back remH flag vec] in *.
 subst f. destruct k as [|p];[discriminate|]. destruct y as [|y c];[discriminate|].
 destruct (unlive _ _ _ _ U) as (j & -> & G).
 destruct (asks (u (N.succ (upto E))) y) eqn:D;[|discriminate].
 destruct o; try discriminate.
 - destruct (_ && _) eqn:R; [|discriminate].
   rewrite !andb_true_iff in R. destruct R as [[[-> R] L] X].
   assert (Z0:(vlevel true v=length v)%nat) by reflexivity.
   pose proof (geq_ok _ _ _ _ A (plus_ok _ _ _ (-1) A J) L) as C.
   set (p':=(length v-1)%nat).
   assert (Length:(length v=p'+1)%nat) by (unfold p';lia).
   destruct (lower_reset _ _ _ _ _ _ _ _ K (is_odd _ _ _ H R) Length ltac:(lia))
      as (v' & v0 & I0 & Y & R0 & T).
   destruct (exposed m u E y j (c+1)%nat v' M A B G D I0) as (P & W & Q).
   intros I1;inversion I1;subst t.
   exists (insert E m (raw j v')),(State (raw j v'-(2*j+c+1)) false v0).
   split;[exact P|]. split;[reflexivity|]. split;[exact T|].
   unfold sound. cbn [heightC flagC levelC credit front back remH flag vec].
   assert (J0:natural (insert E m (raw j v')) (plusC b (-1)) p').
   { eapply nat_later; [exact (prog_later P)|]. eapply down_ok;[exact A|exact J|lia]. }
   split;[rewrite <-Nat.add_assoc; exact (nat_sub_ok _ _ _ _ _ (prog_health P) Q X)|].
   split;[reflexivity|]. split.
   + replace (vlevel false v0) with p' by (unfold vlevel;lia). exact J0.
   + exists (stored p' 6),(stored p' 4).
     split;[split;[exact J0|reflexivity]|]. split;[split;[exact J0|reflexivity]|].
     rewrite W;exact Y.
 - destruct (_ && _) eqn:R;[|discriminate]. rewrite andb_true_iff in R.
   destruct R as [R X]. pose proof (equal_ok _ _ _ _ H R) as L.
   replace h with O by lia.
   destruct (lower_pop _ _ _ _ _ _ z K) as (v' & v0 & I0 & Y & C & T).
   destruct (exposed m u E y j c v' M A B G D I0) as (P & W & Q).
   intros I2;inversion I2;subst t.
   exists (insert E m (raw j v')),(State (raw j v'-(2*j+c)) z v0).
   split;[exact P|]. split;[reflexivity|]. split;[exact T|].
   unfold sound. cbn [heightC flagC levelC credit front back remH flag vec].
   split; [exact (nat_sub_ok _ _ _ _ _ (prog_health P) Q X)|].
   split;[reflexivity|]. split.
   + eapply nat_later; [exact (prog_later P)|]. eapply down_ok; eauto.
   + exists l,unseen. split;[eapply expr_later;[exact (prog_later P)|exact V]|].
     split;[exact I|]. rewrite W; exact Y.
Qed.

Print Assumptions pop_ok.
