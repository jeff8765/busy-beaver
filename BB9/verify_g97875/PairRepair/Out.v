(** Both final turns start at a height above the input level to
    the last exceptional pass. The older powers have ranks 0 and 1. *)
From PairRepair Require Export Path.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque Nat.iter f big pulse Nat.pow evalR factorM Q0 raw.

Definition exit_bank (b:bank) : bool :=
  flagC (slots b) && asks (leap 1) (heightC (slots b)).

Theorem exit_bank_ok E b c : realizes E b c -> exit_bank b=true ->
    table E 1%N < remH (counters c).
Proof.
  intros (A & _ & S0 & _) G. apply andb_true_iff in G as [_ L].
  pose proof (asks_ok E (leap 1) _ _ A (proj1 S0) L) as H.
  cbn [wanted] in H. lia.
Qed.

Theorem exit_bank_flag E b c : realizes E b c -> exit_bank b=true ->
    flag (counters c)=true.
Proof.
  intros (_ & _ & S0 & _) G. apply andb_true_iff in G as [L _].
  rewrite <- (proj1 (proj2 S0)). exact L.
Qed.

Theorem exit_large u E F b c a : history u E F -> upto E=1%N ->
  a<=current E -> realizes F b c -> exit_bank b=true ->
  a<remH (counters c) /\ flag (counters c)=true.
Proof.
  intros H U L W G. split;[|exact (exit_bank_flag _ _ _ W G)].
  pose proof (exit_bank_ok _ _ _ W G) as A.
  rewrite (ext_eq (hist_ext H) 1%N ltac:(lia)) in A.
  unfold current in L. rewrite U in L. lia.
Qed.
Print Assumptions exit_large.
