(** The finite and inductive part of the argument that remains to be
    discharged. In particular the route starts after the common entry,
    ends before the final turn and counts successful probes only. *)
From PairFive Require Export Five Final.
From PairFour Require Import Growth4.
From PairReturn Require Import Growth.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque Nat.iter diagonal.

Definition checkpoint := DD (pl blank commonLeft) commonA false commonV.
Theorem from_blank : Eblank ==> checkpoint.
Proof. exact (proj2 common_path). Qed.

Definition tests n m j l u := 168+2*n+m+2*j+2*l+u.
Definition middle : Prop :=
  exists (n m j l u:nat) (a b c d e:nat->nat)
         (p:nat->nat) (h:nat) (z:bool) (v:list nat),
    witness 537 44 106 n a /\
    161<a n /\ restart 67 159 (a n) m b /\
    161<b m /\ restart 44 238 (b m) j c /\
    161<c j /\ restart 44 106 (c j) l d /\
    161<d l /\ restart 67 159 (d l) u e /\
    e u<h /\ valid v /\
    route mode978 (tests n m j l u) checkpoint
        (DD (pl blank (last_word p)) h z v).

Theorem conditional_six : middle -> exists t s k,
  comparisons k t s /\ D5 <= k /\ D6 < s /\ s+1<t.
Proof.
  intros (n & m & j & l & u & a & b & c & d & e & p & h & z & v &
    W0 & A0 & R1 & B0 & R2 & C0 & R3 & D0 & R4 & H & V & Path).
  destruct (five_stages n a m b j c l d u e W0 A0 R1 B0 R2 C0 R3 D0 R4)
    as [K L0].
  destruct (terminal _ p h z v ltac:(lia) V (rt_pre _ _ _ _ _ from_blank Path))
    as (t & s & J & Low & High).
  exists t,s,(tests n m j l u). split; [exact J|]. unfold tests. lia.
Qed.

Theorem five_rounds : middle -> exists t s k,
  run_Z g97875 (t+2*k) s /\
  run_Z g101474 t (s+1) /\
  diagonal (diagonal (diagonal (diagonal (diagonal 538)))) <= k /\
  diagonal (diagonal (diagonal (diagonal (diagonal (diagonal 538))))) < s /\
  s+1<t.
Proof.
  intro H. destruct (conditional_six H) as (t & s & k & (T & O) & P0).
  exists t,s,k. split; [exact T|]. split; [exact O|exact P0].
Qed.
Print Assumptions five_rounds.
