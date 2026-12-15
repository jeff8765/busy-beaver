(** One statement about the literal times and scores of both machines. *)
From Roro Require Export RBound.
From G12 Require GEight GEndpoint GNorm.
From GCert Require Fgh.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Local Opaque cap Fgh.omega GEight.F_omega_plus_one.
Lemma room : Nat.iter 45 Fgh.omega 97 <= GEight.F_omega_plus_one 97.
Proof.
  rewrite <-same_cap. pose proof (cap_mono 97 45 97 ltac:(lia)) as T.
  rewrite (same_cap 97 97) in T. exact T.
Qed.
Theorem december_records :
  exists t s time score,
    GEndpoint.run_Z december t s /\
    GEndpoint.run_Z GNorm.champion time score /\
    s<=t /\ t<=Nat.iter 45 Fgh.omega 97 /\
    Nat.iter 45 Fgh.omega 97<=GEight.F_omega_plus_one 97 /\
    GEight.F_omega_plus_one 97<score /\ score<time /\ t<score.
Proof.
  destruct december_run as (t&s&R&A&B).
  destruct GEight.champion_Z97 as (time & score & X & Y & Z & _).
  exists t,s,time,score. split;[exact R|]. split;[exact X|].
  pose proof room. pose proof GEight.comparison. lia.
Qed.
Check december_records.
Print Assumptions december_records.
