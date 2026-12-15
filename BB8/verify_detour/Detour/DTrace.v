(** Recover the bit immediately to the left of the final H1 from
    the existing certificate for G12-8S. No route is recomputed. *)
From Split Require Export UResult.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Local Opaque f evalR commonA commonV Nat.iter fin_fgh omega GSeed.seed
  start_table drive first_word final_word plans ceiling172 travel_cost.

Lemma unprice : forall m c d, way m c d -> c -[gm]->* d.
Proof.
  intros m c d W. induction W;[constructor|].
  eapply evstep_trans;[eapply without_counter; eapply multistep_S;[eassumption|constructor]|assumption].
Qed.
Definition old_end := exists n l r,
     Eblank -[gm]->> n / (stH,(S0 >> l,S1,r)).

Lemma terminal_bit : forall x m l r k, honest x l r ->
   wins x m && deep x && marked x m=true ->
   journey k commonLeft Split.UEnvelope.initial (view final_word (vals l m)) r ->
   old_end.
Proof.
  intros x m l [h z v] k M0 B0 J.
  pose proof M0 as [H [j [rho M]]].
  change (models x l h z v H j rho) in M.
  apply andb_true_iff in B0 as [B0 Stamp].
  unfold wins in B0. repeat rewrite andb_true_iff in B0.
  destruct B0 as [[[[Z0 P] L] N] D0]. apply Nat.eqb_eq in L,N.
  rewrite (flag_ok M) in Z0. apply negb_true_iff in Z0. subst z.
  pose proof (wallet_ok M) as W.
  pose proof (lpos_ok _ _ P l (funds W) (count_vars W)) as G.
  rewrite (height M) in G.
  destruct m as [|a [|b [|c [|d [|e m]]]]]; cbn [length] in L;try discriminate.
  pose proof (from_blank k _ _ J) as E.
  change (reachable (travel_cost k)
    (view final_word [number l a;number l b;number l c;number l d]) h false v) in E.
  rewrite finish_view in E.
  pose proof (price_terminal _ _ _ _ _ _ _ E ltac:(lia)) as W0.
  destruct (with_counter (unprice _ _ _ W0)) as [n D].
  unfold finalConfig,fixedL,afterLeft in D. rewrite !pl_cat in D.
  eexists. eexists. eexists. exact D.
Qed.

Theorem at_halt : old_end.
Proof.
  pose proof last_checked as C. unfold last_success in C.
  destruct (drive machine plans start_table []) as [[x m]|] eqn:D;[|discriminate].
  destruct honest_start as [l M].
  destruct (record_drive machine honest sound_machine plans first_word final_word
       start_table [] x m l _ route_checked M (Forall_nil _) D)
     as [t [r [k [A [_ [L J]]]]]].
  change (journey k (view first_word []) Split.UEnvelope.initial (view final_word (vals t m)) r) in J.
  rewrite start_view in J. exact (terminal_bit _ _ _ _ _ A C J).
Qed.
