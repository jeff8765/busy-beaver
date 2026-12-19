(** Join the middle of the computation with both endpoint proofs. *)
From Five Require Export SevenStages Final.
From Four Require Import Growth4.
From Return Require Import Growth.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque Nat.iter diagonal.

Definition middle : Prop :=
  exists (n m j l u z0 w0:nat) (a b c d e g f0:nat->nat)
         (p:bits) (a0 h:nat) (z:bool) (v:list nat) (k:nat),
    witness 361 109 311 n a /\
    161<a n /\ restart 109 311 (a n) m b /\
    161<b m /\ restart 109 202 (b m) j c /\
    161<c j /\ restart 109 311 (c j) l d /\
    161<d l /\ restart 109 202 (d l) u e /\
    161<e u /\ restart 109 311 (e u) z0 g /\
    161<g z0 /\ restart 109 202 (g z0) w0 f0 /\
    f0 w0<h /\ valid v /\
    route mode140 k checkpoint
        (DD (pl blank (last_word p a0)) h z v).

Theorem conditional_eight : middle -> exists t s,
  run_Z b19027 t s /\ D8 < s /\ s+1<t.
Proof.
  intros (n & m & j & l & u & z0 & w0 & a & b & c & d & e & g & f0 & p & a0 & h & z & v & k &
    W0 & M1 & R1 & M2 & R2 & M3 & R3 & M4 & R4 & M5 & R5 & M6 & R6 & H & V & Path).
  pose proof (seven_stages n a m b j c l d u e z0 g w0 f0 W0 M1 R1 M2 R2 M3 R3 M4 R4 M5 R5 M6 R6) as L0.
  assert (P:2<=D8).
  { unfold D8,D7,D6,D5,D4,D3,D2. repeat apply diag_min. lia. }
  destruct (terminal k p a0 h z v ltac:(lia) V Path) as (t & s & J & Low & High).
  exists t,s. split; [exact J|]. lia.
Qed.
Print Assumptions conditional_eight.
