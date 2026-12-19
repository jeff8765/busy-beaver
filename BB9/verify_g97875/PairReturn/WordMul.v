(** Karatsuba products, reducing only at the requested radix. *)
From Coq Require Import ZArith Lia Ring Bool.
From PairReturn Require Export WordBase.
Set Default Goal Selector "!".
Open Scope Z_scope.

Definition shiftW t :=
 couple (couple Empty (low t)) (couple (high t) Empty).
Lemma shiftW_value k t :
 value (S (S k)) (shiftW t) = radix k*value (S k) t.
Proof.
  unfold shiftW. rewrite !pair_val,!empty_zero.
  cbn [value radix]. ring.
Qed.

Definition assembleW (k:nat) s p q t :=
 let plus:=addW (S (S k)) false in
 let x:=plus (couple p q) (shiftW p) in
 let y:=plus x (shiftW q) in
 addW (S (S k)) s y (shiftW t).
Lemma assembleW_ok k s p q t :
 let r:=radix k in
 let P:=value (S k) p in let Q:=value (S k) q in let T:=value (S k) t in
 (radix (S (S k)) |
 value (S (S k)) (assembleW k s p q t) -
 (P+r*r*Q+r*(P+Q+signD s*T))).
Proof.
  cbv zeta. unfold assembleW.
  set (h:=S (S k)).
  pose proof (addW_ok h false (couple p q) (shiftW p)) as A.
  set (x:=addW h false (couple p q) (shiftW p)) in *.
  pose proof (addW_ok h false x (shiftW q)) as B.
  set (y:=addW h false x (shiftW q)) in *.
  pose proof (addW_ok h s y (shiftW t)) as C.
  pose proof (Z.divide_add_r _ _ _ (Z.divide_add_r _ _ _ A B) C) as D.
  unfold h in *. rewrite pair_val,!shiftW_value in D.
  cbn [radix signD] in D.
  match type of D with (_|?w) => match goal with |- (_|?v) => replace v with w by ring end end.
  exact D.
Qed.

Lemma value_unique h w z : 0<=z<radix h ->
 (radix h|value h w-z) -> value h w=z.
Proof.
  intros Z0 [a A]. pose proof (value_range h w) as W.
  destruct (Z_lt_ge_dec a 0);[nia|].
  destruct (Z.eq_dec a 0);nia.
Qed.

Fixpoint fullW (h:nat) (x y:word) : word :=
 if (isEmpty x || isEmpty y)%bool then Empty else
 match h with
 | O =>
   let '(a,b):=productD (getD x) (getD y) in couple (atom a) (atom b)
 | S k =>
   let a:=low x in let b:=high x in let c:=low y in let d:=high y in
   let '(e,u):=distance k a b in let '(f,v):=distance k d c in
   assembleW k (xorb u v) (fullW k a c) (fullW k b d) (fullW k e f)
 end.

Lemma assembleW_identity (a b c d e f r:Z) (u v:bool) :
 e=signD u*(a-b) -> f=signD v*(d - c) ->
 a*c+r*r*(b*d)+r*(a*c+b*d+signD (xorb u v)*(e*f))=(a+r*b)*(c+r*d).
Proof.
  intros E F. rewrite E,F. destruct u,v;cbn [xorb signD];ring.
Qed.

Lemma fullW_ok h x y : value (S h) (fullW h x y)=value h x*value h y.
Proof.
  revert x y. induction h as [|k I];intros x y; cbn [fullW];
  destruct (isEmpty x || isEmpty y)%bool eqn:A.
  all: try (apply orb_true_iff in A;destruct A as [A|A];
      apply isEmpty_eq in A;subst;rewrite !empty_zero;ring).
  - pose proof (productD_ok (getD x) (getD y)) as H.
    destruct (productD (getD x) (getD y)) as [a b].
    rewrite pair_val. cbn [value]. rewrite !get_atom. exact H.
  - pose proof (distance_ok k (low x) (high x)) as E.
    pose proof (distance_ok k (high y) (low y)) as F.
    destruct (distance k (low x) (high x)) as [e u].
    destruct (distance k (high y) (low y)) as [f v].
    cbn [fst snd] in E,F.
    apply value_unique.
    + pose proof (value_range (S k) x).
      pose proof (value_range (S k) y).
      change (0 <= value (S k) x * value (S k) y < radix (S k)*radix (S k)). nia.
    + pose proof (assembleW_ok k (xorb u v) (fullW k (low x) (low y))
                (fullW k (high x) (high y)) (fullW k e f)) as A0.
      cbv zeta in A0. rewrite !I in A0.
      rewrite (assembleW_identity _ _ _ _ _ _ (radix k) u v E F) in A0.
      exact A0.
Qed.

Fixpoint timesW (h:nat) (x y:word) : word :=
 if (isEmpty x || isEmpty y)%bool then Empty else
 match h with
 | O => atom (fst (productD (getD x) (getD y)))
 | S k =>
   let a:=low x in let b:=high x in let c:=low y in let d:=high y in
   let p:=fullW k a c in
   couple (low p) (addW k false (high p) (addW k false (timesW k a d) (timesW k b c)))
 end.

Lemma timesW_ok h x y :
 (radix h|value h (timesW h x y)-value h x*value h y).
Proof.
  revert x y. induction h as [|k I];intros x y;cbn [timesW];
  destruct (isEmpty x || isEmpty y)%bool eqn:A.
  all: try (apply orb_true_iff in A;destruct A as [A|A];
      apply isEmpty_eq in A;subst;rewrite !empty_zero;ring_simplify;apply Z.divide_0_r).
  - pose proof (productD_ok (getD x) (getD y)) as H.
    destruct (productD (getD x) (getD y)) as [a b].
    cbn [fst snd] in *. cbn [value]. rewrite get_atom,<-H.
    exists (-dz b). cbn [radix]. ring.
  - set (a:=low x);set (b:=high x);set (c:=low y);set (d:=high y).
    pose proof (fullW_ok k a c) as P.
    set (p:=fullW k a c) in *.
    pose proof (I a d) as AD;pose proof (I b c) as BC.
    set (t:=timesW k a d) in *;set (u:=timesW k b c) in *.
    pose proof (addW_ok k false t u) as R.
    set (w:=addW k false t u) in *.
    pose proof (addW_ok k false (high p) w) as S0.
    pose proof (Z.divide_add_r _ _ _ (Z.divide_add_r _ _ _ AD BC)
                                   (Z.divide_add_r _ _ _ R S0)) as D.
    cbn [signD] in D.
    assert (H:(radix k | value k (addW k false (high p) w) -
        (value k (high p)+value k a*value k d+value k b*value k c))).
    { match type of D with (_|?r) => match goal with |- (_|?v) => replace v with r by ring end end.
      exact D. }
    destruct H as [m M]. rewrite pair_val.
    cbn [value] in P. cbn [value radix]. fold a b c d.
    exists (m-value k b*value k d).
    replace (value k (addW k false (high p) w)) with
      (m*radix k+(value k (high p)+value k a*value k d+value k b*value k c)) by lia.
    replace (value k (low p)) with (value k a*value k c-radix k*value k (high p)) by lia.
    ring.
Qed.
Print Assumptions timesW_ok.
