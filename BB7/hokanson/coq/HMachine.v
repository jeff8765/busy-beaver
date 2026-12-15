(** Normalized December BB(7) table. Undefined E1 reads a one. *)
From BB7 Require Export Individual72 Defs.
From Coq Require Export Lia PeanoNat List.
Export ListNotations.
Set Default Goal Selector "!".

Definition tmH : TM := fun '(q,s) =>
 match q,s with
 | A,0 => Some (1,R,B) | A,1 => Some (0,L,D)
 | B,0 => Some (1,R,C) | B,1 => Some (1,R,E)
 | C,0 => Some (1,L,A) | C,1 => Some (1,L,D)
 | D,0 => Some (1,R,G) | D,1 => Some (0,L,C)
 | E,0 => Some (1,R,F) | E,1 => None
 | F,0 => Some (1,R,D) | F,1 => Some (1,R,E)
 | G,0 => Some (0,R,A) | G,1 => Some (0,L,A)
 end.
Notation "c -->* c'" := (c -[ tmH ]->* c') (at level 40).
Notation zz := (const S0).
Notation cfg := (Q * tape)%type.
Open Scope nat_scope.

Definition X (r:side) := S0 >> S1 >> r.
Fixpoint xs (n:nat) (r:side) : side :=
  match n with O => r | S m => X (xs m r) end.
Fixpoint ys (n:nat) (l:side) : side :=
  match n with O => l | S m => S1 >> S1 >> ys m l end.
Fixpoint word (v:list nat) (r:side) : side :=
  match v with [] => r | a::b => xs a (S0 >> word b r) end.
Fixpoint mask (v:list nat) (l:side) : side :=
  match v with [] => l | a::b => mask b (S0 >> ys a l) end.
Definition jhead (l r:side) : cfg := l <{{D}} (S1 >> r).
Definition stk (v:list nat) (r:side) : cfg := mask v zz {{A}}> r.
Definition enter (v:list nat) (r:side) : cfg := zz {{A}}> word v r.

Lemma word_cat : forall u v r, word (u++v) r = word u (word v r).
Proof. induction u; intros; cbn [app word]; [reflexivity|rewrite IHu;reflexivity]. Qed.
Lemma mask_cat : forall u v l, mask (u++v) l = mask v (mask u l).
Proof. induction u; intros; cbn [app mask]; auto. Qed.
Lemma mask_last : forall u k l, mask (u++[k]) l = S0 >> ys k (mask u l).
Proof. intros. rewrite mask_cat. reflexivity. Qed.
Lemma xs_snoc : forall t s, xs t (X s) = xs (S t) s.
Proof. induction t; intros; [reflexivity|cbn [xs]; rewrite IHt;reflexivity]. Qed.
Lemma ys_snoc : forall t l, ys t (S1 >> S1 >> l) = ys (S t) l.
Proof. induction t; intros; [reflexivity|cbn [ys]; rewrite IHt;reflexivity]. Qed.

(** Only these local lemmas (and the blank starts) need to take actual steps. *)
Lemma e_cross : forall n l r, l {{E}}> xs n r -->* ys n l {{E}}> r.
Proof.
  induction n; intros.
  - finish.
  - cbn [xs X]. do 2 step.
    eapply evstep_trans; [exact (IHn (S1 >> S1 >> l) r)|]. rewrite ys_snoc. finish.
Qed.
Lemma a_cross : forall n l r, l {{A}}> xs (S n) r -->* ys (S n) l {{E}}> r.
Proof.
  intros. cbn [xs X]. do 2 step.
  eapply evstep_trans; [exact (e_cross n (S1 >> S1 >> l) r)|]. rewrite ys_snoc. finish.
Qed.
Lemma c_cross : forall n l r, ys n l <{{C}} r -->* l <{{C}} xs n r.
Proof.
  induction n; intros.
  - finish.
  - cbn [ys]. do 2 step.
    eapply evstep_trans; [exact (IHn l (X r))|]. rewrite xs_snoc. finish.
Qed.
Lemma j_cross : forall n l r, jhead (ys n l) r -->* jhead l (xs n r).
Proof.
  induction n; intros.
  - finish.
  - cbn [ys]. unfold jhead at 1. do 2 step.
    eapply evstep_trans; [exact (IHn l (X r))|]. rewrite xs_snoc. finish.
Qed.
