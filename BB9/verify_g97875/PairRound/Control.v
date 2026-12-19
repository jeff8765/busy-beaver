(** At 2 and 3 the pivotal defect is so small that each ordinary
    passage may spend a bounded number of digits. There are enough
    digits for all passages, including the exceptional one. *)
From PairRound Require Export Interface.
Set Default Goal Selector "!".
Open Scope Z_scope.
Local Opaque Nat.iter f big pulse Nat.pow evalR Z.pow Q0 factorM.
Local Notation I := Z.of_nat.

Definition same_digits p t (v b:values) := forall i,(p^t|v i-b i).
Lemma add_offset m q p t v :
 aligned_center q p t -> (forall i,(p^t|deviation m v q i)) ->
 same_digits p t v (state0 m).
Proof.
 intros Z0 V i.
 replace (v i-state0 m i) with
  (deviation m v q i+indicator i*offset q) by (unfold deviation;ring).
 apply Z.divide_add_r;[apply V|apply Z.divide_mul_r,(center_zero Z0)].
Qed.
Lemma subtract_shift m p t v :
 no_shift m p t -> same_digits p t v (state0 m) -> same_digits p t v (state1 m).
Proof.
 intros H A i. unfold state1.
 replace (v i-(state0 m i+entries (shift_out m) i)) with
    (v i-state0 m i-entries (shift_out m) i) by ring.
 apply Z.divide_sub_r;[apply A|apply H].
Qed.

Record control m n p e d t h q : Prop := Control {
  c_part:part p e;
  c_loss:0<=d<=e;
  c_fixed:0<=t;
  c_limit:t+e<=4500;
  c_large:budget d n O+e<=h;
  c_rate:(p^(e-d)|eigenvalue m);
  c_center:aligned_center q p t
}.

Section AtPrime.
Variables (m:model) (n:nat) (p e d t h q:Z).
Hypothesis C : control m n p e d t h q.

Lemma control_initial v x :
 (p^(budget d n O+e)|x) ->
 transfer (p^h) (deviation m v q) (inject m) x ->
 (p^(budget d n O)|decisive m v q).
Proof.
 intros U X. destruct C as [P L _ _ H _ _].
 eapply scaled_deduction with (A:=p^h);[exact P| | |exact (projected _ _ _ _ (project m) (layout m) X)|].
 - unfold budget;nia.
 - apply power_divide. unfold budget in *. nia.
 - apply Z.divide_mul_r,U.
Qed.
Lemma control_next (i:nat) v z :
 (i<n)%nat -> (p^(budget d n i)|decisive m v q) ->
 transfer (p^h) (deviation m z q) (column m) (decisive m v q) ->
 (p^(budget d n (S i))|decisive m z q).
Proof.
 intros L U X. destruct C as [P D _ _ H A _].
 exact (budget_next _ _ _ _ _ _ _ _ _ P D H L A U
       (projected _ _ _ _ (project m) (layout m) X)).
Qed.
Lemma control_digits (i:nat) v a x :
 (i<=n)%nat -> (p^(budget d n i)|x) ->
 transfer (p^h) (deviation m v q) a x ->
 same_digits p t v (state0 m).
Proof.
 intros L U X. destruct C as [P D T S0 H A B].
 eapply add_offset;[exact B|]. intro r.
 eapply budget_sufficient;[exact P|exact (proj1 D)|exact L|exact T| |exact U|exact (X r)].
 split;[exact S0|]. unfold budget in H. nia.
Qed.
Lemma initial_digits v x :
 (p^(budget d n O+e)|x) ->
 transfer (p^h) (deviation m v q) (inject m) x ->
 same_digits p t v (state0 m).
Proof.
 intros A X. eapply control_digits;[exact (Nat.le_0_l _)| |exact X].
 destruct C as [P D _ _ _ _ _]. eapply power_lower;[|exact A].
 unfold budget;nia.
Qed.
End AtPrime.
Print Assumptions control_next.

Definition span k n := 100000<=I k /\ 40*I n<=I k.
Lemma span_ok k n loss off :
 (100000<=k)%nat -> (40<=loss)%nat -> k=(loss*n+off)%nat -> span k n.
Proof.
 intros H L D. split; [rewrite <-large_100k;lia|]. nia.
Qed.
Lemma room2 k n : span k n -> budget 128 n O+1803<=e2 k.
Proof. unfold span,budget,e2. lia. Qed.
Lemma room3 k n : span k n -> budget 8 n O+351<=I (k/2).
Proof. pose proof (half_bounds k). unfold span,budget. lia. Qed.

Lemma control2 m n k loss eta b :
 arithmetic_checks m loss eta b -> span k n ->
 control m n 2 1803 128 1802 (e2 k) 0.
Proof.
 intros B R. constructor; [exact part2|lia|lia|lia|exact (room2 _ _ R)|
   exact (rate2 B)|exact zero_center].
Qed.
Lemma control3 m n k loss eta b :
 arithmetic_checks m loss eta b -> span k n ->
 control m n 3 351 8 351 (e3 k) (hub3 k).
Proof.
 intros B R. constructor; [exact part3|lia|lia|lia| |exact (rate3 B)|apply three_center].
 pose proof (room3 _ _ R). unfold e3;lia.
Qed.

Lemma high2 j v n :
 (5<=j)%nat -> ginput v -> span (K j v) n ->
 (2^(budget 128 n O+1803) | I (raw j v)-0).
Proof.
 intros L V R. rewrite Z.sub_0_r.
 eapply power_lower;[|exact (raw2 j v ltac:(lia) V)].
 unfold span,budget in *. lia.
Qed.
Lemma high3 j v n :
 (5<=j)%nat -> ginput v -> span (K j v) n ->
 (3^(budget 8 n O+351) | I (raw j v)-hub3 (K j v)).
Proof.
 intros L V R.
 eapply power_lower;[|exact (three_initial _ _ L V)].
 split;[unfold budget;lia|exact (room3 _ _ R)].
Qed.
Lemma high5 j v :
 (5<=j)%nat -> ginput v ->
 (5^(I (K j v)+1)|I (raw j v)-hub5 (K j v)).
Proof.
 intros L V. unfold hub5.
 eapply diff_div;[exact (certified_five j v ltac:(lia) V)|].
 eapply power_lower;[|exact (stable5 _ _ (Nat.le_add_r _ _))]. lia.
Qed.
Print Assumptions high5.
