(** The complete blank run, with the final write and step counted. *)
From Four Require Import More.
From FourExtra Require Import Verified Combine Counts.
From Results Require Opening Repeat1 Switch1 Repeat2 Second Switch3 Repeat4 Last.
Set Default Goal Selector "!".
Open Scope nat_scope.

Theorem all_results : arithmetic u166_programs.
Proof.
 exact (four_returns u166_programs
   Opening.opening_pass Repeat1.ordinary1 Switch1.switch1 Repeat2.ordinary3
   Second.second_bridge Switch3.switch3 Repeat4.ordinary5 Last.final_pass).
Qed.

Theorem middle_closed : Four.Finish.middle.
Proof. exact (run_middle all_results). Qed.

Theorem exact_times : clocks.
Proof. exact (visit_formula (arithmetic_route _ four_programs all_results)). Qed.

Theorem three_machines :
 exists t s, let m := t + 2 * countH t (G12.GEndpoint.active c0) in
   run_Z table211 t s /\ run_Z table205 m s /\ run_Z u166 (m+2) s /\
   diagonal (diagonal (diagonal (diagonal (diagonal 273)))) < s /\
   s < t /\ t < m /\ m < m+2.
Proof.
 destruct exact_times as
   (t & s & n & m & j & l & a & b & c & d & _ & _ & _ & _ & E & T & F & U & L).
 exists t,s. cbn zeta. rewrite E.
 split;[exact T|]. split;[exact F|]. split.
 - replace (t+2*(4*n+2*m+2*j+l+175)+2) with (t+2*(4*n+2*m+2*j+l+176)) by lia.
   exact U.
 - split;[exact (proj1 L)|]. split;[exact (proj2 L)|]. split;lia.
Qed.

Theorem five_iterates :
 exists t s, run_Z u166 t s /\
   diagonal (diagonal (diagonal (diagonal (diagonal 273)))) < s < t.
Proof.
 destruct (conditional_166 middle_closed) as (n & s & _ & R & B).
 exists (n+2),s. split; [exact R|]. change (D5<s<n+2). lia.
Qed.

(** The published time ceiling for G12-8S lies below our score. *)
Lemma prior_ceiling : diagonal 173 <= D5.
Proof.
 assert (step:forall x, 2<=x -> x<=diagonal x).
 { intros x X. pose proof (GCert.Fgh.it_up _ GCert.Fgh.omega_steep x x X) as L.
   change (x+x<=diagonal x) in L. lia. }
 apply diagonal_up;[lia|].
 apply (Nat.le_trans _ D3);[|apply step;unfold D3,D2;repeat apply diag_min;lia].
 apply (Nat.le_trans _ D2);[|apply step;unfold D2;repeat apply diag_min;lia].
 apply (Nat.le_trans _ (diagonal 273));[|apply step;apply diag_min;lia].
 apply (Nat.le_trans _ 273);[lia|apply step;lia].
Qed.

Print Assumptions middle_closed.
Print Assumptions exact_times.
Print Assumptions three_machines.
Print Assumptions five_iterates.
