(** Changes in word multiplicities during a single plan.  The
    numerical constants in the plans have a common small upper bound. *)
From UBudget Require Export Counts.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque f evalR fin_fgh Nat.iter omega Nat.pow.

Definition capZ : Z := 67108864.
Local Transparent batchBound.
Lemma cap_eq : Z.of_nat batchBound=capZ.
Proof. unfold batchBound. rewrite Nat2Z.inj_pow. reflexivity. Qed.
Local Opaque batchBound.

Definition smallZ d := Z.leb d capZ.
Definition smallN n := smallZ (Z.of_nat n).
Lemma smallZ_ok d : smallZ d=true -> (d<=Z.of_nat batchBound)%Z.
Proof. unfold smallZ. rewrite cap_eq,Z.leb_le. auto. Qed.
Lemma smallN_ok n : smallN n=true -> n<=batchBound.
Proof. intro H. apply Nat2Z.inj_le. exact (smallZ_ok _ H). Qed.
Definition small_glue g :=
 match g with
 | shift d=>smallZ d
 | make k=>smallN k
 | kill _=>true end.
Lemma adjusted_light s ds xs ys q :
 adjusted q ds xs ys -> forallb smallZ ds=true -> light s xs ->
 light (s+q*batchBound) ys.
Proof.
 intros G. induction G as [|d ds a b x K IH];[constructor|].
 cbn [forallb]. rewrite andb_true_iff. intros [C D] L.
 inversion L;subst. constructor.
 - rewrite Nat2Z.inj_add,Nat2Z.inj_mul.
   apply Z.add_le_mono;[assumption|].
   apply Z.mul_le_mono_nonneg_l;[lia|apply smallZ_ok,C].
 - apply IH;assumption.
Qed.
Lemma aligned_light s g xs ys :
 aligned g xs ys -> forallb small_glue g=true -> light s xs ->
 light (s+batchBound) ys.
Proof.
 intros G. induction G as [|n g a b D IH|n g a b D IH|d g a b x D IH].
 - intros A B. constructor.
 - cbn [forallb small_glue]. intros A B. inversion B;subst. apply IH;assumption.
 - cbn [forallb small_glue]. rewrite andb_true_iff. intros [A B] C.
   constructor;[apply Nat2Z.inj_le;pose proof (smallN_ok _ A);lia|exact (IH B C)].
 - cbn [forallb small_glue]. rewrite andb_true_iff. intros [A B] C.
   inversion C;subst. constructor.
   + rewrite Nat2Z.inj_add. apply Z.add_le_mono;[assumption|apply smallZ_ok,A].
   + apply IH;assumption.
Qed.
Lemma room_one s n :
 batchBound<=s -> n<=batchBound ->
 s+4*n<=fin_fgh 2 s /\ n<=fin_fgh 2 s.
Proof.
 intros B N. pose proof batchMin. pose proof (square_budget s ltac:(lia)).
 nia.
Qed.
Lemma room_many s n q :
 batchBound<=s -> n<=batchBound -> q<=s ->
 s+4*(q*n)<=fin_fgh 2 s /\ q*n<=fin_fgh 2 s /\
 s+q*batchBound+batchBound<=fin_fgh 2 s.
Proof.
 intros B N Q. pose proof batchMin. pose proof (square_budget s ltac:(lia)).
 pose proof (Nat.mul_le_mono q s n s Q ltac:(lia)).
 pose proof (Nat.mul_le_mono q s batchBound s Q B). nia.
Qed.
Print Assumptions aligned_light.
