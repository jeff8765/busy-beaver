(** All three groups in one statement. We compare the score
    of the later machine to the entire time of the earlier one. *)
Require Meter.Envelope Size.Order.
From Coq Require Import PeanoNat.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Notation run := G12.GEndpoint.run_Z.
Local Notation newer := PairFive.Tables.program.
Local Notation variant := Five.Tables.program.
Local Notation bank := Bank.GNorm.champion.

Theorem beats_variants v w t s n r :
 run (variant v) t s -> run (newer w) n r -> t<r /\ r<n.
Proof.
 intros T N. destruct (PairCross.Complete.nine_state_bound w) as (p & q & M & L & U).
 destruct (Cross.Conventions.unique_counts _ _ _ _ _ N M) as [E F].
 subst n r. split;[|exact U].
 exact (Meter.Envelope.time_separation _ _ _ _ T L).
Qed.
Theorem compare_any v w a b t s n r :
 run bank a b -> run (variant v) t s -> run (newer w) n r ->
 b<a /\ a<s /\ s<t /\ t<r /\ r<n.
Proof.
 intros B V N.
 destruct (Link.Runs.beats_countdown v a b t s B V) as (L & P & Q).
 exact (conj L (conj P (conj Q (beats_variants v w t s n r V N)))).
Qed.

Theorem seven_runs :
 exists a b, run bank a b /\ b<a /\
   forall v, exists t s, run (variant v) t s /\ a<s /\ s<t /\
     forall w, exists n r, run (newer w) n r /\ t<r /\ r<n.
Proof.
 destruct Link.Runs.actual_comparison as (a & b & B & L & _ & R).
 exists a,b. split;[exact B|]. split;[exact L|]. intro v.
 destruct (R v) as (t & s & T & P & Q).
 exists t,s. split;[exact T|]. split;[exact P|]. split;[exact Q|]. intro w.
 destruct (PairCross.Complete.nine_state_bound w) as (n & r & N & _).
 exists n,r. split;[exact N|]. exact (beats_variants v w t s n r T N).
Qed.
Print Assumptions beats_variants.
Print Assumptions compare_any.
Print Assumptions seven_runs.
