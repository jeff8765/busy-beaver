(** Actual running time, including the step into Z, compared with
    the final number of ones after that step. Both lower and upper
    calculations start from the blank tape. *)
From Ceiling Require Time.
From Cross Require Complete.
From GCert Require Import Fgh.
From Coq Require Import Lia PeanoNat.
Set Default Goal Selector "!".
Open Scope nat_scope.

Local Notation D := Return.Growth.diagonal.
Local Notation run := G12.GEndpoint.run_Z.
Local Notation bank := Bank.GNorm.champion.
Local Notation table := Five.Tables.program.

Lemma iter_gap : D (D 273) < D (D (D (D (D (D 273))))).
Proof.
  assert (E:steep D).
  { intros x X. unfold Return.Growth.diagonal. pose proof (it_up _ omega_steep x x X). lia. }
  assert (P:Nat.iter 2 D 273 < Nat.iter 6 D 273).
  { pose proof (it_mono _ E 2 6 273 ltac:(lia) ltac:(lia)). lia. }
  rewrite !its,it0 in P. exact P.
Qed.

(** The two copies of run_Z are definitionally equal. *)
Theorem countdown_time :
    exists t s, run bank t s /\ s<t /\ t<D (D 273).
Proof. exact Ceiling.Time.bank_ceiling. Qed.

Theorem actual_comparison :
    exists t s, run bank t s /\ s<t /\ t<D (D 273) /\
       forall v, exists t' s', run (table v) t' s' /\ t<s' /\ s'<t'.
Proof.
  destruct countdown_time as (t & s & R & P & K).
  exists t,s. split; [exact R|]. split; [exact P|]. split; [exact K|].
  intros v. destruct (Cross.Complete.nine_state_bound v) as (a & b & T & S0 & L).
  exists a,b. split;[exact T|]. split;[|exact L].
  exact (Nat.lt_trans _ _ _ K (Nat.lt_trans _ _ _ iter_gap S0)).
Qed.

Theorem beats_countdown v t s r b :
    run bank t s -> run (table v) r b -> s<t /\ t<b /\ b<r.
Proof.
  intros P Q. destruct actual_comparison as (t0 & s0 & R & J & _ & U).
  destruct (U v) as (r0 & b0 & Y & K & L).
  destruct (Bank.GEndpoint.run_Z_unique bank t s t0 s0 P R) as [E H].
  destruct (Bank.GEndpoint.run_Z_unique (table v) r b r0 b0 Q Y) as [A B].
  subst. exact (conj J (conj K L)).
Qed.

Print Assumptions countdown_time.
Print Assumptions actual_comparison.
Print Assumptions beats_countdown.
