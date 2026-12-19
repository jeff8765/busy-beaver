(** The literal final write and move are included in run_Z.
    BusyCoq's halts_in stops one step before them. *)
From PairFive Require Export Tables.
Set Default Goal Selector "!".
Open Scope nat_scope.


Lemma after_terminal s n t h :
  Nat.iter n (tick s) (active c0)=Some (None,t) ->
  Nat.iter (n+S h) (tick s) (active c0)=None.
Proof.
  intro H. induction h as [|h IH].
  - rewrite Nat.add_1_r,Nat.iter_succ,H. reflexivity.
  - rewrite Nat.add_succ_r,Nat.iter_succ,IH. reflexivity.
Qed.

Lemma terminal_time_le s n t m u :
  Nat.iter n (tick s) (active c0)=Some (None,t) ->
  Nat.iter m (tick s) (active c0)=Some (None,u) -> n<=m.
Proof.
  intros A B. destruct (Nat.le_gt_cases n m) as [|L];[assumption|].
  replace n with (m+S (n-S m)) in A by lia.
  rewrite (after_terminal _ _ _ _ B) in A. discriminate.
Qed.
Theorem unique_counts s n x m y :
  run_Z s n x -> run_Z s m y -> n=m /\ x=y.
Proof.
  intros (t & A & X) (u & B & Y).
  assert (n=m) by
    (apply Nat.le_antisymm;[exact (terminal_time_le _ _ _ _ _ A B)|
                           exact (terminal_time_le _ _ _ _ _ B A)]).
  subst m. rewrite A in B. injection B as <-.
  split;[reflexivity|exact (ones_unique _ _ _ X Y)].
Qed.

Theorem preceding_halt s n x :
  run_Z s n x -> exists h,n=S h /\ halts_in (parse s) c0 h.
Proof.
  intros (t & H & _). destruct n as [|n].
  - change (active c0=Some (None,t)) in H. discriminate.
  - rewrite Nat.iter_succ in H.
    destruct (Nat.iter n (tick s) (active c0)) as [[[q|] [[l a] r]]|] eqn:R;
       try discriminate.
    cbn [tick] in H.
    destruct (slot s q a) as [[[w d] [p|]]|] eqn:K;try discriminate.
    exists n. split;[reflexivity|]. exists (q,(l,a,r)).
    split;[exact (ticks_steps s n c0 (q,(l,a,r)) R)|]. cbn [halted].
    unfold parse. rewrite K. reflexivity.
Qed.
Print Assumptions unique_counts.
Print Assumptions preceding_halt.
