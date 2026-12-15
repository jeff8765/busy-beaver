(** Rank accounting. At boundary D there is a budget for n more
    plans, and six iterations in reserve. A rise replaces D by F_D(D)
    and makes every current number small again. *)
From Split Require Export UPhase.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Local Opaque omega Nat.iter fin_fgh.

Fixpoint rises b ps :=
   match ps with
   | [] => 0
   | p::qs =>
       let z:=rises (after b p) qs in if inc_rank b p then S z else z
   end.

Definition budget d n b r v k :=
  exists m t, account b m t r v k /\ d<=t /\
     Nat.iter n (fin_fgh 2) m + 6 <= d /\
     Nat.iter (n+6) (fin_fgh (d-1)) t <= omega d.

Lemma omega_one : forall d, 1<=d -> omega d=Nat.iter d (fin_fgh (d-1)) d.
Proof.
  intros [|d] E;[lia|]. replace (S d-1) with d by lia. reflexivity.
Qed.
Lemma fresh_budget : forall n b r v k m d, account b m d r v k ->
   Nat.iter n (fin_fgh 2) m + 6 <= d -> budget d n b r v k.
Proof.
  intros n b r v k m d A C. pose proof (proj1 A) as M.
  pose proof (it_up _ (steep_f 2) n m ltac:(lia)).
  exists m,d. split;[exact A|]. split;[lia|]. split;[exact C|].
  rewrite omega_one by lia. apply many_steps;lia.
Qed.

Lemma renew : forall d n b r v k,
   budget d n b r v k -> budget (omega d) n tight r v k.
Proof.
  intros d n b r v k [m [t [A [D [B T]]]]].
  pose proof (proj1 A) as M.
  pose proof (it_up _ (steep_f 2) n m ltac:(lia)) as S.
  pose proof (it_mono _ (steep_f (d-1)) n (n+6) t ltac:(lia) ltac:(lia)) as U.
  pose proof (any_iter 2 (d-1) n t ltac:(lia) ltac:(lia)) as W.
  pose proof (it_up _ (steep_f 2) n t ltac:(lia)) as V.
  apply (fresh_budget _ _ _ _ _ t);[|lia].
  destruct (restart _ _ _ _ _ _ A ltac:(lia)) as [N [K [G [X L]]]].
  split;[exact N|]. split;[exact K|]. split;[exact G|]. split;[exact X|].
  eapply full_raise;[|exact L]. lia.
Qed.

Lemma progress_plan : forall d n b p r v s w i k,
    job p r v s w i -> fit_plan p=true ->
    budget d (S n) (active_flags b p) r v k ->
    budget d n (after b p) s w (k+i).
Proof.
  intros d n b p r v s w i k J F [m [t [A [D [B T]]]]].
  pose proof (proj1 A) as M.
  pose proof (many_steps 2 m 1 (S n) ltac:(lia) ltac:(lia)) as U.
  change (fin_fgh 2 m<=Nat.iter (S n) (fin_fgh 2) m) in U.
  pose proof (steep_f 2 m ltac:(lia)).
  exists (fin_fgh 2 m),(fin_fgh (d-1) t). split.
  - exact (one_job _ _ _ _ _ _ J b m t k d F ltac:(lia) D A).
  - split;[pose proof (steep_f (d-1) t ltac:(lia));lia|].
    rewrite itr in B. cbn [Nat.add] in T. rewrite itr in T. auto.
Qed.

Definition limited c r v k :=
  exists t, 100<=t /\ k<=t /\ length (vec r)<=t /\ marks t v /\
    full t r /\ fin_fgh 5 t<c.

Lemma end_budget : forall d b r v k,
    budget d 0 b r v k -> limited (omega d) r v k.
Proof.
  intros d b r v k [m [t [[M [K [G [V L]]]] [D [B T]]]]].
  rewrite it0 in B. destruct G as [G _].
  exists t. split;[lia|]. split;[lia|]. split;[lia|].
  split;[eapply mark_up;[|exact V];lia|]. split;[exact L|].
  pose proof (it_mono _ (steep_f (d-1)) 1 (0+6) t ltac:(lia) ltac:(lia)) as C.
  change (fin_fgh (d-1) t + 5 <= Nat.iter (0+6) (fin_fgh (d-1)) t) in C.
  pose proof (f_index 5 (d-1) t ltac:(lia) ltac:(lia));lia.
Qed.

Theorem total_budget : forall ps r v s w j, journal ps r v s w j ->
   forall d b k, forallb fit_plan ps=true -> budget d (length ps) b r v k ->
   limited (Nat.iter (S (rises b ps)) omega d) s w (k+j).
Proof.
  intros ps r v s w j J. induction J as [r v|p ps r v s w u y i j X Y I];
    intros d b k F B.
  - cbn [rises]. rewrite its,it0,Nat.add_0_r. exact (end_budget _ _ _ _ _ B).
  - cbn [forallb] in F. apply andb_true_iff in F as [F G].
    cbn [length] in B. rewrite Nat.add_assoc. cbn [rises].
    destruct (inc_rank b p) eqn:M.
    + assert (C:budget (omega d) (S (length ps)) (active_flags b p) r v k).
      { unfold active_flags. rewrite M. exact (renew _ _ _ _ _ _ B). }
      rewrite itr.
      exact (I _ _ _ G (progress_plan _ _ _ _ _ _ _ _ _ _ X F C)).
    + assert (C:budget d (S (length ps)) (active_flags b p) r v k).
      { unfold active_flags. rewrite M. exact B. }
      exact (I _ _ _ G (progress_plan _ _ _ _ _ _ _ _ _ _ X F C)).
Qed.
