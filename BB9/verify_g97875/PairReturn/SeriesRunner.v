(** Fixed-precision pulse transport. A state at t contains
    (5^(2*t-1), deriv(2*t+1), normalized defect) modulo 5^960. *)
From Coq Require Import ZArith Lia Ring List.
From PairReturn Require Export SeriesTable PowerData PulseCong.
Set Default Goal Selector "!".
Open Scope Z_scope.
Local Notation I := Z.of_nat.
Definition fiveW a :=
 let b:=add5 a a in add5 a (add5 b b).
Definition dLiftW m d :=
 let s:=mul5 m d in
 let a:=add5 (word5 125) (fiveW (fiveW (fiveW s))) in
 let b:=add5 (word5 50) (mul5 s a) in
 let c:=add5 (word5 10) (mul5 s b) in
 add5 d (mul5 (mul5 d s) c).

Definition firstD5 :=
 dLiftW (word5 25) (dLiftW (word5 5) (dLiftW (word5 1) (word5 3))).
Record pulseState := MkPulse { scaleW : word; derivW : word; unitW : word }.
Definition initW5 := MkPulse (word5 5) firstD5 (word5 pulseStart).
Definition factorW := word5 pulseFactor.
Definition terms5 (t:nat) := (959/(2*t+2))%nat.
Definition advanceW5 t w :=
 let m:=scaleW w in let d:=derivW w in let u:=unitW w in
 let m2:=fiveW (fiveW m) in
 let d2:=dLiftW (fiveW m2) (dLiftW m2 d) in
 let poly:=series5 (terms5 t) coeffTable (mul5 m d) u in
 MkPulse m2 d2 (mul5 (mul5 factorW d) poly).
Fixpoint runW5 (n first:nat) w : pulseState :=
 match n with
 | O=>w
 | S i=>runW5 i (S first) (advanceW5 first w)
 end.
Definition finishW5 w :=
 let u:=unitW w in let b:=add5 u u in (add5 b b, mul5 factorW (derivW w)).
Definition pulseResult := finishW5 (runW5 479 1 initW5).

Local Opaque value radix precision5 Z.pow Nat.pow Nat.iter coeffTable word5 mul5 add5.
Lemma fiveW_ok a x : holds5 a x -> holds5 (fiveW a) (5*x).
Proof.
  intros H. pose proof (add5_ok _ _ _ _ H H) as D.
  unfold fiveW. eapply holds_eq5;[exact (add5_ok _ _ _ _ H (add5_ok _ _ _ _ D D))|ring].
Qed.
Lemma dLiftW_ok m d a b :
 holds5 m a -> holds5 d b -> holds5 (dLiftW m d) (nextD5 a b).
Proof.
  intros M D. pose proof (mul5_ok _ _ _ _ M D) as S0.
  assert (A:holds5 (fiveW (fiveW (fiveW (mul5 m d)))) (a*b*125)).
  { eapply holds_eq5;[apply fiveW_ok,fiveW_ok,fiveW_ok;exact S0|ring]. }
  unfold dLiftW,nextD5.
  repeat first [exact A | exact D | exact S0 | apply word5_ok | apply add5_ok | apply mul5_ok].
Qed.
Lemma firstD_ok : holds5 firstD5 (D5 1).
Proof.
  unfold firstD5.
  assert (N:forall i:nat, holds5 (word5 (5^I i)) (5^I i)) by (intro;apply word5_ok).
  assert (H0:holds5 (word5 3) (I (deriv 0))) by (exact (word5_ok 3)).
  pose proof (dLiftW_ok _ _ _ _ (N 0%nat) H0) as H1. rewrite nextD5_ok in H1.
  pose proof (dLiftW_ok _ _ _ _ (N 1%nat) H1) as H2. rewrite nextD5_ok in H2.
  pose proof (dLiftW_ok _ _ _ _ (N 2%nat) H2) as H3. rewrite nextD5_ok in H3.
  exact H3.
Qed.
Lemma terms5_spec t : (1<=t)%nat ->
 (terms5 t<=239)%nat /\ (960<=(2*t+2)*S (terms5 t))%nat.
Proof.
  intros T. unfold terms5.
  pose proof (Nat.div_mod 959 (2*t+2) ltac:(lia)).
  pose proof (Nat.mod_upper_bound 959 (2*t+2) ltac:(lia)). nia.
Qed.

Definition M5 (t:nat) := 5^(2*I t-1).
Definition state5_ok (t:nat) w :=
 (1<=t)%nat /\ holds5 (scaleW w) (M5 t) /\ holds5 (derivW w) (D5 t) /\
 forall u, defect t base5 u -> holds5 (unitW w) (I u).

Lemma scales5 t : (1<=t)%nat ->
  5*(5*M5 t)=5^(2*I t+1) /\ M5 (S t)=5*(5*M5 t) /\
  Z5 t=125*(M5 t*D5 t).
Proof.
  intros T. unfold M5,Z5.
  assert (A:5*(5*5^(2*I t-1))=5^(2*I t+1)).
  { rewrite <-!Z.pow_succ_r by lia. f_equal;lia. }
  split;[exact A|]. split;[rewrite A;f_equal;lia|].
  rewrite Z.mul_assoc.
  replace (5^(2*I t+2)) with (125*5^(2*I t-1));[reflexivity|].
  change (5^3*5^(2*I t-1)=5^(2*I t+2)). rewrite <-Z.pow_add_r by lia. f_equal;lia.
Qed.
Lemma advance_ok5 t w :
 (precision5|pulseFactor-F5 t) ->
 state5_ok t w -> state5_ok (S t) (advanceW5 t w).
Proof.
  intros F [T [M [D U]]].
  pose proof (scales5 t T) as [A [B C]].
  pose proof (fiveW_ok _ _ (fiveW_ok _ _ M)) as M2.
  unfold state5_ok,advanceW5. cbn [scaleW derivW unitW].
  split;[lia|]. split;[rewrite B;exact M2|].
  rewrite A in M2. split.
  - rewrite <-jump_deriv5. apply dLiftW_ok;[apply fiveW_ok;exact M2|].
    now apply dLiftW_ok.
  - intros v V.
    pose proof (terms5_spec t T) as [N R].
    destruct (pulse_defect t base5) as [b H].
    + unfold base5. rewrite Nat.iter_succ. apply pulse_four.
    + set (u:=(5*b+1)%nat) in *. change (defect t base5 u) in H.
      pose proof (series5_ok _ _ _ (terms5 t) coeffTable _ (mul5_ok _ _ _ _ M D)
                    coeff_ok ltac:(rewrite coeff_length;exact N) (U _ H)) as S0.
      rewrite <-C in S0.
      assert (E:holds5 factorW (F5 t)) by
        (eapply holds_diff5;[apply word5_ok|exact F]).
      eapply holds_diff5.
      * exact (mul5_ok _ _ _ _ (mul5_ok _ _ _ _ E D) S0).
      * apply diff_sym5. exact (polynomial5 _ _ _ _ R H V).
Qed.

Lemma initial_ok5 :
 (forall u, defect 1 base5 u -> (precision5|I u-pulseStart)) -> state5_ok 1 initW5.
Proof.
  intros H. split;[lia|]. split;[exact (word5_ok 5)|].
  split;[exact firstD_ok|]. intros u U.
  eapply holds_diff5;[exact (word5_ok pulseStart)|apply diff_sym5,H,U].
Qed.
Lemma run_ok5 n i w :
 (forall t, (precision5|pulseFactor-F5 t)) ->
 state5_ok i w -> state5_ok (n+i) (runW5 n i w).
Proof.
  intros F. revert i w. induction n as [|n IH];intros i w H.
  - exact H.
  - cbn [runW5]. replace (S n+i)%nat with (n+S i)%nat by lia.
    apply IH,advance_ok5;[apply F|exact H].
Qed.

Lemma result5_ok :
 (forall u, defect 1 base5 u -> (precision5|I u-pulseStart)) ->
 (forall t, (precision5|pulseFactor-F5 t)) ->
 (forall u, defect 480 base5 u -> holds5 (fst pulseResult) (I (4*u))) /\
  holds5 (snd pulseResult) (I (slope 480)).
Proof.
  intros H F.
  pose proof (run_ok5 479 1 _ F (initial_ok5 H)) as R.
  set (w:=runW5 479 1 initW5) in *.
  change (state5_ok 480 w) in R. destruct R as [_ [_ [D U]]].
  unfold pulseResult,finishW5. fold w. cbn [fst snd].
  split.
  - intros u P. pose proof (add5_ok _ _ _ _ (U _ P) (U _ P)) as T.
    eapply holds_eq5;[exact (add5_ok _ _ _ _ T T)|].
    rewrite Nat2Z.inj_mul. change (I 4) with 4;ring.
  - assert (E:holds5 factorW (F5 480)) by (eapply holds_diff5;[apply word5_ok|apply F]).
    eapply holds_diff5;[exact (mul5_ok _ _ _ _ E D)|apply diff_sym5,slope5].
Qed.
