(** Six preparatory folds. Each row records only the flag, level,
    leading two entries and the small congruences needed at the next row. *)
From Meter Require Export BSweep.

Fixpoint capsize (i:nat) :=
  match i with 0=>(8*650) | S j=>omega (capsize j) end.
Set Default Goal Selector "!".
Open Scope nat_scope.

Lemma seed_room : small (capsize 0) 0 [632;154;4].
Proof.
  unfold small. change (capsize 0) with (8*650).
  cbn [length]. split;[lia|]. split;[lia|]. split;[lia|].
  assert (J:632<=(8*650)/8) by (pose proof (ZCeiling.eighth (8*650));lia).
  repeat constructor;lia.
Qed.
Lemma origin : at_zero (capsize 0) short false 632 154 2.
Proof.
  assert (V:valid [4;4]) by repeat constructor.
  assert (R:BPath.path startBits 5 false (evalR 1 [4;4] 12)).
  { split;[exact (evalR_valid _ _ _ V good12)|].
    exact (compact_eval_all 1 (pl blank startBits) 6 [4;4] 12 ltac:(lia) (valid_input _ V) good12). }
  pose proof (positive 1 _ _ _ _ _ R (evalR_length _ _ _) eq_refl start_turn) as J.
  assert (E:f 1 (evalR 1 [4;4] 12)=[632;154]) by (vm_compute;reflexivity).
  rewrite E in J. exists [4]. split;[|split;[reflexivity|exact seed_room]].
  exact (even_pair _ _ _ 0 _ eq_refl J same_short same_short).
Qed.

Local Opaque omega big Nat.iter f evalR.
Definition r1 := omega 36.
Definition r2 := omega r1.
Definition r3 := omega r2.
Lemma ladder : 36<r1 /\ r1<r2 /\ r2<r3.
Proof.
  unfold r3,r2,r1.
  pose proof (omega_steep 36 ltac:(lia)).
  pose proof (omega_steep (omega 36) ltac:(lia)).
  pose proof (omega_steep (omega (omega 36)) ltac:(lia)). lia.
Qed.


Lemma phase1 : exists a b, at_zero (capsize 1) long false a b 39 /\ high 1 a b.
Proof.
  pose proof (fold_false _ _ _ _ _ 2 ltac:(lia) origin short_zero) as K.
  exact (settle _ _ _ _ false same_long K eq_refl).
Qed.

Lemma phase2 : exists j a b, at_zero (capsize 2) short false a b j /\ high 38 a b /\
    40<=j /\ (exists s, j=4*s).
Proof.
  destruct phase1 as [a [b [R [U [V [u [v [A B0]]]]]]]].
  destruct (even_start _ _ _ _ _ _ R) as [_ [_ D]].
  pose proof (fold_false _ _ _ _ _ 39 ltac:(lia) R long_zero) as T.
  pose proof (quarters (b-2)) as K.
  assert (E:b-2=4*((b-2)/4)+rem2 false) by (unfold rem2;lia).
  destruct (settle _ _ _ _ _ same_short T E) as [x [y [P0 H]]].
  exists (38+(b-2)/4),x,y. split;[exact P0|]. split;[exact H|].
  split;[lia|]. exists (9+5*v). lia.
Qed.

Lemma phase3 : exists j a b d, at_zero (capsize 3) long true a b j /\ high d a b /\
    r1+10<=j /\ (exists s, j=4*s+2) /\ (exists t, d=4*t+3).
Proof.
  destruct phase2 as [j [a [b [R [H [D [s S0]]]]]]].
  pose proof (proj2 (high_growth _ _ _ 36 H ltac:(lia) ltac:(lia))) as G0.
  fold r1 in G0.
  destruct H as [_ [_ [u [v [A B0]]]]].
  pose proof (fold_false _ _ _ _ _ j ltac:(lia) R short_zero) as T.
  pose proof (quarters (b-2)) as K.
  assert (E:b-2=4*((b-2)/4)+rem2 true) by (unfold rem2;lia).
  destruct (settle _ _ _ _ _ same_long T E) as [x [y [P0 H]]].
  exists (j-1+(b-2)/4),x,y,(j-1). split;[exact P0|]. split;[exact H|].
  split;[lia|]. split;[exists (s+5*v-6)|exists (s-1)];lia.
Qed.

Lemma phase4 : exists j a b d, at_zero (capsize 4) short false a b j /\ high d a b /\
    r1+10<=d /\ r1+10<=j /\ (exists s, j=2*s+1) /\ (exists t, d=4*t+2).
Proof.
  destruct phase3 as [j [a [b [d [R [H [D [[s S0] [t T0]]]]]]]]].
  destruct H as [_ [_ [u [v [A B0]]]]].
  pose proof (fold_true _ _ _ _ _ _ R long_one) as T.
  pose proof (quarters a) as K.
  assert (E:a=4*(a/4)+rem2 false) by (unfold rem2;lia).
  destruct (settle _ _ _ _ _ same_short T E) as [x [y [P0 H]]].
  exists (j+a/4),x,y,j. split;[exact P0|]. split;[exact H|].
  split;[exact D|]. split;[lia|]. split;[exists ((j+a/4)/2)|exists s].
  - pose proof (Nat.div_mod (j+a/4) 2 ltac:(lia)).
    pose proof (Nat.mod_upper_bound (j+a/4) 2 ltac:(lia)). lia.
  - lia.
Qed.

Lemma phase5 : exists j a b d, at_zero (capsize 5) long true a b j /\ high d a b /\
    r2+10<=j /\ (exists s, j=2*s+1) /\ (exists t, d=2*t).
Proof.
  destruct phase4 as [j [a [b [d [R [H [D [J0 [[s S0] [t T0]]]]]]]]]].
  pose proof ladder as L0.
  pose proof (proj2 (high_growth _ _ _ r1 H ltac:(lia) ltac:(lia))) as G0.
  fold r2 in G0.
  destruct H as [_ [_ [u [v [A B0]]]]].
  pose proof (fold_false _ _ _ _ _ j ltac:(lia) R short_zero) as T.
  pose proof (quarters (b-2)) as K.
  assert (E:b-2=4*((b-2)/4)+rem2 true) by (unfold rem2;lia).
  destruct (settle _ _ _ _ _ same_long T E) as [x [y [P0 H]]].
  exists (j-1+(b-2)/4),x,y,(j-1). split;[exact P0|]. split;[exact H|].
  split;[lia|]. split;[exists (s+10*v-t-2)|exists s];lia.
Qed.

Theorem phase6 : exists a b j, at_zero (capsize 6) short true a b j /\
    r2+10<=j /\ 64*r3+64<=a /\ a=4*(a/4).
Proof.
  destruct phase5 as [j [a [b [d [R [H [D [[s S0] [t T0]]]]]]]]].
  destruct H as [_ [_ [u [v [A B0]]]]].
  pose proof (fold_true _ _ _ _ _ _ R long_one) as T.
  pose proof (quarters a) as K.
  assert (E:a=4*(a/4)+rem2 true) by (unfold rem2;lia).
  destruct (settle _ _ _ _ _ same_short T E) as [x [y [P0 H]]].
  pose proof ladder as L0.
  pose proof (proj1 (high_growth _ _ _ r2 H ltac:(lia) ltac:(lia))) as G0.
  fold r3 in G0.
  destruct H as [_ [_ [u' [v' [A' B']]]]].
  exists x,y,(j+a/4). split;[exact P0|].
  pose proof (quarters x). lia.
Qed.
Print Assumptions phase6.
