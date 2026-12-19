(** Lift the decisive scalar valuation to all coordinates. A final
    congruence with a nonzero residue selects the exceptional passage. *)
From PairRound Require Export Control.
Set Default Goal Selector "!".
Open Scope Z_scope.
Local Opaque Nat.iter f big pulse Nat.pow evalR Z.pow Q0 factorM.

Lemma join_digits (d:N) v b :
 same_digits 2 1802 v b -> same_digits 3 351 v b ->
 same_digits 5 (Z.of_N d) v b -> matches (Prec 1802 351 d) v b.
Proof.
 intros A B C i. unfold congr,fits. rewrite Z.mul_1_l.
 exact (combine_digits (Z.of_N d) _ ltac:(lia) (A i) (B i) (C i)).
Qed.

Lemma digits5 m k v b r t x :
 0<=t<=1051 -> transfer (5^e5 k) (deviation m v (hub5 k)) r x ->
 (forall i,(5^(t+1051) | entries r i*x - factorM*(b i-state0 m i))) ->
 same_digits 5 t v b.
Proof.
 intros D P Q i.
 set (z:=deviation m v (hub5 k) i-(b i-state0 m i)).
 replace (v i-b i) with (z+indicator i*offset (hub5 k))
    by (unfold z,deviation;ring).
 apply Z.divide_add_r.
 - eapply scaled_deduction with (A:=5^e5 k);[exact part5|lia| | |exact (Q i)].
   + apply power_divide. unfold e5;lia.
   + unfold z. replace (factorM*(deviation m v (hub5 k) i-(b i-state0 m i))-
                (entries r i*x-factorM*(b i-state0 m i)))
       with (factorM*deviation m v (hub5 k) i-entries r i*x) by ring.
     exact (P i).
 - apply Z.divide_mul_r. eapply power_lower;[exact D|exact (center_zero (five_center k))].
Qed.

Lemma opening5 m k n v x loss eta b :
 arithmetic_checks m loss eta b -> span k n ->
 (5^(Z.of_nat k+1)|x) ->
 transfer (5^e5 k) (deviation m v (hub5 k)) (inject m) x ->
 same_digits 5 (in5 m) v (state0 m).
Proof.
 intros C L D T. pose proof (proj1 (digits_max C)) as U.
 eapply digits5;[split;[unfold in5;lia|exact U]|exact T|].
 intro i. rewrite Z.sub_diag,Z.mul_0_r,Z.sub_0_r.
 apply Z.divide_mul_r. eapply power_lower;[|exact D]. unfold span in L.
 split;[unfold in5;lia|lia].
Qed.
Lemma multiple_column m e h i y :
 column5 m e h -> (5^h | y) -> (5^(e+1051) | entries (column m) i*y).
Proof.
 intros D [u ->]. destruct (D i) as [a T]. exists (u*a).
 replace (entries (column m) i*(u*5^h)) with (u*(entries (column m) i*5^h)) by ring.
 rewrite T. ring.
Qed.
Lemma ordinary5 m k v y loss eta b :
 arithmetic_checks m loss eta b ->
 (5^(Z.of_nat eta+2*Z.of_nat loss)|y) ->
 transfer (5^e5 k) (deviation m v (hub5 k)) (column m) y ->
 same_digits 5 (in5 m) v (state0 m).
Proof.
 intros C D T. eapply digits5;[|exact T|].
 - split;[unfold in5;lia|exact (proj1 (digits_max C))].
 - intro i. rewrite Z.sub_diag,Z.mul_0_r,Z.sub_0_r.
   eapply multiple_column;[exact (column_in C)|exact D].
Qed.
Lemma final5 m k v y loss eta b :
 arithmetic_checks m loss eta b ->
 (5^(Z.of_nat eta+Z.of_nat loss+960)|y-b) ->
 transfer (5^e5 k) (deviation m v (hub5 k)) (column m) y ->
 same_digits 5 (out5 m) v (state1 m).
Proof.
 intros C D T. eapply digits5;[|exact T|].
 - split;[unfold out5;lia|exact (proj2 (digits_max C))].
 - intro i. unfold state1.
   replace (entries (column m) i*y-
             factorM*(state0 m i+entries (shift_out m) i-state0 m i))
    with (entries (column m) i*(y-b)+
          (entries (column m) i*b-factorM*entries (shift_out m) i)) by ring.
   apply Z.divide_add_r;[|exact (last_value C i)].
   eapply multiple_column;[exact (column_out C)|exact D].
Qed.
Print Assumptions final5.
