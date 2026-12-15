(** Both sides of the cutoff use the same machine on a blank tape.
    The time is the number of literal transitions, including 1RZ. *)
From G12 Require Export UAbsorb GrahamEight.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Local Opaque f evalR commonA commonV Nat.iter fin_fgh omega g
  start_table drive first_word final_word plans ceiling8 travel_cost anchor_bound.

Lemma endpoint_price : forall x m l r k, honest x l r -> wins x m=true ->
   limited ceiling8 r (vals l m) k ->
   journey k commonLeft UEnvelope.initial (view final_word (vals l m)) r ->
   exists n score, run_Z champion n score /\ n<ceiling8.
Proof.
  intros x m l [h z v] k [H [j [rho M]]] B T J.
  change (models x l h z v H j rho) in M.
  unfold wins in B. repeat rewrite andb_true_iff in B.
  destruct B as [[[Z P] L] N]. apply Nat.eqb_eq in L.
  rewrite (flag_ok M) in Z. subst z.
  pose proof (wallet_ok M) as W.
  pose proof (lpos_ok _ _ P l (funds W) (count_vars W)) as G.
  rewrite (height M) in G.
  assert (A:length (vals l m)=1) by (unfold vals;rewrite length_map;assumption).
  destruct (vals l m) as [|a [|b w]];cbn [length] in A;try discriminate.
  rewrite finish_view in J.
  destruct T as [t [U [K [V [D [[Y F] C]]]]]].
  cbn [vec remH] in V,Y,F.
  pose proof (mark_nth t [a] 0 D) as R. cbn [nth] in R.
  pose proof (from_blank k _ _ J) as E.
  change (reachable (travel_cost k) (terminal 32 (2*Z.to_nat a+1)) h true v) in E.
  destruct (ending k _ _ _ t E ltac:(lia) ltac:(lia) F ltac:(lia) Y V)
     as [n [score [B L0]]].
  exists n,score. split;[exact B|].
  exact (Nat.le_lt_trans _ _ _ (Nat.le_trans _ _ _ L0 (absorb _ _ U K)) C).
Qed.

Theorem time_ceiling :
    exists n score, run_Z champion n score /\ n<ceiling8.
Proof.
  pose proof last_checked as C. unfold last_success in C.
  destruct (drive machine plans start_table []) as [[x m]|] eqn:D;[|discriminate].
  repeat rewrite andb_true_iff in C. destruct C as [[B _] _].
  destruct honest_start as [l M].
  destruct (record_drive machine honest sound_machine plans first_word final_word
       start_table [] x m l _ route_checked M (Forall_nil _) D)
     as [t [r [k [A [_ [L J]]]]]].
  change (journey k (view first_word []) UEnvelope.initial (view final_word (vals t m)) r) in J.
  rewrite start_view in J. exact (endpoint_price _ _ _ _ _ A B (envelope _ _ _ L) J).
Qed.

Lemma top98 : ceiling8<=F_omega_plus_one 98.
Proof.
  assert (T:fin_fgh 20 100<=omega 98).
  { change (fin_fgh 20 100<=fin_fgh 98 98). eapply Nat.le_trans;[|apply (f_index 21 98);lia].
    eapply Nat.le_trans;[|apply two_iterations;lia].
    apply f_mono;[lia|pose proof (many_times 20 98 ltac:(lia) ltac:(lia));lia]. }
  unfold F_omega_plus_one. rewrite itr.
  exact (it_base _ omega_steep omega_mono 97 (fin_fgh 20 100) (omega 98)
    ltac:(pose proof (steep_f 20 100 ltac:(lia));lia) T).
Qed.

Theorem exact_eight :
  exists time score, run_Z champion time score /\
    F_omega_plus_one 97 < score /\ anchor_bound < score /\
    score+2<=time /\ time<ceiling8 /\ time<F_omega_plus_one 98 /\
    g 98<score /\ time<g 99 /\
    (forall m count, run_Z champion m count -> m=time /\ count=score).
Proof.
  destruct champion_Z_anchor as [n [s [R [L [G Q]]]]].
  destruct time_ceiling as [t [v [T U]]].
  destruct (Q _ _ T) as [-> ->].
  destruct champion_Z97 as [m [w [Y [K _]]]].
  destruct (Q _ _ Y) as [-> ->].
  pose proof comparison. pose proof top98. pose proof extra_level.
  assert (A:ceiling8<g 99) by exact eight_ceiling.
  exists n,s. split;[exact R|].
  split;[lia|]. split;[exact L|]. split;[exact G|]. split;[exact U|].
  split;[lia|]. split;[lia|]. split;[lia|exact Q].
Qed.
Check exact_eight.
Print Assumptions exact_eight.
