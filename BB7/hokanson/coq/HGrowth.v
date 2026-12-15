(** Numeric bounds used in the vector induction. At positive index k,
    gain k is G_(k+1) in BOUNDS.md. *)
From Coq Require Export Lia PeanoNat List.
Import ListNotations.
Set Default Goal Selector "!".
Open Scope nat_scope.

Fixpoint gain (k q:nat) : nat :=
 match k with
 | O => 2*q+4
 | S j => match j with
           | O => 7*2^(q+1)-5
           | S _ => Nat.iter ((q-1)/2) (gain j) 7 - 1
           end
 end.
Lemma gain_one : forall q, gain 1 q = 7*2^(q+1)-5.
Proof. reflexivity. Qed.
Lemma gain_s : forall k q, k>=1 ->
  gain (S k) q = Nat.iter ((q-1)/2) (gain k) 7 - 1.
Proof. intros [|k] q N; [lia|reflexivity]. Qed.
Global Opaque gain.

Definition grows (f:nat->nat) := forall q, 3<=q -> 4*q+10 <= f q.
Definition mono3 (f:nat->nat) := forall x y, 3<=x -> x<=y -> f x<=f y.
Lemma iter_s : forall (T:Type) (f:T->T) n x, Nat.iter (S n) f x = f (Nat.iter n f x).
Proof. reflexivity. Qed.
Lemma iter_r : forall (T:Type) (f:T->T) n x, Nat.iter (S n) f x = Nat.iter n f (f x).
Proof. induction n;intros x;[reflexivity|]. rewrite !iter_s. rewrite <-IHn. reflexivity. Qed.
Lemma iter_plus : forall (T:Type) (f:T->T) m n x, Nat.iter (m+n) f x = Nat.iter m f (Nat.iter n f x).
Proof. induction m;intros n x;[reflexivity|]. rewrite Nat.add_succ_l,!iter_s,IHm. reflexivity. Qed.

Lemma iter_gain : forall f, grows f -> forall m, 7 + 31*m <= Nat.iter m f 7.
Proof.
  intros f H m. induction m;[cbn;lia|]. rewrite iter_s.
  specialize (H (Nat.iter m f 7) ltac:(lia)). lia.
Qed.
Lemma iter_ge : forall f, grows f -> forall m n, m<=n ->
  Nat.iter m f 7 + 31*(n-m) <= Nat.iter n f 7.
Proof.
  intros f H m n L. induction L;[lia|]. rewrite iter_s.
  pose proof (iter_gain _ H m0). specialize (H (Nat.iter m0 f 7) ltac:(lia)). lia.
Qed.
Lemma half_info : forall q, q>=3 -> let i:=(q-1)/2 in
  1<=i /\ 2*i+1<=q /\ q<=2*i+2.
Proof. intros. cbv zeta. pose proof (Nat.div_mod (q-1) 2 ltac:(lia)).
  pose proof (Nat.mod_upper_bound (q-1) 2 ltac:(lia)). lia. Qed.
Lemma gain_grows : forall k, k>=1 -> grows (gain k).
Proof.
  induction k;intros H n L;[lia|].
  destruct k.
  - rewrite gain_one. assert (n+2 <= 2^(n+1)).
    { induction n;[lia|]. destruct (Nat.eq_dec n 2).
      - subst;cbn;lia.
      - rewrite (Nat.add_succ_l n 1),Nat.pow_succ_r'. specialize (IHn ltac:(lia)). lia. }
    lia.
  - rewrite gain_s by lia. pose proof (half_info _ L) as [Q [_ U]].
    specialize (IHk ltac:(lia)). pose proof (iter_gain _ IHk ((n-1)/2)). lia.
Qed.
Lemma gain_mono : forall k, k>=1 -> mono3 (gain k).
Proof.
  intros [|[|k]] H x y L M;[lia| |].
  - rewrite !gain_one. pose proof (Nat.pow_le_mono_r 2 (x+1) (y+1) ltac:(lia) ltac:(lia)). lia.
  - rewrite !gain_s by lia. apply Nat.sub_le_mono_r.
    pose proof (half_info x L). pose proof (half_info y ltac:(lia)).
    assert (D:(x-1)/2<=(y-1)/2) by (cbv zeta in *;lia).
    pose proof (iter_ge _ (gain_grows (S k) ltac:(lia)) _ _ D). lia.
Qed.
