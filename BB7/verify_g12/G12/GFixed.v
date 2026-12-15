(** A single fixed point suffices: each application of E lifts the
    congruence by one power of 15, after an initial size threshold. *)
From G12 Require Export GPower.
Set Default Goal Selector "!".
Open Scope Z_scope.

Definition wideMod := 2^160 * level15 48.
Definition qWide := 71429082655882300633222016751308490695889332691096823267458107996263450984689542615857093418672032055296.
Definition fixedPos := 2857163306235292025328880670052339627835573307643872930698324319850538039387581704634283736746881282211832%positive.
Definition fixedArg := Z.pos fixedPos.
Lemma fixed_repr : fixedArg = 40*qWide-8.
Proof. reflexivity. Qed.
Lemma fixed_large : 160<=fixedArg.
Proof. discriminate. Qed.
Lemma wide_factor : wideMod = Mz*3^32.
Proof. reflexivity. Qed.
Lemma wide_gap : qWide = Qz+Mz*319576975879474.
Proof. reflexivity. Qed.
Lemma wide_nonzero : wideMod<>0.
Proof. discriminate. Qed.
Lemma fixed_computation : pow2mod wideMod fixedPos = qWide.
Proof. vm_compute. reflexivity. Qed.
Lemma mod_sub_divides : forall m a b, m<>0 -> a mod m=b -> (m|a-b).
Proof.
  intros m a b H J. rewrite Z.mod_eq in J by exact H. exists (a/m). rewrite <-J. ring.
Qed.
Lemma fixed_residue : (wideMod | 2^fixedArg-qWide).
Proof.
  apply mod_sub_divides; [apply wide_nonzero|].
  unfold fixedArg. rewrite <-pow2mod_ok by exact wide_nonzero. apply fixed_computation.
Qed.
Local Opaque fixedArg qWide.

Definition stepZ (x:Z) := 40*2^x-8.
Lemma stepZ_base : forall x, 0<=x -> 32<=stepZ x.
Proof.
  intros x H. unfold stepZ. pose proof (Z.pow_pos_nonneg 2 x ltac:(lia) H). lia.
Qed.
Lemma stepZ_large : forall x, 3<=x -> 160<=stepZ x.
Proof.
  intros x H. unfold stepZ. pose proof (Z.pow_le_mono_r 2 3 x ltac:(lia) H). lia.
Qed.
Lemma stepZ_four : forall x, (4 | stepZ x - fixedArg).
Proof. intros x. exists (10*(2^x-qWide)). unfold stepZ. rewrite fixed_repr. ring. Qed.

Lemma stepZ_lift : forall i x, (S i<=48)%nat -> 160<=x ->
   (4*level15 i | x-fixedArg) ->
   (4*level15 (S i) | stepZ x-fixedArg).
Proof.
  intros i x L H K.
  pose proof (power_lift i x fixedArg H fixed_large K) as J.
  assert (A : (level15 (S i) | 2^x-2^fixedArg)).
  { eapply Z.divide_trans; [|exact J]. apply Z.divide_mul_r,Z.divide_refl. }
  assert (B : (level15 (S i) | 2^fixedArg-qWide)).
  { eapply Z.divide_trans; [|exact fixed_residue].
    unfold wideMod. apply Z.divide_mul_r,level15_div,L. }
  pose proof (Z.divide_add_r _ _ _ A B) as [k T].
  replace (2^x-2^fixedArg+(2^fixedArg-qWide)) with (2^x-qWide) in T by ring.
  exists (10*k). unfold stepZ. rewrite fixed_repr.
  replace (40*2^x-8-(40*qWide-8)) with (40*(2^x-qWide)) by ring. rewrite T. ring.
Qed.

Lemma stepZ_tower : forall i x, (i<=48)%nat -> 160<=x -> (4 | x-fixedArg) ->
    160<=Nat.iter i stepZ x /\ (4*level15 i | Nat.iter i stepZ x-fixedArg).
Proof.
  induction i as [|i I]; intros x L H K.
  - split; assumption.
  - destruct (I x ltac:(lia) H K) as [T U]. rewrite Nat.iter_succ. split.
    + apply stepZ_large. lia.
    + apply stepZ_lift; [exact L|exact T|exact U].
Qed.
Lemma divide_chain : forall d a b c, (d|a-b+(b-c)) -> (d|a-c).
Proof. intros d a b c H. replace (a-c) with (a-b+(b-c)) by ring. exact H. Qed.
Lemma stabilize : forall x, 0<=x ->
    (wideMod | 2^(Nat.iter 50 stepZ x)-qWide).
Proof.
  intros x H.
  pose proof (stepZ_base x H) as H1.
  pose proof (stepZ_large (stepZ x) ltac:(lia)) as H2.
  pose proof (stepZ_large (stepZ (stepZ x)) ltac:(lia)) as H3.
  pose proof (stepZ_tower 47 _ ltac:(lia) H3 (stepZ_four _)) as [J K].
  pose proof (power_lift 47 _ _ J fixed_large K) as D.
  pose proof (Z.divide_add_r wideMod _ _ D fixed_residue) as T.
  replace (50%nat) with (47+3)%nat by reflexivity. rewrite Nat.iter_add.
  exact (divide_chain _ _ _ _ T).
Qed.

Lemma shrink_modulus : forall y, (wideMod | y-qWide) ->
    exists t, y=Qz+Mz*t.
Proof.
  intros y [k K]. exists (k*3^32+319576975879474).
  replace y with (y-qWide+qWide) by ring. rewrite K,wide_factor,wide_gap. ring.
Qed.
Theorem fixed_fifty : forall x, 0<=x ->
    exists t, 2^(Nat.iter 50 stepZ x)=Qz+Mz*t.
Proof.
  intros x H. exact (shrink_modulus _ (stabilize _ H)).
Qed.
