(** A pair of regular rounds buys one application of omega. We are
    free to use only some of the pairs in this lower estimate. *)
From Relay Require Export RLink.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque f Nat.iter big evalR omega.

Definition trace n m r := n+2<=prev m -> predict n m -> predict 0 r.
Lemma trace_step : forall k n m q r, position k m -> link m q ->
    trace n q r -> trace (S n) m r.
Proof.
  intros k n m q r [_ [U _]] [E [_ H]] G B0 T.
  apply G;[lia|apply H;assumption].
Qed.
Lemma drain : forall n k m, 1<=k -> position (k+2*n) m ->
    exists r, position k r /\ prev m<=prev r /\ trace n m r.
Proof.
  induction n as [|n IH];intros k m K M.
  - replace (k+2*0) with k in M by lia. exists m.
    split;[exact M|]. split;[lia|intros _ J;exact J].
  - replace (k+2*S n) with ((k+2*n)+2) in M by lia.
    destruct (regular (k+2*n) m ltac:(lia) M) as [q [Q L]].
    destruct (IH k q K Q) as [r [R [U T]]]. exists r.
    split;[exact R|]. split.
    + destruct M as [_ [V _]], L as [E _]. lia.
    + exact (trace_step _ _ _ _ _ M L T).
Qed.

Theorem countdown : forall pairs n k m x, 1<=k -> 2*pairs<=n -> 2<=x ->
    x+2<=prev m -> position (k+2*n) m ->
    exists r, position k r /\ Nat.iter pairs omega x+2<=prev r /\ trace n m r.
Proof.
  induction pairs as [|pairs IH]; intros n k m x K N X A M.
  - destruct (drain _ _ _ K M) as [r [R [U T]]]. exists r.
    split;[exact R|]. split;[rewrite it0;lia|exact T].
  - destruct n as [|[|n]];try lia.
    replace (k+2*S (S n)) with (((k+2*n)+2)+2) in M by lia.
    destruct (regular (k+2*n+2) m ltac:(lia) M) as [q [Q L]].
    destruct (regular (k+2*n) q ltac:(lia) Q) as [s [P J]].
    assert (H:omega x+2<=prev s).
    { rewrite (proj1 J). exact (proj1 (proj2 L) _ X A). }
    pose proof (omega_steep _ X).
    destruct (IH n k s (omega x) K ltac:(lia) ltac:(lia) H P) as [r [R [U T]]].
    exists r. split;[exact R|]. split;[rewrite itr;exact U|].
    exact (trace_step _ _ _ _ _ M L (trace_step _ _ _ _ _ Q J T)).
Qed.
