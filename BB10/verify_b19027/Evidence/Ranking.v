(** Runs from a blank tape, with the last move into Z included.
    The comparison bounds the older run's *time* by the newer
    run's *ones*. Both use the same transition semantics. *)
Require Probe.Statements UProbe.Statements.
Require UMeter.Envelope UCross.Complete Cross.Complete.
From Coq Require Import PeanoNat Lia.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Local Notation run := G12.GEndpoint.run_Z.
Local Notation earlier := UFive.Tables.u18.
Local Notation later := Five.Tables.b19027.

Lemma same_diagonal :
  UReturn.Growth.diagonal = Return.Growth.diagonal.
Proof. reflexivity. Qed.
Local Opaque Return.Growth.diagonal UReturn.Growth.diagonal Nat.iter.

Theorem strict_improvement t s u b :
  run earlier t s -> run later u b -> t<b.
Proof.
 intros X Y.
 destruct Cross.Complete.ten_state_bound as (p & q & V & W & _).
 destruct (Cross.Conventions.unique_counts _ _ _ _ _ Y V) as [_ ->].
 rewrite <- same_diagonal in W.
 exact (UMeter.Envelope.time_separation t s q X W).
Qed.

Theorem from_blank :
  exists t s u b, run earlier t s /\ run later u b /\ s<t /\ t<b /\ b<u.
Proof.
 destruct UCross.Complete.ten_state_bound as (t & s & X & _ & A).
 destruct Cross.Complete.ten_state_bound as (u & b & Y & _ & B).
 exists t,s,u,b. split;[exact X|]. split;[exact Y|]. split;[lia|].
 split;[exact (strict_improvement t s u b X Y)|lia].
Qed.
Print UFive.Tables.u18.
Print Five.Tables.b19027.
Print Assumptions UBudget.Itinerary.verified_prefix.
Print Assumptions UMeter.Itinerary.metered_run.
Print Assumptions UMeter.End.time_bound.
Print Assumptions UMeter.Envelope.U18_time_upper.
Print Assumptions UMeter.Envelope.time_separation.
Print Assumptions same_diagonal.
Print Assumptions strict_improvement.
Print Assumptions from_blank.
