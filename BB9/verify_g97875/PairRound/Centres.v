(** A common center for all powers after a pivot. Keep the moduli
    symbolic, since the pivotal depth itself is unbounded. *)
From PairReturn Require Export Pulse23.
From PairRound Require Export Focus Divide.
Set Default Goal Selector "!".
Open Scope Z_scope.
Local Notation I := Z.of_nat.
Local Opaque Nat.iter f big pulse Nat.pow evalR Z.pow Q0 factorM.

Definition long5 := forall j v, (4<=j)%nat -> ginput v ->
 (5^(I (K j v)+1) | I (raw j v)-c5 (K j v)).
Definition e2 k := 4*I k+5000.
Definition e3 k := I (k/2)+5000.
Definition e5 k := I k+4000.
Definition hub3 k := c3 (k+10000)%nat.
Definition hub5 k := c5 (k+5000)%nat.
Record near k x : Prop := Near {
 at2:(2^e2 k|x-0);
 at3:(3^e3 k|x-hub3 k);
 at5:(5^e5 k|x-hub5 k)
}.
Arguments at2 {_ _} _.
Arguments at3 {_ _} _.
Arguments at5 {_ _} _.

Lemma large_100k : I 100000=100000.
Proof. vm_compute;reflexivity. Qed.
Lemma large_10k : I 10000=10000.
Proof. vm_compute;reflexivity. Qed.
Lemma deep x j v : (base<=x)%nat -> source x j v -> (100000<=K j v)%nat.
Proof.
 intros B S. pose proof (src_space S). pose proof (space_lb x).
 pose proof base_lb. pose proof depth_value;pose proof large_100k;lia.
Qed.
Lemma half_bounds k : (2*(k/2)<=k<=2*(k/2)+1)%nat.
Proof.
 pose proof (Nat.div_mod k 2 ltac:(lia)). pose proof (Nat.mod_upper_bound k 2 ltac:(lia));lia.
Qed.
Lemma diff_div D x y z : (D|x-y) -> (D|z-y) -> (D|x-z).
Proof.
 intros A B. replace (x-z) with ((x-y)-(z-y)) by ring. now apply Z.divide_sub_r.
Qed.

Lemma reverse_div D x y : (D|x-y) -> (D|y-x).
Proof. intro A. replace (y-x) with (-(x-y)) by ring. apply Z.divide_opp_r,A. Qed.
Lemma deep_near k j v :
 long5 -> (4<=j)%nat -> ginput v -> (k+10000<=K j v)%nat -> near k (I (raw j v)).
Proof.
 intros M J V L. pose proof large_10k.
 constructor.
 - rewrite Z.sub_0_r. eapply power_lower;[|exact (raw2 j v J V)]. unfold e2;lia.
 - unfold hub3. eapply diff_div with (y:=c3 (K j v)).
   + eapply power_lower;[|exact (raw3 j v J V)]. unfold e3.
     pose proof (half_bounds k). pose proof (half_bounds (K j v)). lia.
   + apply reverse_div.
     eapply power_lower;[|exact (stable3 (k+10000)%nat (K j v) L)].
     unfold e3. pose proof (half_bounds k). pose proof (half_bounds (k+10000)%nat). lia.
 - unfold hub5. eapply diff_div with (y:=c5 (K j v)).
   + eapply power_lower;[|exact (M j v J V)]. unfold e5;lia.
   + apply reverse_div.
     eapply power_lower;[|exact (stable5 (k+5000)%nat (K j v) ltac:(lia))].
     unfold e5;lia.
Qed.

Lemma join_power p a b x :
 0<p -> 0<=a -> Z.gcd p b=1 -> (b|x) -> (p^a|x) -> (b*p^a|x).
Proof.
 intros P A G [y ->] D. rewrite Z.mul_comm in D. rewrite Z.mul_comm.
 rewrite <- (Z2Nat.id a A) in D|-*.
 destruct (coprime_cancel _ _ _ _ P G D) as [d H]. exists d;rewrite H;ring.
Qed.
Lemma norm_factor : factorM=2^1803*3^351*5^1051.
Proof. reflexivity. Qed.
Lemma combine_digits e x :
 0<=e -> (2^1802|x) -> (3^351|x) -> (5^e|x) -> (2^1802*3^351*5^e|x).
Proof.
 intros A B C D. apply join_power; [lia|exact A|vm_compute;reflexivity| |exact D].
 apply join_power;[lia|lia|vm_compute;reflexivity|exact B|exact C].
Qed.
Lemma combine_full x :
 (2^1803|x) -> (3^351|x) -> (5^1051|x) -> (factorM|x).
Proof.
 intros A B C. rewrite norm_factor. apply combine23;[exact coprime235| |exact C].
 apply combine23;[exact coprime23|exact A|exact B].
Qed.
Lemma combine_double x :
 (2^3606|x) -> (3^702|x) -> (5^2102|x) -> (factorM*factorM|x).
Proof.
 intros A B C. rewrite norm_factor.
 replace (2^1803*3^351*5^1051*(2^1803*3^351*5^1051))
    with (2^3606*3^702*5^2102).
 - apply join_power; [lia|lia|vm_compute;reflexivity| |exact C].
   apply join_power;[lia|lia|vm_compute;reflexivity|exact A|exact B].
 - change 3606 with (1803+1803). change 702 with (351+351).
   change 2102 with (1051+1051). rewrite !Z.pow_add_r by lia;ring.
Qed.

Lemma together x y : near O x -> near O y -> (factorM*factorM|x-y).
Proof.
 intros A B. apply combine_double.
 - eapply power_lower;[|exact (diff_div _ _ _ _ (at2 A) (at2 B))]. unfold e2;lia.
 - eapply power_lower;[|exact (diff_div _ _ _ _ (at3 A) (at3 B))]. unfold e3;lia.
 - eapply power_lower;[|exact (diff_div _ _ _ _ (at5 A) (at5 B))]. unfold e5;lia.
Qed.
Lemma near_mod x : near O x -> congr prim x Q0.
Proof.
 intro A. unfold congr,fits. rewrite Z.mul_1_l. apply combine_full.
 - apply Z.divide_sub_r; [|exact C2]. pose proof (at2 A) as H. rewrite Z.sub_0_r in H.
   eapply power_lower;[|exact H]. unfold e2;lia.
 - eapply diff_div with (y:=hub3 O).
   + eapply power_lower;[|exact (at3 A)]. unfold e3;lia.
   + apply reverse_div.
     apply small3;pose proof large_10k;lia.
 - eapply diff_div with (y:=hub5 O).
   + eapply power_lower;[|exact (at5 A)]. unfold e5;lia.
   + apply reverse_div.
     apply small_center5,Q0_cert.
Qed.
Lemma class_from_depth : long5 -> raw_class.
Proof.
 intros M x j v B S. apply near_mod,deep_near;[exact M| |exact (src_input S)|].
 - pose proof (src_level S);lia.
 - pose proof (deep _ _ _ B S);pose proof large_100k;pose proof large_10k;lia.
Qed.
Print Assumptions class_from_depth.
