(** At a fixed prefix every pair of even passes consumes four Xs and
    appends one four to the vector. With a bare prefix of P blocks the
    same two passes instead each add one block at the left. *)
From Bank Require Export BTransfer.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque f evalR big Nat.iter.

Definition rem2 (z:bool) := if z then 2 else 0.
Lemma even_pair : forall l m r h u, Nat.even h=true ->
    path l (h+4) false u -> safeTurn l (m++xr 0) -> safeTurn m (r++xr 0) ->
    path r h false (u++[4]).
Proof.
  intros l m r h u H R T U. apply Nat.even_spec in H. destruct H as [k H].
  assert (E4:Nat.even (h+4)=true) by (apply Nat.even_spec;exists (k+2);lia).
  assert (E2:Nat.even (h+2)=true) by (apply Nat.even_spec;exists (k+1);lia).
  pose proof (path_even _ _ _ _ _ _ R ltac:(lia) E4 T) as J.
  replace (h+4-2+0) with (h+2) in J by lia.
  pose proof (path_even _ _ _ _ _ _ J ltac:(lia) E2 U) as K.
  replace (h+2-2+0) with h in K by lia. exact K.
Qed.
Lemma sweep_all : forall n l z v, same l ->
    path l (4*n+rem2 z) false v -> path l 0 z (v++repeat 4 n).
Proof.
  induction n as [|n IH];intros l z v T R.
  - rewrite app_nil_r. destruct z.
    + exact (path_even _ _ _ _ _ _ R ltac:(cbv;lia) eq_refl T).
    + exact R.
  - replace (4*S n+rem2 z) with ((4*n+rem2 z)+4) in R by lia.
    assert (E:Nat.even (4*n+rem2 z)=true).
    { apply Nat.even_spec. destruct z;cbn [rem2];[exists (2*n+1)|exists (2*n)];lia. }
    pose proof (even_pair _ _ _ _ _ E R T T) as J.
    replace (v++repeat 4 (S n)) with ((v++[4])++repeat 4 n)
      by (rewrite <-app_assoc;reflexivity).
    exact (IH l z (v++[4]) T J).
Qed.
Definition finish (v:list nat) h := v++repeat 4 (h/4).
Definition stage z e v := finish (result z e v) (height z v).
Definition phase h z := h=4*(h/4)+rem2 z.
Lemma advance : forall z e l m v u, 2<=level v -> path l 0 z v ->
    row z e l m -> same m -> phase (height z v) u -> path m 0 u (stage z e v).
Proof.
  intros z e l m v u D R T U H. pose proof (fold_row _ _ _ _ _ D R T) as J.
  unfold stage,finish. apply sweep_all; [exact U|]. rewrite <-H. exact J.
Qed.
Lemma quarters : forall n, 4*(n/4)<=n /\ n<4*(n/4)+4.
Proof.
  intro n. pose proof (Nat.div_mod n 4 ltac:(lia)).
  pose proof (Nat.mod_upper_bound n 4 ltac:(lia)). lia.
Qed.
Lemma split_even : forall h, Nat.even h=true -> exists z, h=4*(h/4)+rem2 z.
Proof.
  intros h H. apply Nat.even_spec in H. destruct H as [k H].
  pose proof (quarters h). destruct (Nat.eq_dec h (4*(h/4))).
  - exists false. unfold rem2. lia.
  - exists true. unfold rem2. lia.
Qed.
Lemma fewer : forall n, good 4 n -> Nat.even (n-2)=true.
Proof. intros. exact (proj1 (good_m2 _ _ H)). Qed.

Lemma make_pairs : forall n k v,
    path (bank k []) (4*n) false v ->
    path (bank (k+2*n) []) 0 false (v++repeat 4 n).
Proof.
  induction n as [|n IH];intros k v R.
  - replace (k+2*0) with k by lia. rewrite app_nil_r. exact R.
  - replace (4*S n) with (4*n+4) in R by lia.
    assert (E:Nat.even (4*n)=true) by (apply Nat.even_spec;exists (2*n);lia).
    pose proof (even_pair _ _ _ _ _ E R (increment k) (increment (S k))) as J.
    replace (k+2*S n) with (S (S k)+2*n) by lia.
    replace (v++repeat 4 (S n)) with ((v++[4])++repeat 4 n)
      by (rewrite <-app_assoc;reflexivity).
    exact (IH _ _ J).
Qed.
