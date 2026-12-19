(** Purely inductive modular arithmetic. The integer certificate is a
    fixed point modulo twice the required power of three. *)
From PairReturn Require Export PulseCong.
From Coq Require Import ZArith Lia Ring.
Set Default Goal Selector "!".
Open Scope Z_scope.

Fixpoint powmod_pos (m x:Z) (n:positive) : Z :=
  match n with
  | xH => x mod m
  | xO a => let u:=powmod_pos m x a in u*u mod m
  | xI a => let u:=powmod_pos m x a in (u*u mod m)*x mod m
  end.
Definition powmod m x n :=
  match n with
  | Zpos p => powmod_pos m x p
  | Z0 => 1 mod m
  | Zneg _ => 0
  end.

Lemma powmod_pos_spec m x n : m<>0 -> powmod_pos m x n = (x^Zpos n) mod m.
Proof.
  intro M. induction n as [n H|n H|].
  - cbn [powmod_pos]. rewrite H.
    rewrite Pos2Z.inj_xI,Z.pow_add_r,Z.pow_1_r,Z.pow_twice_r by lia.
    rewrite (Z.mul_mod_idemp_l (x^Zpos n) _ _),Z.mul_mod_idemp_r,Z.mul_mod_idemp_l by lia.
    reflexivity.
  - cbn [powmod_pos]. rewrite H,Pos2Z.inj_xO,Z.pow_twice_r.
    rewrite Z.mul_mod_idemp_l,Z.mul_mod_idemp_r by lia. reflexivity.
  - cbn [powmod_pos]. rewrite Z.pow_1_r. reflexivity.
Qed.
Lemma powmod_spec m x n : m<>0 -> powmod m x n = (x^n) mod m.
Proof.
  intro M. destruct n as [|p|p].
  - reflexivity.
  - apply powmod_pos_spec,M.
  - cbn [powmod]. rewrite Z.pow_neg_r,Z.mod_0_l by lia. reflexivity.
Qed.
Definition fp3 := 2*3^351.
Definition center3 := (Q0-8) mod fp3.
Definition power3 := powmod fp3 2 center3.
Lemma fixed3_test : (40*power3-8-center3) mod fp3 = 0.
Proof. vm_compute. reflexivity. Qed.
Lemma fp3_pos : 0<fp3.
Proof. unfold fp3. apply Z.mul_pos_pos;[lia|apply Z.pow_pos_nonneg;lia]. Qed.
Lemma center3_pos : 0<=center3.
Proof. apply Z.mod_pos_bound,fp3_pos. Qed.
Local Opaque center3 Z.pow.
Theorem fixed3 : (fp3|pulseZ center3-center3).
Proof.
  pose proof fp3_pos as M.
  pose proof fixed3_test as H. apply Z.mod_divide in H; [|lia].
  assert (D: (fp3 | 2^center3-power3)).
  { unfold power3. rewrite powmod_spec,Z.mod_eq by lia.
    exists (2^center3/fp3). ring. }
  unfold pulseZ. replace (40*2^center3-8-center3) with
    (40*(2^center3-power3)+(40*power3-8-center3)) by ring.
  apply Z.divide_add_r; [apply Z.divide_mul_r,D|exact H].
Qed.
Print Assumptions fixed3.
