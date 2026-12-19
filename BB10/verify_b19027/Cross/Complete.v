(** The literal ten-state table run on a blank tape. *)
From Cross Require Import All.
From Return Require Import Growth.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque Nat.iter diagonal.

Theorem complete_arithmetic : arithmetic programs140.
Proof. exact (checks140). Qed.

Theorem ten_state_bound : exists t s, run_Z b19027 t s /\
  diagonal (diagonal (diagonal (diagonal (diagonal (diagonal (diagonal (diagonal 362))))))) < s /\
  s+1<t.
Proof. exact (from_words _ seven_programs complete_arithmetic). Qed.

Theorem BB10_lower : forall B,
  (forall tm n, halts_in tm c0 n -> n<=B) ->
  diagonal (diagonal (diagonal (diagonal (diagonal (diagonal (diagonal (diagonal 362))))))) < B.
Proof. exact (busy_bound ten_state_bound). Qed.

Theorem every_run t s : run_Z b19027 t s ->
  diagonal (diagonal (diagonal (diagonal (diagonal (diagonal (diagonal (diagonal 362))))))) < s /\
  s<t-1.
Proof. exact (literal_counts ten_state_bound t s). Qed.
Print Assumptions complete_arithmetic.
Print Assumptions ten_state_bound.
Print Assumptions BB10_lower.
Print Assumptions every_run.
