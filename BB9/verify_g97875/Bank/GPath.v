(** Keep the admissibility and tape-width certificates together.
    Blank tape in state I reaches [firstT] in 1373 steps. *)
From Bank Require Export BWord BCompute.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition path l h z v := valid v /\ way 0 firstT (DD (pl blank l) h z v).

Lemma path_fold : forall l z a v, path l 0 z (a::v) -> v<>[] ->
    path (l++W) a z v.
Proof.
  intros l z a v [[A V] R0] H. split.
  - destruct v as [|x v]; [contradiction|].
    inversion V as [|b t J K]; subst. split; [exact (good_weaken 2 4 _ ltac:(lia) J)|exact K].
  - rewrite DD_cons in R0 by (intros T;contradiction).
    rewrite pl_cat. exact R0.
Qed.
Lemma path_even : forall l m x h z v, path l h z v ->
    0<h -> Nat.even h=true -> safeTurn l (m++rep X x) ->
    path m (h-2+x) (negb z) (if z then v++[4] else v).
Proof.
  intros l m x h z v [V R0] H I T. split.
  - destruct z; [apply valid_pad_any,V|exact V].
  - assert (K : good 2 h).
    { split; [exact I|]. apply Nat.even_spec in I. destruct I as [k J]. lia. }
    destruct T as [U _]. rewrite pl_cat in U.
    eapply prepend; [exact R0|].
    rewrite <- DD_shift. apply compact_even_pass; [exact K|apply valid_ready,V|exact U].
Qed.
Lemma path_pos : forall l m x h v, path l h false v ->
    Nat.odd h=true -> safeTurn l (m++rep X x) ->
    path m (h-1+x) false (f (vlevel false v) v).
Proof.
  intros l m x h v [V R0] H T. split; [apply f_valid,V|].
  destruct T as [U _]. rewrite pl_cat in U.
  eapply prepend; [exact R0|]. rewrite <- DD_shift.
  apply compact_positive_pass; [exact H|exact V| |exact U].
  unfold vlevel. destruct v; [contradiction|cbn [length];lia].
Qed.
Lemma path_zero : forall l m h a v, path l h true (a::v) ->
    Nat.odd h=true -> safeTurn l m ->
    path (m++Y) (a-1) false (Nat.iter (h+1) (f (length v)) (v++[4])).
Proof.
  intros l m h a v [V R0] H T. split.
  - apply (iter_invariant valid); [apply f_valid|apply valid_pad,V].
  - rewrite pl_cat. eapply prepend; [exact R0|].
    apply compact_zero_pass; [exact H|exact V|apply T|apply T].
Qed.
