(** Binary powering for small exponents, with a checked binomial shortcut
    for large ones. If the divisibility test fails, ordinary powering still
    gives a correct answer. *)
From Coq Require Import ZArith Lia Ring List.
From PairReturn Require Export SeriesTable PulseCong.
Set Default Goal Selector "!".
Open Scope Z_scope.
Local Notation I := Z.of_nat.
Fixpoint rawPos (a:word) (p:positive) :=
  match p with
  | xH => a
  | xO q => let b:=rawPos a q in mul5 b b
  | xI q => let b:=rawPos a q in mul5 (mul5 b b) a
  end.
Definition rawSwing (a z:Z) :=
  match z with
  | Zpos p => rawPos (word5 a) p
  | Z0 => oneW 9
  | Zneg _ => Empty
  end.
Definition swingStride := 4*5^23.
Definition swingCoeffs := table5 0 (firstn 39 adjustments).
Definition binSwing (s e:Z) :=
  let t:=series5 39 swingCoeffs (word5 (s/125)) (word5 e) in
  add5 (oneW 9) (mul5 (word5 s) t).
Definition powW (a z:Z) :=
  let s:=value 9 (rawSwing a swingStride)-1 in
  if (s mod (5^24) =? 0) then
    mul5 (rawSwing a (z mod swingStride)) (binSwing s (z/swingStride))
  else rawSwing a z.

Local Transparent precision5.
Local Opaque value radix mul5 word5 add5 Nat.pow Nat.iter Z.pow.
Lemma rawPos_ok a p : holds5 (rawPos (word5 a) p) (a^Z.pos p).
Proof.
  induction p as [p IH|p IH|]; cbn [rawPos].
  - rewrite Pos2Z.inj_xI,Z.pow_add_r by lia.
    rewrite Z.pow_twice_r,Z.pow_1_r.
    apply mul5_ok;[apply mul5_ok;exact IH|apply word5_ok].
  - rewrite Pos2Z.inj_xO,Z.pow_twice_r. apply mul5_ok;exact IH.
  - rewrite Z.pow_1_r. apply word5_ok.
Qed.
Lemma rawSwing_ok a z : holds5 (rawSwing a z) (a^z).
Proof.
  destruct z as [|p|p]; cbn [rawSwing].
  - rewrite Z.pow_0_r. apply one5_ok.
  - apply rawPos_ok.
  - rewrite Z.pow_neg_r by lia. apply from_rep5,rep_zero.
Qed.
Lemma swingGood : coeffsGood 0 swingCoeffs.
Proof. apply table5_good. vm_compute. reflexivity. Qed.
Lemma swingLength : (39<=length swingCoeffs)%nat.
Proof. unfold swingCoeffs. rewrite table5_length. apply Nat.le_refl. Qed.
Lemma smallSwing s : (5^24|s) -> 125*(s/125)=s /\ (precision5 | s^I 40).
Proof.
  intros H. split.
  - assert (D:(125|s)).
    { change 125 with (5^3). eapply Z.divide_trans;[|exact H]. apply p5_dvd;lia. }
    apply Z.mod_divide in D;[|lia].
    pose proof (Z.div_mod s 125 ltac:(lia)). lia.
  - destruct H as [k ->]. rewrite Z.pow_mul_l.
    apply Z.divide_mul_r. change precision5 with (5^960).
    rewrite <- Z.pow_mul_r by lia. apply Z.divide_refl.
Qed.
Lemma binTail5 (p s k t d:Z) :
  1+s*p-(1+s*(p+k*d*t)) = -s*k*t*d.
Proof. ring. Qed.
Lemma binSwing_ok s e : (5^24|s) -> 0<=e -> holds5 (binSwing s e) ((1+s)^e).
Proof.
  intros H E. destruct (smallSwing _ H) as [D T].
  pose proof (Z2Nat.id e E) as Ev.
  pose proof (series5_ok (Z.to_nat e) _ _ _ _ _ (word5_ok (s/125))
     swingGood swingLength (holds_eq5 _ _ _ (word5_ok e) (eq_sym Ev))) as P.
  rewrite D in P.
  destruct (truncated5 (Z.to_nat e) s 40) as [t G]. rewrite Ev in G.
  unfold binSwing. eapply holds_diff5.
  - exact (add5_ok _ _ _ _ one5_ok (mul5_ok _ _ _ _ (word5_ok s) P)).
  - rewrite G. destruct T as [k Tk]. rewrite Tk. exists (-s*k*t). apply binTail5.
Qed.
Lemma stride_pos : 0<swingStride.
Proof. unfold swingStride. apply Z.mul_pos_pos;[lia|apply Z.pow_pos_nonneg;lia]. Qed.
Local Opaque swingStride.
Lemma powW_ok a z : 0<=z -> holds5 (powW a z) (a^z).
Proof.
  intros H. unfold powW.
  set (s:=value 9 (rawSwing a swingStride)-1).
  destruct (s mod 5^24 =? 0) eqn:T;[|apply rawSwing_ok].
  apply Z.eqb_eq in T. apply Z.mod_divide in T;[|apply Z.neq_sym,Z.lt_neq,Z.pow_pos_nonneg;lia].
  pose proof stride_pos as L.
  pose proof (Z.div_pos z swingStride H L) as E.
  pose proof (Z.mod_pos_bound z swingStride L) as M.
  assert (B:(precision5|1+s-a^swingStride)).
  { unfold s. replace (1+(value 9 (rawSwing a swingStride)-1)) with
     (value 9 (rawSwing a swingStride)) by ring. exact (rawSwing_ok _ _). }
  pose proof (congr_pow5 _ _ _ (Z.to_nat (z/swingStride)) B) as R.
  rewrite Z2Nat.id in R by exact E.
  eapply holds_eq5.
  - exact (mul5_ok _ _ _ _ (rawSwing_ok a (z mod swingStride))
       (holds_diff5 _ _ _ (binSwing_ok _ _ T E) R)).
  - rewrite <- Z.pow_mul_r by lia. rewrite <- Z.pow_add_r by lia.
    f_equal. pose proof (Z.div_mod z swingStride ltac:(lia)). lia.
Qed.
Theorem pow_swing a z x : 0<=z -> value 9 (powW a z)=x -> (5^960 | a^z-x).
Proof. intros H <-. apply diff_sym5. exact (powW_ok a z H). Qed.
Theorem pow_swing_mod a z x : 0<=z -> value 9 (powW a z) mod 5^960=x ->
  (5^960 | a^z-x).
Proof.
  intros H <-. rewrite Z.mod_eq by (apply Z.neq_sym,Z.lt_neq,Z.pow_pos_nonneg;lia).
  destruct (pow_swing a z _ H eq_refl) as [k E].
  exists (k+value 9 (powW a z)/5^960).
  replace (a^z-(value 9 (powW a z)-5^960*(value 9 (powW a z)/5^960))) with
    ((a^z-value 9 (powW a z))+5^960*(value 9 (powW a z)/5^960)) by ring.
  rewrite E. ring.
Qed.
Print Assumptions pow_swing_mod.
