(** An exact short product modulo 5^960.
    Our representation has 512 base-125 digits. Keep the lower 256
    and the next 64. Both cross products thus need only 64 digits. *)
From Coq Require Import ZArith Lia Ring.
From PairReturn Require Export PulsePolynomial.
Set Default Goal Selector "!".
Open Scope Z_scope.
Definition trim6 x := low (low x).
Definition lift6 x := couple (couple x Empty) Empty.
Definition shortW x y :=
  let a:=low x in let b:=high x in let c:=low y in let d:=high y in
  let p:=fullW 8 a c in
  let q:=timesW 6 (trim6 a) (trim6 d) in
  let r:=timesW 6 (trim6 b) (trim6 c) in
  let s:=addW 6 false (trim6 (high p)) (addW 6 false q r) in
  couple (low p) (lift6 s).

Local Opaque Z.pow.
Lemma splitW h w :
  value (S h) w = value h (low w)+radix h*value h (high w).
Proof. reflexivity. Qed.
Lemma precision_split : precision5=radix 8*radix 6.
Proof.
  change (5^960=radix 8*radix 6). rewrite !radix_formula.
  change (5^960=5^768*5^192). rewrite <- Z.pow_add_r by lia. reflexivity.
Qed.
Lemma radix_drop j k : (j<=k)%nat -> (radix j | radix k).
Proof.
  rewrite !radix_formula. intros H. apply p5_dvd.
  - apply Z.mul_nonneg_nonneg;[lia|apply Z.pow_nonneg;lia].
  - apply Z.mul_le_mono_nonneg_l;[lia|apply Z.pow_le_mono_r;lia].
Qed.
Local Opaque value radix fullW timesW.
Lemma trim6_ok x : represents 6 (trim6 x) (value 8 x).
Proof.
  unfold trim6,represents.
  rewrite (splitW 7 x),(splitW 6 (low x)).
  replace (value 6 (low (low x))-(value 6 (low (low x))+
      radix 6*value 6 (high (low x))+radix 7*value 7 (high x))) with
     (- (radix 6*value 6 (high (low x))+radix 7*value 7 (high x))) by ring.
  apply Z.divide_opp_r,Z.divide_add_r.
  - apply Z.divide_factor_l.
  - apply Z.divide_mul_l,radix_drop;lia.
Qed.
Lemma lift6_ok x : value 8 (lift6 x)=value 6 x.
Proof.
  unfold lift6. rewrite (pair_val 7),(pair_val 6),!empty_zero. ring.
Qed.
Lemma combine_short (a b c d l h t m n:Z) :
  l+m*h=a*c -> (n|m) -> (n|t-(h+(a*d+b*c))) ->
  (m*n|l+m*t-(a+m*b)*(c+m*d)).
Proof.
  intros H [k K0] [j J0].
  exists (j-k*b*d).
  replace (l+m*t-(a+m*b)*(c+m*d)) with
    (l+m*h-a*c + m*(t-(h+(a*d+b*c))-m*b*d)) by ring.
  rewrite H,J0,K0. ring.
Qed.
Lemma shortW_ok x y : (precision5 | value 9 (shortW x y)-value 9 x*value 9 y).
Proof.
  unfold shortW. rewrite precision_split,(pair_val 8),lift6_ok.
  rewrite (splitW 8 x),(splitW 8 y).
  apply combine_short with (h:=value 8 (high (fullW 8 (low x) (low y)))).
  - rewrite <-(splitW 8). apply fullW_ok.
  - apply radix_drop;lia.
  - apply rep_sum;[apply trim6_ok|apply rep_sum; apply rep_times;apply trim6_ok].
Qed.
Print Assumptions shortW_ok.
