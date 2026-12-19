(** Balanced trees of 2^h digits in radix 125. Zeros can be shared at
    arbitrary levels. The representation is total, so no shape invariant
    is required of clients. *)
From Coq Require Import ZArith Lia Ring Bool.
From PairReturn Require Export WordDigit.
Set Default Goal Selector "!".
Open Scope Z_scope.

Inductive word := Empty | Unit (d:digit) | Pair (lo hi:word).
Definition isEmpty w := match w with Empty => true | _ => false end.
Definition atom d := match d with d0=>Empty | _=>Unit d end.
Definition low w := match w with Pair a _ => a | _ => Empty end.
Definition high w := match w with Pair _ b => b | _ => Empty end.
Definition getD w := match w with Unit d => d | _ => d0 end.
Definition couple a b :=
 if isEmpty a && isEmpty b then Empty else Pair a b.
Fixpoint radix (h:nat) : Z :=
 match h with O => 125 | S k=>let r:=radix k in r*r end.
Fixpoint value (h:nat) (w:word) : Z :=
 match h with
 | O => dz (getD w)
 | S k => value k (low w)+radix k*value k (high w)
 end.
Lemma radix_pos h : 0 < radix h.
Proof. induction h;cbn [radix];[lia|apply Z.mul_pos_pos;assumption]. Qed.
Lemma radix_formula h : radix h=5^(3*2^(Z.of_nat h)).
Proof.
  induction h as [|h H];[reflexivity|].
  cbn [radix]. rewrite H,Nat2Z.inj_succ, Z.pow_succ_r by lia.
  rewrite <-Z.pow_add_r by (pose proof (Z.pow_pos_nonneg 2 (Z.of_nat h) ltac:(lia) ltac:(lia));lia).
  f_equal;ring.
Qed.
Lemma value_range h w : 0<=value h w<radix h.
Proof.
  revert w. induction h as [|k I];intros w.
  - apply dz_range.
  - specialize (I (low w)) as L. specialize (I (high w)) as H.
    pose proof (radix_pos k). cbn [value radix]. nia.
Qed.
Lemma isEmpty_eq w : isEmpty w=true -> w=Empty.
Proof. destruct w;reflexivity || discriminate. Qed.
Lemma empty_zero h : value h Empty=0.
Proof.
  induction h as [|k H];[reflexivity|].
  cbn [value low high]. rewrite H. ring.
Qed.
Lemma get_atom d : getD (atom d)=d.
Proof. destruct d;reflexivity. Qed.
Lemma low_couple a b : low (couple a b)=a.
Proof. destruct a,b;reflexivity. Qed.
Lemma high_couple a b : high (couple a b)=b.
Proof. destruct a,b;reflexivity. Qed.
Lemma pair_val k a b :
 value (S k) (couple a b)=value k a + radix k*value k b.
Proof. cbn [value]. rewrite low_couple,high_couple. reflexivity. Qed.

Fixpoint adc (h:nat) (s c:bool) (x y:word) : word*bool :=
 if (negb c && isEmpty y)%bool then (x,false)
 else if (negb s && negb c && isEmpty x)%bool then (y,false)
 else match h with
 | O =>
    let '(v,k):=adcD s c (getD x) (getD y) in (atom v,k)
 | S n =>
    let '(a,k):=adc n s c (low x) (low y) in
    let '(b,l):=adc n s k (high x) (high y) in (couple a b,l)
 end.
Lemma adc_ok h s c x y :
 let z:=adc h s c x y in
 value h (fst z)+signD s*radix h*bitD (snd z)=
 value h x+signD s*(value h y+bitD c).
Proof.
  revert x y c. induction h as [|k I];intros x y c;
  cbn [adc].
  all: destruct (negb c && isEmpty y)%bool eqn:Y.
  all: try (apply andb_true_iff in Y;destruct Y as [C Y];apply isEmpty_eq in Y;
            apply negb_true_iff in C;subst y c;cbn [fst snd bitD];rewrite empty_zero;ring).
  all: destruct (negb s && negb c && isEmpty x)%bool eqn:X.
  all: try (apply andb_true_iff in X;destruct X as [SC X];apply isEmpty_eq in X;
            apply andb_true_iff in SC;destruct SC as [S0 C];
            apply negb_true_iff in C;apply negb_true_iff in S0;subst x c s;
            cbn [fst snd bitD signD];rewrite empty_zero;ring).
  - pose proof (adcD_ok s c (getD x) (getD y)) as H.
    destruct (adcD s c (getD x) (getD y)) as [a m].
    cbn [fst snd value]. rewrite get_atom. exact H.
  - pose proof (I (low x) (low y) c) as L.
    destruct (adc k s c (low x) (low y)) as [a u].
    pose proof (I (high x) (high y) u) as H.
    destruct (adc k s u (high x) (high y)) as [b v].
    cbn [fst snd] in *. rewrite pair_val.
    cbn [value radix].
    replace (value k a+radix k*value k b+signD s*(radix k*radix k)*bitD v)
      with ((value k a+signD s*radix k*bitD u)+
       radix k*(value k b+signD s*radix k*bitD v)-signD s*radix k*bitD u) by ring.
    rewrite L,H. ring.
Qed.

Definition addW h s x y := fst (adc h s false x y).
Lemma addW_ok h s x y :
 (radix h | value h (addW h s x y) - (value h x + signD s * value h y)).
Proof.
  pose proof (adc_ok h s false x y) as H.
  cbn [bitD] in H. unfold addW.
  exists (-signD s*bitD (snd (adc h s false x y))).
  rewrite Z.add_0_r in H. rewrite <-H. ring.
Qed.

Definition distance h x y : word*bool :=
 let '(d,c):=adc h true false x y in
 if c then (addW h true y x,true) else (d,false).
Lemma distance_ok h x y :
 let z:=distance h x y in
 value h (fst z)=signD (snd z)*(value h x-value h y).
Proof.
  unfold distance. pose proof (adc_ok h true false x y) as H.
  destruct (adc h true false x y) as [d [|]].
  - unfold addW. pose proof (adc_ok h true false y x) as G.
    destruct (adc h true false y x) as [e [|]];
    pose proof (value_range h d);pose proof (value_range h e);
    cbn [fst snd signD bitD] in *;lia.
  - cbn [fst snd signD bitD] in *;lia.
Qed.
