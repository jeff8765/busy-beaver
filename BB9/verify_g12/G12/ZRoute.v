(** The total number of costly turns is bounded by the length of
    the vector that survives. One cycle uses at most 11 units and
    increases the length by three. Exposure uses three and gains one. *)
From G12 Require Export ZCells.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Local Opaque f evalR Nat.iter source rounds.

Definition checkpoint k := exists w,
    2<=length w /\ travel (4*length w+1) (bank k endWord) 0 true w.

Lemma path_to_checkpoint : forall m k j i v, 1<=j -> length v=j+1 ->
    i<=4*length v -> travel i (bank (2+k) activeWord) (2*m+2) false v ->
    checkpoint (2+k).
Proof.
  induction m as [|m IH];intros k j i v J L B T.
  - exists v. split;[lia|].
    eapply travel_up;[|exact (jump_stop_cycle i k v T)]. lia.
  - replace (2*S m+2) with (2*m+4) in T by lia.
    exact (IH k (j+3) (11+i) (pump j v) ltac:(lia) (pump_len j v)
       ltac:(rewrite pump_len;lia) (jump_cycle _ _ _ _ _ L T)).
Qed.

Lemma first_checkpoint : checkpoint (2*(rounds-1)+3).
Proof.
  pose proof stake_lb. pose proof (proj2 source_split).
  destruct wide_seed as [v [L R]].
  destruct (wide_setup _ _ L R) as [u [U J]].
  rewrite (proj1 source_split) in U.
  destruct (wide_build _ _ _ _ U) as [[|a w] [P0 W]];[cbn [length] in W;lia|].
  cbn [length] in W.
  assert (N:w<>[]) by (intro T;subst;cbn in W;lia).
  destruct (proj1 (proj1 P0)) as [E A].
  replace (1+2*rounds+1) with (1+(2+(2*rounds-1))) in P0 by lia.
  pose proof (wide_restart _ _ _ _ N P0) as Q.
  apply Nat.even_spec in E. destruct E as [m E]. subst a.
  replace (2*(rounds-1)+3) with (2+(2*rounds-1)) by lia.
  eapply (path_to_checkpoint m _ (length w));[lia| | |exact Q].
  - apply f_length.
  - rewrite f_length. lia.
Qed.
Lemma next_checkpoint : forall k, checkpoint (4+k) -> checkpoint (2+k).
Proof.
  intros k [[|a v] [L T]];[cbn [length] in L;lia|].
  cbn [length] in L. assert (N:v<>[]) by (intro E;subst;cbn in L;lia).
  destruct (proj1 (proj1 T)) as [E A].
  pose proof (jump_expose _ (2+k) a v N T) as U.
  apply Nat.even_spec in E. destruct E as [m E]. subst a.
  eapply (path_to_checkpoint m _ (length v+1));[lia| | |exact U].
  - rewrite length_app. cbn [length]. lia.
  - rewrite length_app. cbn [length]. lia.
Qed.
Lemma all_checkpoints : forall c, checkpoint (2*c+3) -> checkpoint 3.
Proof.
  induction c as [|c IH];intros T;[exact T|].
  replace (2*S c+3) with (4+(2*c+1)) in T by lia.
  pose proof (next_checkpoint _ T) as V.
  replace (2+(2*c+1)) with (2*c+3) in V by lia. apply IH,V.
Qed.
Theorem last_checkpoint : checkpoint 3.
Proof. exact (all_checkpoints _ first_checkpoint). Qed.
Print Assumptions last_checkpoint.
