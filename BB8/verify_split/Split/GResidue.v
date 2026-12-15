(** Exact residues of all powers exposed by the ledger. No residue
    condition is imposed on the unevaluated counter inputs. *)
From Split Require Export GFixed GTwo.
Set Default Goal Selector "!".
Open Scope nat_scope.

Lemma pulse_to_Z : forall n, Z.of_nat (pulse n)=stepZ (Z.of_nat n).
Proof.
  intros n. unfold pulse,stepZ.
  rewrite Nat2Z.inj_sub by (pose proof (Nat.pow_nonzero 2 n ltac:(lia));lia).
  rewrite Nat2Z.inj_mul,Nat2Z.inj_pow. reflexivity.
Qed.
Lemma pulse_iter_Z : forall n x, Z.of_nat (Nat.iter n pulse x) =
    Nat.iter n stepZ (Z.of_nat x).
Proof.
  induction n as [|n I]; intros x; [reflexivity|].
  rewrite !Nat.iter_succ,pulse_to_Z,I. reflexivity.
Qed.

Local Opaque Nat.iter pulse.
Lemma pulse_many : forall x, exists t:Z,
    (Z.of_nat (pulse (Nat.iter 274 pulse x))=40*(Qz+Mz*t)-8)%Z.
Proof.
  intros x. destruct (fixed_iterates (Z.of_nat x) ltac:(lia)) as [t H].
  exists t. rewrite pulse_to_Z,pulse_iter_Z. unfold stepZ at 1. rewrite H. reflexivity.
Qed.
Definition residueAt (j x:nat) :=
  exists t:Z, (Z.of_nat x=40*(Qz+Mz*t)-2*Z.of_nat j-4)%Z.
Lemma residue_dec : forall j x, 2<=x -> residueAt j x -> residueAt (S j) (x-2).
Proof.
  intros j x X [t H]. exists t.
  rewrite Nat2Z.inj_sub,Nat2Z.inj_succ by lia. lia.
Qed.
Lemma residue_depth_two : forall w, ginput w -> 548<=hd 0 w ->
    residueAt 2 (second (f 2 w)).
Proof.
  intros w W X. destruct (second_nested _ W X) as [x [_ J]].
  rewrite J. destruct (pulse_many x) as [t H]. exists t. lia.
Qed.

(** At the end of each nontrivial lower-level iteration there is a
    penultimate output whose second entry determines the new first. *)
Definition prior (j:nat) (w:list nat) :=
   Nat.iter (hd 4 w-1) (f j) (evalR j (tl (tl w)) 12).
Lemma prior_valid : forall j w, ginput w -> valid (prior j w).
Proof.
  intros j w V. apply iter_f_valid,evalR_ready,ginput_tl,ginput_tl,V.
Qed.
Lemma prior_high : forall w, ginput w -> 548<=hd 0 (prior 2 w).
Proof.
  intros w V. eapply Nat.le_trans; [|apply high_two_input].
  - lia.
  - apply ginput_tl,ginput_tl,V.
  - destruct V as [[_ K] _]. lia.
Qed.
Lemma prior_rule : forall j w, 0<j -> ginput w ->
    second (f (S j) w) = second (f j (prior j w))-2.
Proof.
  intros j w J [[_ X] _].
  rewrite (f_positive (S j)) by lia. rewrite evalR_succ.
  unfold second at 1. cbn [tl].
  replace (hd 4 w+1) with (S (S (hd 4 w-1))) by lia.
  rewrite !Nat.iter_succ. apply f_head; [exact J|rewrite f_length;lia].
Qed.
Lemma second_min : forall j w, 0<j -> valid w -> 4<=second (f j w).
Proof.
  intros j w J W. pose proof (f_length j w) as L. pose proof (f_valid j w W) as T.
  destruct (f j w) as [|a [|b t]]; try (cbn [length] in L;lia).
  destruct T as [_ H]. inversion H as [|x v [E K] V]; subst. exact K.
Qed.
Lemma residue_upper : forall j w, 3<=j -> ginput w -> residueAt j (second (f j w)).
Proof.
  induction j as [|j I]; intros w J W; [lia|].
  rewrite (prior_rule j w ltac:(lia) W). apply residue_dec.
  - pose proof (second_min j _ ltac:(lia) (prior_valid j w W)). lia.
  - destruct (Nat.eq_dec j 2) as [E|N].
    + subst j. apply residue_depth_two.
      * apply valid_input,prior_valid,W.
      * apply prior_high,W.
    + apply I; [lia|apply valid_input,prior_valid,W].
Qed.
Theorem second_residue : forall j v, 3<=j -> valid v -> length v=j+1 ->
    exists t:Z, (Z.of_nat (hd 0%nat (tl (f j v))) =
      40*(Qz+Mz*t)-2*Z.of_nat j-4)%Z.
Proof.
  intros j v J V _. exact (residue_upper j v J (valid_input v V)).
Qed.

(** The first exposed exponent has the same tower form already at
    level two because its preceding first argument is large. *)
Local Transparent Nat.iter.
Lemma common_form : forall w, ginput w -> exists x, 2<=x /\
    hd 0 (f 2 (f 2 (f 2 (evalR 2 w 12)))) = pulse (Nat.iter 274 pulse x)-2.
Proof.
  intros w W.
  pose proof (high_two_input w 1 W ltac:(lia)) as T.
  rewrite Nat.iter_succ in T.
  change (556<=hd 0 (f 2 (evalR 2 w 12))) in T.
  pose proof (valid_input _ (f_valid 2 _ (evalR_ready 2 w W))) as V.
  destruct (second_nested _ V ltac:(lia)) as [x [K L]].
  exists x. split; [exact K|]. rewrite f_head; [now rewrite L|lia|rewrite f_length;lia].
Qed.
Local Opaque Nat.iter f evalR.
Lemma common_nest : exists x, 2<=x /\
    commonA = pulse (Nat.iter 274 pulse x)-2.
Proof.
  apply (common_form [4;4;4;4]). repeat constructor.
Qed.
Lemma pulse_many_min : forall x, 2<=x -> 2<=pulse (Nat.iter 274 pulse x).
Proof.
  intros x X. pose proof (pulse_iters 274 x X).
  destruct (pulse_grow (Nat.iter 274 pulse x) ltac:(lia)). lia.
Qed.
Theorem common_residue : exists t:Z, (Z.of_nat commonA = 40*(Qz+Mz*t)-10)%Z.
Proof.
  destruct common_nest as [x [X K]]. destruct (pulse_many x) as [t H].
  exists t. rewrite K,Nat2Z.inj_sub by (apply pulse_many_min,X). lia.
Qed.

Lemma pulse_lower_Z : forall n, 4096<=n ->
    (2^4096 < Z.of_nat (pulse n-2))%Z.
Proof.
  intros n N. pose proof (pulse_grow n ltac:(lia)) as G.
  rewrite Nat2Z.inj_sub by lia. rewrite pulse_to_Z. unfold stepZ.
  pose proof (Z.pow_le_mono_r 2 4096 (Z.of_nat n) ltac:(lia) ltac:(lia)).
  pose proof (Z.pow_pos_nonneg 2 (Z.of_nat n) ltac:(lia) ltac:(lia)). lia.
Qed.
Theorem common_large : (2^4096 < Z.of_nat commonA)%Z.
Proof.
  destruct common_nest as [x [X K]]. rewrite K. apply pulse_lower_Z.
  pose proof (pulse_iters 274 x X). lia.
Qed.
Print Assumptions second_residue.
Print Assumptions common_residue.
Print Assumptions common_large.
