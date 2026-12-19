(** Evaluate the truncated normalized binomial series in Z/(5^960). *)
From Coq Require Import ZArith Lia Ring List.
From PairReturn Require Export ShortWord.
Import ListNotations.
Set Default Goal Selector "!".
Open Scope Z_scope.
Local Notation I := Z.of_nat.
Local Opaque Z.pow.
Definition holds5 a x := (precision5 | value 9 a-x).
Definition add5 := addW 9 false.
Definition sub5 := addW 9 true.
Definition mul5 := shortW.
Definition word5 := toW 9.
Lemma radix_5 : (precision5 | radix 9).
Proof.
  unfold precision5. rewrite radix_formula. change (3*2^(I 9)) with 1536.
  apply p5_dvd;lia.
Qed.
Local Opaque precision5 value radix.
Lemma from_rep5 a x : represents 9 a x -> holds5 a x.
Proof. exact (rep_residue _ _ _ _ radix_5). Qed.
Lemma actual5 a : holds5 a (value 9 a).
Proof. apply from_rep5,rep_exact. Qed.
Lemma word5_ok x : holds5 (word5 x) x.
Proof. apply from_rep5,rep_toW. Qed.
Lemma holds_eq5 a x y : holds5 a x -> x=y -> holds5 a y.
Proof. intros H E. subst y. exact H. Qed.
Lemma holds_diff5 a x y : holds5 a x -> (precision5 | x-y) -> holds5 a y.
Proof.
  intros A B. unfold holds5 in *.
  replace (value 9 a-y) with ((value 9 a-x)+(x-y)) by ring.
  apply Z.divide_add_r;assumption.
Qed.
Lemma add5_ok a b x y : holds5 a x -> holds5 b y -> holds5 (add5 a b) (x+y).
Proof.
  intros X Y. eapply holds_diff5.
  - exact (from_rep5 _ _ (rep_sum _ _ _ _ _ (rep_exact 9 a) (rep_exact 9 b))).
  - replace (value 9 a+value 9 b-(x+y)) with ((value 9 a-x)+(value 9 b-y)) by ring.
    apply Z.divide_add_r;assumption.
Qed.
Lemma sub5_ok a b x y : holds5 a x -> holds5 b y -> holds5 (sub5 a b) (x-y).
Proof.
  intros X Y. eapply holds_diff5.
  - exact (from_rep5 _ _ (rep_sub _ _ _ _ _ (rep_exact 9 a) (rep_exact 9 b))).
  - replace (value 9 a-value 9 b-(x-y)) with ((value 9 a-x)-(value 9 b-y)) by ring.
    apply Z.divide_sub_r;assumption.
Qed.
Lemma mul5_ok a b x y : holds5 a x -> holds5 b y -> holds5 (mul5 a b) (x*y).
Proof.
  intros X Y. eapply holds_diff5.
  - exact (shortW_ok a b).
  - apply congr_mul5;assumption.
Qed.

Definition coeffGood (j:nat) w :=
 exists a, holds5 w a /\ (precision5*125 | I (S (S j))*a-125).
Fixpoint coeffsGood (j:nat) (xs:list word) :=
 match xs with []=>True | x::tail => coeffGood j x /\ coeffsGood (S j) tail end.

Fixpoint seriesW (k:nat) (xs:list word) (q t fall:word) : word :=
 match k with
 | O=>t
 | S i=>
   let factor:=mul5 (hd Empty xs) q in
   let next:=mul5 (mul5 t fall) factor in
   add5 t (seriesW i (tl xs) q next (sub5 fall (oneW 9)))
 end.

Lemma one5_ok : holds5 (oneW 9) 1.
Proof. apply from_rep5,rep_one. Qed.
Lemma series_next5 n j q a t f b z :
  holds5 t (powerTerm n (125*q) j) -> holds5 f (I n-I (S j)) ->
  holds5 b q -> holds5 z a -> (precision5*125 | I (S (S j))*a-125) ->
  holds5 (mul5 (mul5 t f) (mul5 z b)) (powerTerm n (125*q) (S j)).
Proof.
  intros T F B Z0 A.
  eapply holds_diff5;[apply mul5_ok;apply mul5_ok; eassumption|].
  apply Z.divide_opp_r.
  replace (- (powerTerm n (125*q) j*(I n-I (S j))*(a*q)-powerTerm n (125*q) (S j)))
    with (powerTerm n (125*q) (S j)-(I n-I (S j))*q*a*powerTerm n (125*q) j) by ring.
  exact (next_term5 _ _ _ _ A).
Qed.

Lemma series_W_ok n q b k j xs t f :
  holds5 b q -> coeffsGood j xs -> (k<=length xs)%nat ->
  holds5 t (powerTerm n (125*q) j) -> holds5 f (I n-I (S j)) ->
  holds5 (seriesW k xs b t f)
    (partial5 n (125*q) (j+S k) - partial5 n (125*q) j).
Proof.
  revert j xs t f. induction k as [|k IH];intros j xs t f B C L T F.
  - cbn [seriesW]. rewrite Nat.add_1_r. cbn [partial5].
    eapply holds_eq5;[exact T|ring].
  - destruct xs as [|z tail];[cbn in L;lia|].
    destruct C as [[a [Z0 A]] C]. cbn [length] in L.
    pose proof (series_next5 _ _ _ _ _ _ _ _ T F B Z0 A) as N.
    assert (M:holds5 (sub5 f (oneW 9)) (I n-I (S (S j)))).
    { eapply holds_eq5;[exact (sub5_ok _ _ _ _ F one5_ok)|lia]. }
    specialize (IH (S j) tail _ _ B C ltac:(lia) N M).
    cbn [seriesW hd tl]. eapply holds_eq5;[exact (add5_ok _ _ _ _ T IH)|].
    replace (j+S (S k))%nat with (S j+S k)%nat by lia.
    rewrite (Nat.add_succ_l j (S k)). cbn [partial5]. ring.
Qed.

Definition series5 k xs q u := seriesW k xs q u (sub5 u (oneW 9)).
Lemma series5_ok n q b k xs u :
  holds5 b q -> coeffsGood 0 xs -> (k<=length xs)%nat -> holds5 u (I n) ->
  holds5 (series5 k xs b u) (partial5 n (125*q) (S k)).
Proof.
  intros B C L U. unfold series5.
  assert (H:holds5 u (powerTerm n (125*q) 0)) by (rewrite term0_5;assumption).
  eapply holds_eq5;[exact (series_W_ok n q b k 0 xs _ _ B C L H (sub5_ok _ _ _ _ U one5_ok))|].
  rewrite Nat.add_0_l. cbn [partial5]. ring.
Qed.
