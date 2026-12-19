(** The delayed branch is selected at exactly the return count
    determined by the 5-adic swing. At all prior counts the same
    ordinary script applies. *)
From URound Require Export Actions.
Set Default Goal Selector "!".
Open Scope Z_scope.
Local Opaque Nat.iter f big pulse Nat.pow evalR Z.pow Q0 factorM.

Definition selected m (n i:nat) v :=
 ((i<n)%nat -> matches (required m) v (state0 m)) /\
 (i=n -> matches (outgoing m) v (state1 m)).
Definition invariant m k n (P:nat->Z->Prop) i v :=
 (2^(budget 156 n i)|decisive m v 0) /\
 (3^(budget 8 n i)|decisive m v (hub3 k)) /\
 P i (decisive m v (hub5 k)) /\ selected m n i v.

Lemma same_factor : Swing.swingM=factorM.
Proof. reflexivity. Qed.

Lemma choose_policy m loss off j v :
 correct m loss off -> (5<=j)%nat -> ginput v -> (100000<=K j v)%nat ->
 exists n g, K j v=(loss*n+off)%nat /\
             policy m (K j v) (Z.of_nat (raw j v)) n g.
Proof.
 intros (eta & b & C & S0) L V H.
 destruct (Swing.swing_run _ _ _ _ _ _ S0 j v (Nat.le_trans 4 5 j (Nat.le_succ_diag_r 4) L) V H)
   as (n & P & Eq & N0 & Init & Step & Early & Last).
 rewrite same_factor in Init,Step.
 pose proof (span_ok _ _ _ _ H (loss_min C) Eq) as R.
 pose proof (control2 _ _ _ _ _ _ C R) as B2.
 pose proof (control3 _ _ _ _ _ _ C R) as B3.
 exists n,(invariant m (K j v) n P). split;[exact Eq|].
 constructor.
 - exact (check_balance C).
 - intros z [X Y Z0].
   pose proof (high2 _ _ _ L V R) as U.
   pose proof (high3 _ _ _ L V R) as W.
   split;[eapply control_initial;[exact B2|exact U|exact X]|].
   split;[eapply control_initial;[exact B3|exact W|exact Y]|].
   split;[apply Init;exact (projected _ _ _ _ (project m) Z0)|].
   split;[|lia]. intros _. apply join_digits.
   + eapply initial_digits;[exact B2|exact U|exact X].
   + eapply initial_digits;[exact B3|exact W|exact Y].
   + exact (opening5 _ _ _ _ _ _ _ _ C R (high5 _ _ L V) Z0).
 - intros i z D (_ & _ & _ & G & _). exact (G D).
 - intros i z u D (A & B & G & _) [X Y Z0].
   split;[eapply control_next;[exact B2|exact D|exact A|exact X]|].
   split;[eapply control_next;[exact B3|exact D|exact B|exact Y]|].
   split.
   + eapply Step;[exact D|exact G|exact (projected _ _ _ _ (project m) Z0)].
   + pose proof (Nat.lt_le_incl _ _ D) as D0.
     pose proof (control_digits _ _ _ _ _ _ _ _ B2 _ _ _ _ D0 A X) as V2.
     pose proof (control_digits _ _ _ _ _ _ _ _ B3 _ _ _ _ D0 B Y) as V3.
     split.
     * intros T. apply join_digits;[exact V2|exact V3|].
       exact (ordinary5 _ _ _ _ _ _ _ C (Early _ _ T G) Z0).
     * intros T. apply join_digits.
       -- exact (subtract_shift _ _ _ _ (shift2 C) V2).
       -- exact (subtract_shift _ _ _ _ (shift3 C) V3).
       -- eapply final5;[exact C| |exact Z0].
          apply Last. replace (n-1)%nat with i by lia. exact G.
 - intros z (_ & _ & _ & _ & G). exact (G eq_refl).
Qed.
Print Assumptions choose_policy.
