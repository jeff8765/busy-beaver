(** Each pulse center differs from the reference center by twice
    an integer. The integer is zero to all required digits. *)
From PairRound Require Export Entrance.
Set Default Goal Selector "!".
Open Scope Z_scope.
Local Notation I := Z.of_nat.
Local Opaque Nat.iter f big pulse Nat.pow evalR Z.pow Q0 factorM.

Definition offset q := (q-Q0)/2.
Record aligned_center q p e : Prop := Center {
 center_twice : q-Q0=2*offset q;
 center_zero : (p^e|offset q)
}.
Arguments center_twice {_ _ _} _.
Arguments center_zero {_ _ _} _.
Lemma ready_center q p e : (2*p^e|q-Q0) -> aligned_center q p e.
Proof.
 intros [a B]. assert (L:offset q=a*p^e).
 { unfold offset. rewrite B. replace (a*(2*p^e)) with (a*p^e*2) by ring.
   apply Z.div_mul;lia. }
 constructor;rewrite L;[rewrite B;ring|apply Z.divide_factor_r].
Qed.
Lemma zero_center : aligned_center 0 2 1802.
Proof.
 apply ready_center. replace (2*2^1802) with (2^1803)
   by (change 1803 with (Z.succ 1802);rewrite Z.pow_succ_r by lia;reflexivity).
 apply Z.divide_sub_r;[apply Z.divide_0_r|exact C2].
Qed.
Lemma pulse_offset n : (2|I (Nat.iter n pulse 0%nat+8)-Q0).
Proof.
 apply Z.divide_sub_r.
 - destruct n as [|n].
   + exists 4. reflexivity.
   + rewrite Nat.iter_succ. destruct (pulse_even (Nat.iter n pulse 0%nat)) as [a A].
     rewrite A. exists (I a+4). lia.
 - exact (power_lower 2 1 1803 Q0 ltac:(lia) C2).
Qed.
Lemma three_center k : aligned_center (hub3 k) 3 351.
Proof.
 apply ready_center. apply join_power;[lia|lia|reflexivity|apply pulse_offset|].
 apply small3. apply Nat2Z.inj_le. rewrite Nat2Z.inj_add,large_10k. lia.
Qed.
Lemma five_center k : aligned_center (hub5 k) 5 1051.
Proof.
 apply ready_center. apply join_power;[lia|lia|reflexivity|apply pulse_offset|].
 apply small_center5,Q0_cert.
Qed.


Lemma three_initial j v : (5<=j)%nat -> ginput v ->
 (3^(I (K j v/2)) | I (raw j v)-hub3 (K j v)).
Proof.
 intros L V. unfold hub3.
 eapply diff_div;[exact (raw3 j v ltac:(lia) V)|].
 apply stable3,Nat.le_add_r.
Qed.
Print Assumptions five_center.
