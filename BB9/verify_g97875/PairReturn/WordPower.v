(** Conversion and modular powers over the tree representation. *)
From Coq Require Import ZArith Lia Ring.
From PairReturn Require Export WordMul.
Set Default Goal Selector "!".
Open Scope Z_scope.

Definition represents h a n := (radix h | value h a-n).
Lemma rep_exact h a : represents h a (value h a).
Proof. unfold represents. rewrite Z.sub_diag. apply Z.divide_0_r. Qed.
Lemma rep_rewrite h a x y : represents h a x -> x=y -> represents h a y.
Proof. intros H E;subst;assumption. Qed.
Lemma rep_add h a b x y s : represents h a x -> represents h b y ->
 represents h (addW h s a b) (x+signD s*y).
Proof.
  intros [p P] [q Q]. destruct (addW_ok h s a b) as [t T].
  exists (t+p+signD s*q).
  replace (value h (addW h s a b)-(x+signD s*y)) with
   (value h (addW h s a b)-(value h a+signD s*value h b)+
      (value h a-x)+signD s*(value h b-y)) by ring.
  rewrite P,Q,T. ring.
Qed.
Lemma rep_sum h a b x y : represents h a x -> represents h b y ->
 represents h (addW h false a b) (x+y).
Proof.
  intros A B. eapply rep_rewrite;[exact (rep_add _ _ _ _ _ false A B)|].
  unfold signD. ring.
Qed.
Lemma rep_sub h a b x y : represents h a x -> represents h b y ->
 represents h (addW h true a b) (x-y).
Proof.
  intros A B. eapply rep_rewrite;[exact (rep_add _ _ _ _ _ true A B)|].
  unfold signD. ring.
Qed.
Lemma rep_times h a b x y : represents h a x -> represents h b y ->
 represents h (timesW h a b) (x*y).
Proof.
  intros [p P] [q Q]. destruct (timesW_ok h a b) as [t T].
  exists (t+p*value h b+x*q).
  replace (value h (timesW h a b)-x*y) with
   (value h (timesW h a b)-value h a*value h b+
     (value h a-x)*value h b+x*(value h b-y)) by ring.
  rewrite P,Q,T. ring.
Qed.

Fixpoint singletonW h a :=
 match h with O => atom a | S k => couple (singletonW k a) Empty end.
Lemma rep_singleton h a : represents h (singletonW h a) (dz a).
Proof.
  assert (E:value h (singletonW h a)=dz a).
  { induction h as [|k IH].
    - cbn [value singletonW]. rewrite get_atom. reflexivity.
    - cbn [singletonW]. rewrite pair_val,empty_zero,IH. ring. }
  unfold represents. rewrite E,Z.sub_diag. apply Z.divide_0_r.
Qed.
Definition oneW h := singletonW h d1.
Lemma rep_one h : represents h (oneW h) 1.
Proof. exact (rep_singleton h d1). Qed.
Lemma rep_zero h : represents h Empty 0.
Proof. unfold represents. rewrite empty_zero,Z.sub_diag. apply Z.divide_0_r. Qed.
Fixpoint posW h (z:positive) :=
 match z with
 | xH => oneW h
 | xO a => let v:=posW h a in addW h false v v
 | xI a => let v:=posW h a in addW h false (addW h false v v) (oneW h)
 end.
Definition toW h z :=
 match z with
 | Zpos x => posW h x | Z0 => Empty | Zneg x => addW h true Empty (posW h x) end.
Lemma rep_pos h z : represents h (posW h z) (Zpos z).
Proof.
  induction z as [z H|z H|];cbn [posW].
  - eapply rep_rewrite;[exact (rep_sum _ _ _ _ _ (rep_sum _ _ _ _ _ H H) (rep_one h))|lia].
  - eapply rep_rewrite;[exact (rep_sum _ _ _ _ _ H H)|lia].
  - apply rep_one.
Qed.
Lemma rep_toW h z : represents h (toW h z) z.
Proof.
  destruct z as [|p|p];cbn [toW].
  - apply rep_zero.
  - apply rep_pos.
  - eapply rep_rewrite;[exact (rep_sub _ _ _ _ _ (rep_zero h) (rep_pos h p))|lia].
Qed.

Fixpoint pow2W_pos h (p:positive) :=
 match p with
 | xH => singletonW h d2
 | xO x => let a:=pow2W_pos h x in timesW h a a
 | xI x => let a:=pow2W_pos h x in let b:=timesW h a a in addW h false b b
 end.
Definition pow2W h z :=
 match z with
 | Zpos p => pow2W_pos h p | Z0=> oneW h | Zneg _ => Empty end.
Lemma p2_odd p : 2^Zpos p*2^Zpos p+2^Zpos p*2^Zpos p=2^Zpos (xI p).
Proof. rewrite Pos2Z.inj_xI, Z.pow_add_r by lia. rewrite Z.pow_twice_r,Z.pow_1_r. ring. Qed.
Lemma rep_pow2W h z : represents h (pow2W h z) (2^z).
Proof.
  destruct z as [|p|p].
  - apply rep_one.
  - unfold pow2W. induction p as [p P|p P|].
    + pose proof (rep_times _ _ _ _ _ P P) as H.
      eapply rep_rewrite;[exact (rep_sum _ _ _ _ _ H H)|].
      exact (p2_odd p).
    + eapply rep_rewrite;[exact (rep_times _ _ _ _ _ P P)|exact (eq_sym (Z.pow_twice_r 2 (Zpos p)))].
    + exact (rep_singleton h d2).
  - apply rep_zero.
Qed.

Lemma rep_residue h a n d : (d|radix h) -> represents h a n ->
  (d | value h a-n).
Proof. intros D A. exact (Z.divide_trans _ _ _ D A). Qed.

Print Assumptions rep_pow2W.
