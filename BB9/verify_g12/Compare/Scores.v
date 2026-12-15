(** A strict comparison of actual halting scores.
    Q9 uses its original BB8.Individual92 and the G12 extension uses
    BB9.Individual92. Both scores count ones on a binary blank tape.
    The two libraries use different definitions of iteration, reconciled
    explicitly below. *)
From Compare Require Import Initial First.
From Q9 Require Import Q9Rules Q9Statement.
From G12 Require ZResult GEndpoint GNorm ZPower.
From GCert Require Fgh.
Set Default Goal Selector "!".
Local Open Scope nat_scope.

Lemma cap_same : forall n, cap n n=f_omega1 n.
Proof. reflexivity. Qed.
Local Opaque f f_omega cap iter f_omega1.
Theorem q9_upper :
    forall c N, c0 -->* c -> halted tm c -> ones c N ->
      N <= f_omega1 (f 6 8).
Proof.
  apply (every_halt (fun N=>N<=f_omega1 (f 6 8))).
  destruct (first_size all_rules_ok) as [y [p [B0 [U [P0 [Y [L D]]]]]]].
  destruct (first_cap all_rules_ok y p U P0 Y) as [c [n [B1 [H [W K]]]]].
  exists c,n. split;[eapply evstep_trans;eassumption|]. split;[exact H|]. split;[exact W|].
  rewrite <-cap_same. exact (Nat.le_trans _ _ _ K (cap_mono _ _ _ _ L D)).
Qed.

Local Transparent f f_omega f_omega1 iter Fgh.fin_fgh.
Lemma same_iter : forall (a b:nat->nat), (forall x, a x=b x) ->
    forall n x, iter n a x=Nat.iter n b x.
Proof.
  intros a b E n. induction n; intro x; [reflexivity|].
  change (a (iter n a x)=b (Nat.iter n b x)). rewrite E,IHn. reflexivity.
Qed.
Lemma same_fgh : forall k x, f k x=Fgh.fin_fgh k x.
Proof.
  induction k; intro x.
  - reflexivity.
  - rewrite f_S,Fgh.f_iter. exact (same_iter _ _ IHk x x).
Qed.
Lemma same_diagonal : forall x, f_omega1 x = ZPower.diagonal x.
Proof.
  intro x. exact (same_iter f_omega Fgh.omega (fun t=>same_fgh t t) x x).
Qed.
Local Opaque f f_omega f_omega1 Fgh.fin_fgh iter ZPower.diagonal ZPower.stake.
Lemma stake_higher : f 6 8<=ZPower.stake.
Proof.
  assert (D:f 6 8<=f 8 (f 8 100)).
  { eapply Nat.le_trans with (m:=f 6 (f 8 100));[apply f_mono|apply raise_f].
    - pose proof (f_id 8 100). lia.
    - pose proof (f_id 8 100). lia.
    - lia. }
  rewrite (same_fgh 8 (f 8 100)),(same_fgh 8 100) in D. exact D.
Qed.
Theorem q9_vs_countdown :
    exists time score,
     GEndpoint.run_Z GNorm.champion time score /\ score<time /\
     (forall c N, c0 -->* c -> halted tm c -> ones c N -> N<score).
Proof.
  destruct ZResult.countdown_Z as [time [score [R [H [K _]]]]].
  exists time,score. split;[exact R|]. split;[lia|].
  intros c N T L W. pose proof (q9_upper _ _ T L W).
  pose proof (f_omega1_mono _ _ stake_higher) as D. rewrite (same_diagonal ZPower.stake) in D.
  lia.
Qed.

Theorem both_scores :
    exists c N time score,
    c0 -->* c /\ halted tm c /\ ones c N /\
    GEndpoint.run_Z GNorm.champion time score /\
    N<=f_omega1 (f 6 8) /\ f_omega1 (f 6 8)<score /\ score<time.
Proof.
  destruct q9_halting_config as [c [N [B [H [O _]]]]].
  destruct ZResult.countdown_Z as [time [score [R [U [K _]]]]].
  exists c,N,time,score. split;[exact B|]. split;[exact H|]. split;[exact O|].
  split;[exact R|]. split;[exact (q9_upper _ _ B H O)|].
  pose proof (f_omega1_mono _ _ stake_higher) as D. rewrite (same_diagonal ZPower.stake) in D.
  lia.
Qed.

Check Q9Statement.q9_table.
Check GNorm.champion_table.
Check q9_upper.
Check both_scores.
Print Assumptions Q9Statement.q9_table.
Print Assumptions GNorm.champion_table.
Print Assumptions q9_upper.
Print Assumptions q9_vs_countdown.
Print Assumptions both_scores.
