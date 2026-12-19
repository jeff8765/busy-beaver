(** This file imports both blank-tape lower bounds and the W208-I
    ceiling. The certificates share the same definition of a run. *)
Require Size.Separation Link.Runs Cross.Complete PairCross.Complete.
From Coq Require Import PeanoNat.
Set Default Goal Selector "!".
Open Scope nat_scope.

Local Notation run := G12.GEndpoint.run_Z.
Local Notation new_program := PairFive.Tables.program.
Local Notation old_program := Five.Tables.program.
Local Notation bank := Bank.GNorm.champion.

Theorem all_scores v w t s n b :
 run (old_program v) t s -> run (new_program w) n b -> s<b.
Proof.
 intros T N.
 destruct (PairCross.Complete.nine_state_bound w) as (p & q & M & L & _).
 destruct (Cross.Conventions.unique_counts _ _ _ _ _ N M) as [_ ->].
 exact (Size.Separation.score_separation v t s q T L).
Qed.

Theorem ordered_runs v w :
 exists a b t s n r,
   run bank a b /\ run (old_program v) t s /\ run (new_program w) n r /\
   b<a /\ a<s /\ s<t /\ s<r /\ r<n.
Proof.
 destruct Link.Runs.actual_comparison as (a & b & B & X & _ & R).
 destruct (R v) as (t & s & T & Y & U).
 destruct (PairCross.Complete.nine_state_bound w) as (n & r & N & _ & V).
 exists a,b,t,s,n,r. do 6 (split;[assumption|]).
 split;[exact (all_scores _ _ _ _ _ _ T N)|exact V].
Qed.
Print Assumptions all_scores.
Print Assumptions ordered_runs.
