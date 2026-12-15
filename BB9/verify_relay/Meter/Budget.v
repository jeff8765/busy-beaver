(** Upper estimates for the one-block machine. One application of
    omega more than covers all the calls made at a single fold. *)
From Bank Require Export BPower.
From G12 Require ZCeiling.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque f Nat.iter big evalR omega.

Definition small n h (v:list nat) :=
  800<=n /\ 8*h<=n /\ 8*length v<=n /\ below (n/8) v.
Definition space n h (v:list nat) :=
  800<=n /\ 8*(h+length v)<=n /\ below (n/8) v.
Lemma small_head : forall n h a v, small n h (a::v) -> 8*a<=n.
Proof.
  intros n h a v [_ [_ [_ T]]]. inversion T.
  pose proof (ZCeiling.eighth n). lia.
Qed.
Lemma room : forall n h v, space n h v -> small n h v.
Proof. unfold space,small. intros. intuition lia. Qed.
Lemma small_fold : forall n a v, small n 0 (a::v) -> small n a v.
Proof.
  intros n a v U. pose proof (small_head _ _ _ _ U).
  destruct U as [A [_ [L B0]]]. cbn [length] in L.
  split;[exact A|]. split;[assumption|]. split;[lia|exact (below_tl _ _ B0)].
Qed.
Lemma space_pair : forall n h v, space n (h+4) v -> space n h (v++[4]).
Proof.
  intros n h v [A [L B0]]. split; [exact A|].
  split; [rewrite length_app;cbn [length];lia|].
  apply Forall_app. split; [exact B0|]. pose proof (ZCeiling.eighth n).
  repeat constructor;lia.
Qed.
Lemma spend_limit : forall n h t d c g,
    small n h t -> d=length t -> 1<=d ->
    1<=c -> c<=h+5 -> 8*g<=n ->
    space (omega n) g (Nat.iter c (f d) (t++[4])).
Proof.
  intros n h t d c g [N [H [L V]]] D J C K G0.
  assert (B0:below n (t++[4])).
  { apply Forall_app. split;[eapply below_cut;[|exact V];pose proof (ZCeiling.eighth n);lia|].
    repeat constructor;lia. }
  pose proof (ZCeiling.below_iter d (ZCeiling.bound_all _ J) c _ n ltac:(lia) B0) as U.
  set (m:=Nat.iter (2*c) (fin_fgh (S d)) n) in *.
  assert (I:n<=m) by (unfold m;pose proof (it_up _ (steep_f (S d)) (2*c) n ltac:(lia));lia).
  assert (A:16*m<=omega n).
  { eapply Nat.le_trans;[apply (ZCeiling.many_times (S d));lia|].
    unfold m. change (omega n) with (fin_fgh n n). rewrite <-its.
    eapply Nat.le_trans;[|apply (f_index (S (S d)));lia].
    rewrite f_iter. apply ZCeiling.many_steps;lia. }
  assert (Y:length (Nat.iter c (f d) (t++[4]))=d+1).
  { destruct c; [lia|]. rewrite its. apply f_length. }
  split;[lia|]. split;[lia|]. eapply below_cut;[|exact U].
  pose proof (ZCeiling.eighth (omega n)). lia.
Qed.
Lemma zero_budget : forall n h b t c, small n h (b::t) -> 1<=length t ->
    1<=c -> c<=h+5 ->
    space (omega n) (b-2) (Nat.iter c (f (length t)) (t++[4])).
Proof.
  intros n h b t c S0 J C K. pose proof (small_head _ _ _ _ S0) as D.
  destruct S0 as [N [H [L V]]]. cbn [length] in L.
  apply (spend_limit n h); [|reflexivity|exact J|exact C|exact K|lia].
  split;[exact N|]. split;[exact H|]. split;[lia|exact (below_tl _ _ V)].
Qed.
