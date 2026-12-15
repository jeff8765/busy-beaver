(** All seven choices of the starting state on the unrenamed December graph. *)
From H7 Require Export HStatement.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition escape r : cfg := (D,(zz,S0,S0 >> S0 >> S0 >> S0 >> r)).
Lemma always_left : forall r, ~ halts tmH (escape r).
Proof.
  intros r. apply (progress_nonhalt_simple tmH side escape r).
  intros t. exists (S0 >> S0 >> S1 >> t).
  unfold escape. eapply progress_intro;[prove_step|]. do 26 hs. done_h.
Qed.
Lemma d_forever : ~ halts tmH (blank D).
Proof.
  pose proof (always_left zz) as V. unfold escape in V. rewrite !zz_cons in V. exact V.
Qed.
Lemma e_forever : ~ halts tmH (blank E).
Proof.
  eapply multistep_nonhalt;[|exact (always_left (S1 >> S0 >> S0 >> S1 >> zz))].
  unfold blank,escape. do 16 hs. done_h.
Qed.
Lemma score_G : run_score (blank G) hscore.
Proof.
  destruct score_A as [u [V W]]. exists u. split;[|exact W].
  unfold blank. eapply evstep_step;[prove_step|].
  change ((A,(S0 >> zz,S0,zz)) -->* u). rewrite zz_cons. exact V.
Qed.
Definition score_from (q:Q) n :=
    halts tmH (blank q) /\ certificate tmH (blank q) n /\
    forall u y, blank q -->* u -> halted tmH u -> ones u y -> y=n.
Lemma score_intro : forall q n, run_score (blank q) n -> score_from q n.
Proof.
  intros q n C0. split;[|split;[exact C0|]].
  - destruct C0 as [u [R0 [H _]]]. exact (halted_evstep_halts _ _ _ R0 H).
  - destruct C0 as [u [R0 [H J]]]. intros v y R1 H1 N.
    pose proof (halted_unique tmH (blank q) v u R1 R0 H1 H) as T. subst v.
    exact (ones_unique u y n N J).
Qed.
Theorem all_starts : forall q,
  match q with
  | A | G => score_from q hscore
  | B | F => score_from q bscore
  | C => score_from q cscore
  | D | E => ~ halts tmH (blank q)
  end.
Proof.
  intros [];[exact (score_intro A _ score_A)|exact (score_intro B _ score_B)
           |exact (score_intro C _ score_C)|exact d_forever|exact e_forever
           |exact (score_intro F _ score_F)|exact (score_intro G _ score_G)].
Qed.
Print Assumptions all_starts.
