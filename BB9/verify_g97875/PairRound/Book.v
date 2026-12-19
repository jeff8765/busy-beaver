(** Index exposed powers by their order of appearance. Only two
    previously exposed powers are needed at an ordinary return. *)
From PairRound Require Export Batches.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque Nat.iter f big pulse Nat.pow evalR.

Definition line := N->nat.
Definition scaleB := (2^96)%Z.
Lemma Bpos : (1<=scaleB)%Z.
Proof. unfold scaleB. vm_compute. discriminate. Qed.
Lemma Bbig : (scaleB<=2^Z.of_nat depth)%Z.
Proof.
  unfold scaleB. apply Z.pow_le_mono_r;[lia|].
  rewrite depth_value. lia.
Qed.
Global Opaque scaleB.
Record ordered (n:N) (w:line) : Prop := Ordered {
  ord_large:forall i, (i<=n)%N -> (scaleB<=Z.of_nat (w i))%Z;
  ord_strict:forall i j, (i<j<=n)%N ->
      (scaleB*Z.of_nat (w i)<=Z.of_nat (w j))%Z
}.
Arguments ord_large {_ _} _ _ _.
Arguments ord_strict {_ _} _ _ _ _.
Lemma ord_pos n w i : ordered n w -> (i<=n)%N -> (0<Z.of_nat (w i))%Z.
Proof. intros A H. pose proof (ord_large A i H). pose proof Bpos. lia. Qed.
Lemma ord_le n w i j : ordered n w -> (i<=j<=n)%N -> w i<=w j.
Proof.
  intros O [I J]. destruct (N.eq_dec i j) as [E|E];[subst j;lia|].
  pose proof (ord_strict O i j ltac:(lia)). pose proof Bpos. nia.
Qed.
Definition same (n:N) (w t:line) := forall i, (i<=n)%N -> t i=w i.
Definition born (w:line) i := exists j v, source (w i) j v /\ w (N.succ i)=raw j v.
Record extension n w m t : Prop := Extension {
  ext_ge:(n<=m)%N;
  ext_eq:same n w t;
  ext_src:forall i, (n<=i<m)%N -> born t i
}.
Arguments ext_ge {_ _ _ _} _.
Arguments ext_eq {_ _ _ _} _ _ _.
Arguments ext_src {_ _ _ _} _ _ _.
Lemma ext_refl n w : extension n w n w.
Proof. constructor;[lia|intros i h;reflexivity|intros;lia]. Qed.
Lemma ext_trans n w m t k u : extension n w m t -> extension m t k u -> extension n w k u.
Proof.
  intros [H E A] [J F B]. constructor;[lia| |].
  - intros i L. rewrite F by lia. apply E,L.
  - intros i L. destruct (N.lt_ge_cases i m) as [I|I];[|apply B;lia].
    unfold born. rewrite !F by lia. apply A;lia.
Qed.
Definition add_power (n:N) (w:line) r : line :=
  fun i=>if N.eqb i (N.succ n) then r else w i.
Lemma extend_one n w j v : source (w n) j v ->
 extension n w (N.succ n) (add_power n w (raw j v)).
Proof.
  intro U. constructor;[lia| |].
  - intros i I. unfold add_power. rewrite (proj2 (N.eqb_neq i (N.succ n)) ltac:(lia)). reflexivity.
  - intros i I. replace i with n by lia. exists j,v. unfold add_power.
    rewrite N.eqb_refl,(proj2 (N.eqb_neq n (N.succ n)) ltac:(lia)). auto.
Qed.
Lemma space_big x y : space x<=y ->
  (scaleB*Z.of_nat x<=Z.of_nat y)%Z.
Proof.
  unfold space. intros H. eapply Z.le_trans with (Z.of_nat (2^depth*(x+1))).
  - rewrite Nat2Z.inj_mul,Nat2Z.inj_pow. pose proof Bbig. pose proof Bpos. nia.
  - lia.
Qed.
Lemma ord_step n w t : ordered n w -> extension n w (N.succ n) t ->
 ordered (N.succ n) t.
Proof.
  intros U [_ E A]. destruct (A n ltac:(lia)) as (h & v & S0 & F).
  pose proof (src_bound _ _ _ S0) as L0. pose proof (src_space S0) as L1.
  pose proof (space_big (t n) (t (N.succ n)) ltac:(lia)) as H.
  pose proof Bpos. rewrite (E n ltac:(lia)) in H.
  constructor.
  - intros i I. destruct (N.eq_dec i (N.succ n)) as [->|K].
    + pose proof (ord_large U n ltac:(lia)). nia.
    + rewrite E by lia. apply (ord_large U);lia.
  - intros i j L. rewrite (E i ltac:(lia)).
    destruct (N.eq_dec j (N.succ n)) as [->|K].
    + pose proof (ord_le n w i n U ltac:(lia)). nia.
    + rewrite E by lia. apply (ord_strict U);lia.
Qed.
Lemma rank0_ok : ordered 0 (fun _=>R0).
Proof.
  constructor.
  - intros i I. pose proof Bbig. pose proof common_large.
    assert (A:(2^Z.of_nat depth<=2^4096)%Z)
       by (apply Z.pow_le_mono_r;[lia|pose proof depth_bounds;lia]).
    unfold R0. lia.
  - intros i j I. lia.
Qed.
Definition last_pair (w:line) a b : line := fun i=>if N.eqb i 0 then w a else w b.
Lemma pair_ordered n (w:line) a b : ordered n w -> (a<b<=n)%N ->
 ordered 1 (last_pair w a b).
Proof.
  intros U I. constructor.
  - intros i L. unfold last_pair. destruct (N.eqb i 0);apply (ord_large U);lia.
  - intros i j L. replace i with 0%N by lia. replace j with 1%N by lia.
    exact (ord_strict U _ _ I).
Qed.
Print Assumptions ord_step.
