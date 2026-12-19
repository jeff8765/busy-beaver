(** The finite and inductive part of the argument that remains to be
    discharged. In particular the route starts after the common entry,
    ends before the final turn and counts successful probes only. *)
From Five Require Export Five Final.
From Four Require Import Growth4.
From Return Require Import Growth.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque Nat.iter diagonal.

Definition checkpoint := DD (pl blank commonLeft) commonA false commonV.
Theorem from_blank : Eblank ==> checkpoint.
Proof. exact (proj2 common_path). Qed.

Definition tests n m j l u := 148+4*n+2*m+2*j+2*l+u.
Definition middle : Prop :=
  exists (n m j l u:nat) (a b c d e:nat->nat)
         (p:nat->nat) (h:nat) (z:bool) (v:list nat),
    witness 272 41 117 n a /\
    161<a n /\ restart 40 110 (a n) m b /\
    161<b m /\ restart 40 70 (b m) j c /\
    161<c j /\ restart 40 110 (c j) l d /\
    161<d l /\ restart 82 322 (d l) u e /\
    e u<h /\ valid v /\
    route mode208 (tests n m j l u) checkpoint
        (DD (pl blank (last_word p)) h z v).

Theorem conditional_six : middle -> exists t s k,
  comparisons k t s /\ D5 <= k /\ D6 < s-1 /\ s<t.
Proof.
  intros (n & m & j & l & u & a & b & c & d & e & p & h & z & v &
    W0 & A0 & R1 & B0 & R2 & C0 & R3 & D0 & R4 & H & V & Path).
  destruct (five_stages n a m b j c l d u e W0 A0 R1 B0 R2 C0 R3 D0 R4)
    as [K L0].
  destruct (terminal _ p h z v ltac:(lia) V (rt_pre _ _ _ _ _ from_blank Path))
    as (t & s & J & Low & High).
  exists t,s,(tests n m j l u). split; [exact J|]. unfold tests. lia.
Qed.

(** The displayed bound applies separately to both scores and times.
    In the four comparisons t and s refer to the original W208-I. *)
Theorem five_rounds : middle -> exists t s k,
  run_Z w208i t s /\
  run_Z more_ones (t+4) (s+1) /\
  run_Z equal_ones (t+2*k+8) s /\
  run_Z more_time (t+4*k+10) (s-1) /\
  diagonal (diagonal (diagonal (diagonal (diagonal 273)))) <= k /\
  diagonal (diagonal (diagonal (diagonal (diagonal (diagonal 273))))) < s-1 /\
  s<t.
Proof.
  intro H. destruct (conditional_six H) as (t & s & k & (T & O & E0 & U) & P0).
  exists t,s,k. split; [exact T|]. split; [exact O|]. split; [exact E0|].
  split; [exact U|exact P0].
Qed.
Print Assumptions five_rounds.
