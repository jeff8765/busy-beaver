(** Exact six-row prelude. A true flag in the second argument of
    stage requests the extra positive call on a zero branch. *)
From Bank Require Export BRows.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition v0 : list nat := [632;154;4].
Definition v1 := stage false false v0.
Lemma origin : path short 0 false v0.
Proof.
  assert (V:valid [4;4]) by repeat constructor.
  assert (R:path startBits 5 false (evalR 1 [4;4] 12)).
  { split;[exact (evalR_valid _ _ _ V good12)|].
    exact (compact_eval_all 1 (pl blank startBits) 6 [4;4] 12 ltac:(lia) (valid_input _ V) good12). }
  pose proof (positive 1 _ _ _ _ _ R (evalR_length _ _ _) eq_refl start_turn) as J.
  assert (E:f 1 (evalR 1 [4;4] 12)=[632;154]) by (vm_compute;reflexivity).
  rewrite E in J.
  exact (even_pair _ _ _ 0 _ eq_refl J same_short same_short).
Qed.

Lemma phase1 : checkpoint long false v1 39 1.
Proof.
  unfold v1. constructor.
  - exact (advance false false short long v0 false ltac:(unfold level,v0;cbn;lia)
                     origin short_zero same_long eq_refl).
  - rewrite stage_level. reflexivity.
  - exact (stage_high false false v0 ltac:(cbv;lia) (proj1 origin)).

Qed.

(** Keep the output of the first batch as a variable throughout the
    remaining five stages. Even its first entry is too large to unfold. *)
Section Remaining.
Variable base1 : list nat.
Hypothesis pass1 : checkpoint long false base1 39 1.
Definition v2 := stage false true base1.
Definition v3 := stage false false v2.
Definition v4 := stage true false v3.
Definition v5 := stage false false v4.
Definition v6 := stage true false v5.

Definition j2 := 38+(secondV base1-2)/4.
Definition j3 := j2-1+(secondV v2-2)/4.
Definition j4 := j3+first v3/4.
Definition j5 := j4-1+(secondV v4-2)/4.
Definition j6 := j5+first v5/4.
Definition blocks := 1+2*(first v6/4).

Local Opaque stage level first secondV big Nat.iter f Nat.pow.
Lemma phase2 : checkpoint short false v2 j2 38.
Proof.
  pose proof (level_eq pass1) as L.
  destruct (large pass1) as [_ [_ [u [v [A B0]]]]].
  pose proof (quarters (secondV base1-2)).
  apply (fold_checkpoint long false base1 true short false 38 j2).
  - lia.
  - exact (reached pass1).
  - exact long_zero.
  - exact same_short.
  - unfold phase,height,rem2. lia.
  - rewrite depth_level by lia. lia.
  - lia.
  - reflexivity.
Qed.
Lemma j2_form : 38<=j2 /\ exists s, j2=4*s.
Proof.
  destruct (large pass1) as [_ [_ [u [v [A B0]]]]].
  pose proof (quarters (secondV base1-2)).
  unfold j2. split;[lia|exists (9+5*2^v);lia].
Qed.
Local Opaque v2 j2.
Lemma phase3 : checkpoint long true v3 j3 (j2-1).
Proof.
  pose proof (level_eq phase2) as L.
  destruct (large phase2) as [_ [_ [u [v [A B0]]]]].
  pose proof (quarters (secondV v2-2)). pose proof (proj1 j2_form).
  pose proof (proj2 (second_good v2 ltac:(lia) (proj1 (reached phase2)))) as HB.
  apply (fold_checkpoint short false v2 false long true (j2-1) j3).
  - lia.
  - exact (reached phase2).
  - exact short_zero.
  - exact same_long.
  - unfold phase,height,rem2. lia.
  - rewrite depth_level by lia. lia.
  - lia.
  - reflexivity.
Qed.
Lemma j3_form : 38<=j3 /\ exists s, j3=4*s+2.
Proof.
  destruct (large phase2) as [_ [_ [u [v [A B0]]]]].
  destruct j2_form as [M [s S0]]. pose proof (quarters (secondV v2-2)).
  pose proof (proj2 (second_good v2 ltac:(pose proof (level_eq phase2);lia)
                   (proj1 (reached phase2)))) as D.
  unfold j3. split;[lia|exists (s+5*2^v-6);lia].
Qed.
Local Opaque v3 j3.
Lemma phase4 : checkpoint short false v4 j4 j3.
Proof.
  pose proof (level_eq phase3) as L.
  destruct (large phase3) as [_ [_ [u [v [A B0]]]]].
  pose proof (quarters (first v3)). destruct j2_form as [D [s S0]].
  pose proof (proj1 j3_form).
  apply (fold_checkpoint long true v3 false short false j3 j4).
  - lia.
  - exact (reached phase3).
  - exact long_one.
  - exact same_short.
  - unfold phase,height,rem2. lia.
  - rewrite depth_level by lia. lia.
  - lia.
  - reflexivity.
Qed.
Lemma j4_form : 38<=j4 /\ exists s, j4=2*s+1.
Proof.
  destruct (large phase3) as [_ [_ [u [v [A B0]]]]].
  destruct j2_form as [D [s S0]]. destruct j3_form as [M [t T0]].
  pose proof (quarters (first v3)).
  unfold j4. split;[lia|exists ((j3+first v3/4)/2)].
  pose proof (Nat.div_mod (j3+first v3/4) 2 ltac:(lia)).
  pose proof (Nat.mod_upper_bound (j3+first v3/4) 2 ltac:(lia)). lia.
Qed.
Local Opaque v4 j4.
Lemma phase5 : checkpoint long true v5 j5 (j4-1).
Proof.
  pose proof (level_eq phase4) as L.
  destruct (large phase4) as [_ [_ [u [v [A B0]]]]].
  pose proof (quarters (secondV v4-2)). destruct j3_form as [D [s S0]].
  pose proof (proj1 j4_form).
  pose proof (proj2 (second_good v4 ltac:(lia) (proj1 (reached phase4)))) as HB.
  apply (fold_checkpoint short false v4 false long true (j4-1) j5).
  - lia.
  - exact (reached phase4).
  - exact short_zero.
  - exact same_long.
  - unfold phase,height,rem2. lia.
  - rewrite depth_level by lia. lia.
  - lia.
  - reflexivity.
Qed.
Lemma j5_form : 38<=j5 /\ exists s, j5=2*s+1.
Proof.
  destruct (large phase4) as [_ [_ [u [v [A B0]]]]].
  destruct j3_form as [D [s S0]]. destruct j4_form as [M [t T0]].
  pose proof (quarters (secondV v4-2)).
  pose proof (proj2 (second_good v4 ltac:(pose proof (level_eq phase4);lia)
                   (proj1 (reached phase4)))) as K.
  unfold j5. split;[lia|exists (t+10*2^v-s-2);lia].
Qed.
Local Opaque v5 j5.
Lemma phase6 : checkpoint short true v6 j6 j5.
Proof.
  pose proof (level_eq phase5) as L.
  destruct (large phase5) as [_ [_ [u [v [A B0]]]]].
  pose proof (quarters (first v5)). destruct j4_form as [D [s S0]].
  pose proof (proj1 j5_form).
  apply (fold_checkpoint long true v5 false short true j5 j6).
  - lia.
  - exact (reached phase5).
  - exact long_one.
  - exact same_short.
  - unfold phase,height,rem2. lia.
  - rewrite depth_level by lia. lia.
  - lia.
  - reflexivity.
Qed.
Lemma j6_min : 38<=j6.
Proof. unfold j6. pose proof (proj1 j5_form). lia. Qed.
Local Opaque v6 j6.
Lemma whole : first v6=4*(first v6/4).
Proof.
  destruct (large phase6) as [_ [_ [u [v [A B0]]]]].
  destruct j5_form as [M [s S0]]. pose proof (quarters (first v6)). lia.
Qed.
End Remaining.
