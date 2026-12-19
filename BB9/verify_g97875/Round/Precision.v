(** Precision is stored as the exponents at 2, 3 and 5. Changes in
    precision only require arithmetic on the three small exponents. *)
From Coq Require Export ZArith Lia Ring List Bool.
Export ListNotations.
Set Default Goal Selector "!".
Open Scope Z_scope.

Record prec := Prec { bits:N; threes:N; fives:N }.
Definition amount a := 2^Z.of_N (bits a)*3^Z.of_N (threes a)*5^Z.of_N (fives a).
Definition prim := Prec 1803 351 1051.
Definition factorM := amount prim.
Definition no_prec := Prec 0 0 0.
Definition reduce a b :=
 Prec (N.min (bits a) (bits b)) (N.min (threes a) (threes b)) (N.min (fives a) (fives b)).
Definition increase a b :=
 Prec (bits a+bits b) (threes a+threes b) (fives a+fives b).
Definition decrease a b :=
 Prec (bits a-bits b) (threes a-threes b) (fives a-fives b).
Definition contains a b :=
 (bits b<=?bits a)%N && (threes b<=?threes a)%N && (fives b<=?fives a)%N.

Lemma amount_pos a : 0<amount a.
Proof. unfold amount. repeat apply Z.mul_pos_pos;apply Z.pow_pos_nonneg;lia. Qed.
Lemma precision_add a b : amount (increase a b)=amount a*amount b.
Proof.
  unfold amount,increase. cbn [bits threes fives].
  rewrite !N2Z.inj_add,!Z.pow_add_r by lia. ring.
Qed.
Lemma precision_sub a b : contains a b=true ->
 amount a=amount b*amount (decrease a b).
Proof.
  unfold contains. rewrite !andb_true_iff,!N.leb_le.
  intros [[A B] C]. rewrite <-precision_add. f_equal.
  destruct a,b. unfold increase,decrease. cbn [bits threes fives] in *. f_equal;lia.
Qed.
Lemma precision_divides a b : contains a b=true -> (amount b | amount a).
Proof. intros E. rewrite (precision_sub a b E). apply Z.divide_factor_l. Qed.
Lemma reduce_left a b : contains a (reduce a b)=true.
Proof. unfold contains,reduce. cbn [bits threes fives]. rewrite !andb_true_iff,!N.leb_le. lia. Qed.
Lemma reduce_right a b : contains b (reduce a b)=true.
Proof. unfold contains,reduce. cbn [bits threes fives]. rewrite !andb_true_iff,!N.leb_le. lia. Qed.

Fixpoint count (fuel:nat) (p z:Z) : N :=
 match fuel with
 | O=>0%N
 | S m=>let '(q,r):=Z.div_eucl z p in
     if r=?0 then N.succ (count m p q) else 0%N
 end.
Definition estimate z := Prec (count 16 2 z) (count 16 3 z) (count 16 5 z).
Definition gain z :=
 let p:=estimate z in
 if z mod amount p=?0 then p else no_prec.
Lemma gain_ok z : (amount (gain z) | z).
Proof.
  unfold gain. destruct (z mod amount (estimate z) =? 0) eqn:E.
  - apply Z.mod_divide;[pose proof (amount_pos (estimate z));lia|apply Z.eqb_eq,E].
  - change (1|z). apply Z.divide_1_l.
Qed.
Definition divisor k a :=
 let b:=estimate k in
 if (0<?k) && (k=?amount b) && contains a b then Some (decrease a b) else None.
Lemma divisor_ok k a b : divisor k a=Some b -> 0<k /\ amount a=k*amount b.
Proof.
  unfold divisor. destruct (_&&_) eqn:E;[|discriminate].
  rewrite !andb_true_iff,Z.ltb_lt,Z.eqb_eq in E.
  destruct E as [[D Y] U]. intro H. injection H as <-.
  split;[exact D|]. rewrite (precision_sub _ _ U). congruence.
Qed.
Definition whole_div x d :=
 let '(q,r):=Z.div_eucl x d in if r=?0 then Some q else None.
Lemma whole_ok x d q : 0<d -> whole_div x d=Some q -> x=d*q.
Proof.
  intros D. pose proof (Z.div_eucl_eq x d ltac:(lia)) as E.
  unfold whole_div. destruct (Z.div_eucl x d) as [t r]. cbn zeta in E.
  destruct (r=?0) eqn:R;[|discriminate]. intro J. injection J as <-.
  apply Z.eqb_eq in R. lia.
Qed.

(** H is 1 in the residue test. It can also be arbitrarily large
    when we follow the derivatives at the three pulse centers. *)
Definition fits H p x := (H*amount p | x).
Lemma fits_zero H p : fits H p 0.
Proof. apply Z.divide_0_r. Qed.
Lemma fits_lose H p t x : fits H p x -> contains p t=true -> fits H t x.
Proof.
  intros U E. eapply Z.divide_trans;[|exact U].
  apply Z.mul_divide_mono_l,precision_divides,E.
Qed.
Lemma fits_add H p t x y : fits H p x -> fits H t y -> fits H (reduce p t) (x+y).
Proof.
  intros U V. apply Z.divide_add_r;
   [exact (fits_lose _ _ _ _ U (reduce_left p t))|exact (fits_lose _ _ _ _ V (reduce_right p t))].
Qed.
Lemma fits_gain H p x k : fits H p x -> fits H (increase p (gain k)) (k*x).
Proof.
  intros [a E]. destruct (gain_ok k) as [b F].
  unfold fits. rewrite precision_add. exists (a*b). rewrite E.
  rewrite F at 1. ring.
Qed.
Lemma fits_div H p t x k : divisor k p=Some t -> fits H p (k*x) -> fits H t x.
Proof.
  intros D A. destruct (divisor_ok _ _ _ D) as [L E].
  apply (proj1 (Z.mul_divide_cancel_l _ _ k ltac:(lia))).
  unfold fits in A. rewrite E in A. replace (k*(H*amount t)) with (H*(k*amount t)) by ring.
  exact A.
Qed.
Lemma fits_factor H p x : fits H p x -> (H|x).
Proof. intro A. eapply Z.divide_trans;[apply Z.divide_factor_l|exact A]. Qed.
Definition congr p x y := fits 1 p (x-y).
Lemma congr_div p t x y k : divisor k p=Some t -> congr p x (k*y) ->
 exists a, x=k*a /\ congr t a y.
Proof.
  intros D V. destruct (divisor_ok _ _ _ D) as [L E].
  destruct V as [a V]. rewrite E in V.
  exists (y+a*amount t). split;[nia|].
  unfold congr. apply (fits_div _ _ _ _ _ D).
  replace (k*(y+a*amount t-y)) with (x-k*y) by nia.
  exists a. rewrite E. exact V.
Qed.
Lemma congr_parity p x y : (0<bits p)%N -> congr p x y -> Z.odd x=Z.odd y.
Proof.
  intros U E. assert (D:contains p (Prec 1 0 0)=true).
  { unfold contains. cbn [bits threes fives]. rewrite !andb_true_iff,!N.leb_le. lia. }
  destruct (fits_lose _ _ _ _ E D) as [a H].
  change (x-y=a*2) in H. replace x with (y+a*2) by lia.
  rewrite Z.odd_add,Z.odd_mul. change (Z.odd 2) with false.
  destruct (Z.odd y),(Z.odd a);reflexivity.
Qed.
Print Assumptions congr_div.
