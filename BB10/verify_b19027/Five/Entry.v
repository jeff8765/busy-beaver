(** The split-state transitions preserve the literal 2019-step entry,
    proved from scratch for this core in Seven.GBlank and Seven.GEntry. *)
From Five Require Export Tables.
Set Default Goal Selector "!".
Open Scope nat_scope.
Definition checkpoint := DD (pl blank commonLeft) commonA false commonV.
Lemma before_all : forall k c, route mode140 k checkpoint c ->
    exists n, c0 -[parse b19027]->> n / named c.
Proof.
  intros k c R. assert (T : route mode140 k Eblank c).
  { eapply rt_pre; [exact (proj2 common_path)|exact R]. }
  exact (account _ _ _ T).
Qed.
Print Assumptions before_all.
