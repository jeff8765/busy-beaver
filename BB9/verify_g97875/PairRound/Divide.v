(** Elementary arithmetic for the scaled affine identities. *)
From PairRound Require Export Precision.
Set Default Goal Selector "!".
Open Scope Z_scope.
Local Notation I := Z.of_nat.
Local Opaque factorM Z.pow.

Definition part (p e:Z) :=
 0<p /\ 0<=e /\ exists c, factorM=c*p^e /\ Z.gcd p c=1.
Lemma part2 : part 2 1803.
Proof.
 split;[lia|]. split;[lia|]. exists (3^351*5^1051).
 split;vm_compute;reflexivity.
Qed.
Lemma part3 : part 3 351.
Proof.
 split;[lia|]. split;[lia|]. exists (2^1803*5^1051).
 split;vm_compute;reflexivity.
Qed.
Lemma part5 : part 5 1051.
Proof.
 split;[lia|]. split;[lia|]. exists (2^1803*3^351).
 split;vm_compute;reflexivity.
Qed.

Lemma power_divide p a b : 0<=a<=b -> (p^a|p^b).
Proof.
 intro L. exists (p^(b-a)). rewrite <-Z.pow_add_r by lia. f_equal;lia.
Qed.
Lemma power_lower p a b x : 0<=a<=b -> (p^b|x) -> (p^a|x).
Proof. intros A B. eapply Z.divide_trans;[apply power_divide;exact A|exact B]. Qed.
Lemma power_times p a b x y :
  0<=a -> 0<=b -> (p^a | x) -> (p^b | y) -> (p^(a+b) | x*y).
Proof.
 intros A B [s X] [t Y]. exists (s*t).
 rewrite X,Y,Z.pow_add_r by lia;ring.
Qed.
Lemma coprime_cancel p c n x :
 0<p -> Z.gcd p c=1 -> (p^(I n)|c*x) -> (p^(I n)|x).
Proof.
 intros P C. revert x. induction n as [|n IH];intros x H.
 - rewrite Nat2Z.inj_0,Z.pow_0_r. apply Z.divide_1_l.
 - rewrite Nat2Z.inj_succ,Z.pow_succ_r in H by lia.
   assert (L:(p|c*x)) by (eapply Z.divide_trans;[apply Z.divide_factor_l|exact H]).
   destruct (Z.gauss _ _ _ L C) as [z ->].
   rewrite Nat2Z.inj_succ,Z.pow_succ_r by lia. rewrite (Z.mul_comm z p).
   apply (proj2 (Z.mul_divide_cancel_l _ _ p ltac:(lia))). apply IH.
   rewrite (Z.mul_comm z p) in H. rewrite Z.mul_assoc,(Z.mul_comm c p),<-Z.mul_assoc in H.
   apply (proj1 (Z.mul_divide_cancel_l _ _ p ltac:(lia)));exact H.
Qed.
Lemma cancel_part p e h x : part p e -> 0<=h -> (p^(h+e)|factorM*x) -> (p^h|x).
Proof.
 intros (P & E & c & M & G) H B.
 assert (D:(p^h|c*x)).
 { apply (proj1 (Z.mul_divide_cancel_l _ _ (p^e) ltac:(apply Z.pow_nonzero;lia))).
   rewrite Z.add_comm,Z.pow_add_r,M in B by lia.
   rewrite (Z.mul_comm c (p^e)),<-Z.mul_assoc in B. exact B. }
 rewrite <- (Z2Nat.id h H) in D|-*. eapply coprime_cancel;eauto.
Qed.
Lemma scaled_deduction p e h x y A :
 part p e -> 0<=h -> (p^(h+e)|A) -> (A|factorM*x-y) -> (p^(h+e)|y) ->
 (p^h|x).
Proof.
 intros P L D C V. apply (cancel_part p e h x P L).
 replace (factorM*x) with ((factorM*x-y)+y) by ring.
 apply Z.divide_add_r;[eapply Z.divide_trans;[exact D|exact C]|exact V].
Qed.

(** The enormous defect at 2 or 3 loses only a bounded number of
    digits with each return. Keep a reserve of 4,500 for all remaining
    columns, even at the last return. *)
Definition budget (d:Z) (n i:nat) := d*(I n-I i)+4500.
Lemma budget_next p e h d n i lam x y :
 part p e -> 0<=d<=e -> budget d n O+e<=h -> (i<n)%nat ->
 (p^(e-d)|lam) -> (p^(budget d n i)|x) ->
 (p^h|factorM*y-lam*x) -> (p^(budget d n (S i))|y).
Proof.
 intros P L B N0 D V C.
 eapply scaled_deduction;[exact P| | |exact C|].
 - unfold budget;nia.
 - apply power_divide. unfold budget in *. nia.
 - replace (budget d n (S i)+e) with (e-d+budget d n i) by (unfold budget;nia).
   apply power_times; [lia|unfold budget;nia|exact D|exact V].
Qed.
Lemma budget_sufficient p e d i n h x y a t :
 part p e -> 0<=d -> (i<=n)%nat -> 0<=t -> t+e<=4500<=h ->
 (p^(budget d n i)|x) -> (p^h|factorM*y-a*x) -> (p^t|y).
Proof.
 intros P D N0 L B V C. pose proof (proj1 (proj2 P)).
 eapply scaled_deduction with (A:=p^h);[exact P|exact L|apply power_divide;lia|exact C|].
 apply Z.divide_mul_r. eapply power_lower;[|exact V]. unfold budget. nia.
Qed.
Print Assumptions budget_next.
