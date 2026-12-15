(** At a fixed prefix every pair of even passes consumes four Xs and
    appends one four to the vector. With a bare prefix of P blocks the
    same two passes instead each add one block at the left. *)
From Bank Require Export BTransfer.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque f evalR big Nat.iter.

Definition rem2 (z:bool) := if z then 2 else 0.
Lemma even_pair : forall l m r h u, Nat.even h=true ->
    path l (h+4) false u -> Turn l (m++xr 0) -> Turn m (r++xr 0) ->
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
Lemma sweep_all : forall n l z a b t, same l ->
    path l (4*n+rem2 z) false (a::b::t) -> at_zero l z a b (length t+1+n).
Proof.
  induction n as [|n IH]; intros l z a b t T R.
  - exists t. split; [|lia]. destruct z.
    + exact (path_even _ _ _ _ _ _ R ltac:(cbv;lia) eq_refl T).
    + exact R.
  - replace (4*S n+rem2 z) with ((4*n+rem2 z)+4) in R by lia.
    assert (E:Nat.even (4*n+rem2 z)=true).
    { apply Nat.even_spec. destruct z;cbn [rem2];[exists (2*n+1)|exists (2*n)];lia. }
    pose proof (even_pair _ _ _ _ _ E R T T) as J.
    replace (length t+1+S n) with (length (t++[4])+1+n) by
        (rewrite length_app;cbn [length];lia).
    exact (IH l z a b (t++[4]) T J).
Qed.
Lemma settle : forall l h d z, same l -> charged l h d ->
    h=4*(h/4)+rem2 z ->
    exists a b, at_zero l z a b (d+h/4) /\ high d a b.
Proof.
  intros l h d z T [a [b [t [R [L H]]]]] E.
  exists a,b. split;[|exact H].
  rewrite E in R. rewrite <-L. exact (sweep_all (h/4) _ _ _ _ _ T R).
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

Lemma make_pairs : forall n k a b t,
    path (bank k []) (4*n) false (a::b::t) ->
    at_zero (bank (k+2*n) []) false a b (length t+1+n).
Proof.
  induction n as [|n IH];intros k a b t R.
  - replace (k+2*0) with k by lia. exists t. split;[exact R|lia].
  - replace (4*S n) with (4*n+4) in R by lia.
    assert (E:Nat.even (4*n)=true) by (apply Nat.even_spec;exists (2*n);lia).
    pose proof (even_pair _ _ _ _ _ E R (increment k) (increment (S k))) as J.
    replace (k+2*S n) with (S (S k)+2*n) by lia.
    replace (length t+1+S n) with (length (t++[4])+1+n) by
        (rewrite length_app;cbn [length];lia).
    exact (IH _ a b (t++[4]) J).
Qed.
