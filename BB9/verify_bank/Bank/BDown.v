(** Each round spends one P and lifts the lower estimate through omega.
    The flag can have either value at the intermediate fold. *)
From Bank Require Export BSweep.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque f evalR big Nat.iter omega.

Definition ready k x :=
  exists h b t, path (bank k W) h false (b::t) /\
    good 2 h /\ good 4 b /\ x+3<=length t /\ 8*omega x+32<=b.
Definition terminal x := exists h b t, path W h false (b::t) /\ 0<h /\ x<b.

Lemma ready_from_high : forall k h d x, 2<=x -> x+3<=d -> good 2 h ->
    charged (bank k W) h d -> ready k x.
Proof.
  intros k h d x X0 D E [a [b [t [R [L H]]]]].
  destruct (high_growth d a b x H X0 ltac:(lia)) as [A B0].
  pose proof (proj1 (proj1 R)) as H0.
  exists h,a,(b::t). split;[exact R|]. split;[exact E|].
  split;[split;[exact (proj1 H0)|lia]|]. cbn [length]. lia.
Qed.

Lemma return_to_bank : forall k a b j z x, 2<=x -> x+4<=j ->
    at_zero (bank k signal) z a b j -> ready k x.
Proof.
  intros k a b j z x X0 D R.
  destruct (even_start _ _ _ _ _ R) as [A B0].
  destruct z.
  - apply (ready_from_high k a j x X0 ltac:(lia) A).
    exact (fold_true _ _ _ _ _ R (signal_one k)).
  - apply (ready_from_high k (b-2) (j-1) x X0 ltac:(lia) (good_m2 _ _ B0)).
    exact (fold_false _ _ a b j ltac:(lia) R (signal_zero k)).
Qed.

Lemma one_block : forall k x, 2<=x -> ready (S k) x -> ready k (omega x).
Proof.
  intros k x X0 [h [b [t [R [E [B0 [D K]]]]]]].
  pose proof (use_zero _ _ h b t ltac:(lia) R E B0 (spend k)) as U.
  destruct (split_even (b-2) (fewer _ B0)) as [z Z].
  destruct (settle _ _ _ z (same_signal k) U Z) as [a [c [J H]]].
  pose proof (quarters (b-2)). pose proof (omega_steep x X0).
  exact (return_to_bank k a c (length t+(b-2)/4) z (omega x) ltac:(lia) ltac:(lia) J).
Qed.
Theorem down : forall k x, 2<=x -> ready k x -> terminal (Nat.iter k omega x).
Proof.
  induction k as [|k IH];intros x X0 R.
  - rewrite it0. destruct R as [h [b [t [R [[E H] [B0 [D K]]]]]]].
    exists h,b,t. split;[exact R|]. pose proof (omega_steep x X0). lia.
  - rewrite itr. apply IH;[pose proof (omega_steep x X0);lia|].
    exact (one_block k x X0 R).
Qed.
Lemma terminal_down : forall x y, x<=y -> terminal y -> terminal x.
Proof.
  intros x y K [h [b [t [R V]]]]. exists h,b,t. split;[exact R|lia].
Qed.
Print Assumptions down.
