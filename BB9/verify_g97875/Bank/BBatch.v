(** Two leading counters after a batch of calls. *)
From Bank Require Export BTransfer.
From G12 Require GTwo.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque f big Nat.iter.

Lemma batch_pair : forall d n t, 2<=n -> valid (t++[4]) ->
    exists v, valid v /\ batch d n t=f d (f d v).
Proof.
  intros d [|[|n]] t N V; try lia. exists (Nat.iter n (f d) (t++[4])). split.
  - apply GTwo.iter_f_valid,V.
  - unfold batch. rewrite !its. reflexivity.
Qed.
Lemma batch_length : forall d n t, 1<=n -> length (batch d n t)=d+1.
Proof.
  intros d [|n] t N;[lia|]. unfold batch. rewrite its. apply f_length.
Qed.
Theorem batch_high : forall d n t, 1<=d -> 2<=n -> valid (t++[4]) ->
    high d (first (batch d n t)) (secondV (batch d n t)).
Proof.
  intros d n t D N V. destruct (batch_pair d n t N V) as [w [W E]].
  destruct (twice d w D W) as [a [b [r [J [_ H]]]]]. rewrite E,J. exact H.
Qed.
