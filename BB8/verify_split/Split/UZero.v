(** A zero-tail application can finish on an all-zero left exterior.
    Only the very last XY reflection needs a nonzero allowance. *)
From Split Require Export UPaid UCompute GEntry.
From GCert Require Import Lower.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Local Opaque Nat.iter f evalR.

Lemma last_XY : forall l, compact_turns 32 (pl l (X++Y)) (pl l (Y++X)).
Proof. unfold compact_turns. paid_walk. Qed.
Lemma outside_XY : forall j l k h v, Nat.odd h=true -> valid v -> length v=j+1 ->
    way 32 (DD (pl l (xr k++Y)) h false v)
       (DD (pl l Y) h false (Nat.iter k (f j) v)).
Proof.
  intros j l k. induction k as [|k I];intros h v H V L.
  - rewrite it0. constructor.
  - assert (T:way 32 (DD (pl (pl (pl l (xr k)) Y) X) (h-1) false (f j v))
                    (DD (pl l Y) h false (Nat.iter (S k) (f j) v))).
    { change (pl (pl (pl l (xr k)) Y) X) with (pl (pl (pl l (xr k)) Y) (xr 1)).
      rewrite DD_shift,<- (pl_cat (xr k) Y),itr.
      replace (h-1+1) with h by (destruct (odd_minus _ H);lia).
      apply I;[exact H|apply f_valid,V|apply f_length]. }
    destruct k.
    + eapply append_free.
      * apply (compact_positive_pass j);[exact H|exact V|exact L|apply last_XY].
      * rewrite (pl_cat Y X). rewrite its,it0.
        change (pl (pl l Y) X) with (pl (pl l Y) (xr 1)).
        rewrite DD_shift. replace (h-1+1) with h by (destruct (odd_minus _ H);lia). constructor.
    + eapply prepend.
      * apply (compact_positive_pass j);[exact H|exact V|exact L|].
        apply compact_turn_SX,compact_marked_x. lia.
      * rewrite (pl_cat Y X). exact T.
Qed.

Theorem outside_zero : forall i l m h a v,
    Nat.odd h=true -> valid (a::v) -> compact_turns i l m ->
    way (i+32) (DD l h true (a::v))
     (DD (pl m Y) (a-1) false (Nat.iter (h+1) (f (length v)) (v++[4]))).
Proof.
  intros i l m h a v H [A V] T. eapply join.
  - apply compact_odd_interior;[exact H|exact A| |exact T].
    split;[exact (good_forall 2 4 _ ltac:(lia) V)|intros _;reflexivity].
  - cbn [incV negb]. apply outside_XY.
    + apply odd_of_even,A.
    + apply valid_pad,V.
    + rewrite length_app. reflexivity.
Qed.

Definition reachable k l h z v :=
  valid v /\ way k Eblank (DD (pl blank l) h z v).
Lemma reachable_more : forall k n l h z v, k<=n ->
   reachable k l h z v -> reachable n l h z v.
Proof. intros k n l h z v B [V R]. split;[exact V|eapply way_more;eassumption]. Qed.
Lemma step_fold : forall k l z a v, reachable k l 0 z (a::v) -> v<>[] ->
    reachable k (l++W) a z v.
Proof.
  intros k l z a v [[A V] R0] H. split.
  - destruct v as [|x v];[contradiction|].
    inversion V as [|b t J K];subst. split;[exact (good_weaken 2 4 _ ltac:(lia) J)|exact K].
  - rewrite DD_cons in R0 by (intros T;contradiction).
    rewrite pl_cat. exact R0.
Qed.
Definition paid_turn i l m := compact_turns i (pl blank l) (pl blank m).
Lemma step_even : forall k i l m x h z v, reachable k l h z v ->
    0<h -> Nat.even h=true -> paid_turn i l (m++rep X x) ->
    reachable (k+i) m (h-2+x) (negb z) (if z then v++[4] else v).
Proof.
  intros k i l m x h z v [V R0] H I T. split.
  - destruct z;[apply valid_pad_any,V|exact V].
  - assert (K : good 2 h).
    { split;[exact I|]. apply Nat.even_spec in I. destruct I as [b J]. lia. }
    unfold paid_turn in T. rewrite pl_cat in T.
    eapply join;[exact R0|].
    rewrite <- DD_shift. apply compact_even_pass;[exact K|apply valid_ready,V|exact T].
Qed.
Lemma step_pos : forall k i l m x h v, reachable k l h false v ->
    Nat.odd h=true -> paid_turn i l (m++rep X x) ->
    reachable (k+i) m (h-1+x) false (f (vlevel false v) v).
Proof.
  intros k i l m x h v [V R0] H T. split;[apply f_valid,V|].
  unfold paid_turn in T. rewrite pl_cat in T.
  eapply join;[exact R0|]. rewrite <- DD_shift.
  apply compact_positive_pass;[exact H|exact V| |exact T].
  unfold vlevel. destruct v;[contradiction|cbn [length];lia].
Qed.
Lemma step_zero : forall k i l m h a v, reachable k l h true (a::v) ->
    Nat.odd h=true -> paid_turn i l m ->
    reachable (k+(i+32)) (m++Y) (a-1) false (Nat.iter (h+1) (f (length v)) (v++[4])).
Proof.
  intros k i l m h a v [V R0] H T. split.
  - apply (iter_invariant valid);[apply f_valid|apply valid_pad,V].
  - rewrite pl_cat. eapply join;[exact R0|]. apply outside_zero;assumption.
Qed.
