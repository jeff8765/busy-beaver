(** Join the middle of the computation with both endpoint proofs. *)
From UFive Require Export Six Final.
From UFour Require Import Growth4.
From UReturn Require Import Growth.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque Nat.iter diagonal.

Definition middle : Prop :=
  exists (n m j l u z0:nat) (a b c d e g:nat->nat)
         (p:bits) (a0 h:nat) (z:bool) (v:list nat) (k:nat),
    witness 361 109 311 n a /\
    161<a n /\ restart 109 202 (a n) m b /\
    161<b m /\ restart 109 311 (b m) j c /\
    161<c j /\ restart 109 202 (c j) l d /\
    161<d l /\ restart 109 311 (d l) u e /\
    161<e u /\ restart 109 202 (e u) z0 g /\
    g z0<h /\ valid v /\
    route mode140 k checkpoint
        (DD (pl blank (last_word p a0)) h z v).

Theorem conditional_seven : middle -> exists t s,
  run_Z u18 t s /\ D7 < s /\ s+1<t.
Proof.
  intros (n & m & j & l & u & z0 & a & b & c & d & e & g & p & a0 & h & z & v & k &
    W0 & A0 & R1 & B0 & R2 & C0 & R3 & D0 & R4 & E00 & R5 & H & V & Path).
  pose proof (six_stages n a m b j c l d u e z0 g W0 A0 R1 B0 R2 C0 R3 D0 R4 E00 R5) as L0.
  assert (P:2<=D7).
  { unfold D7,D6,D5,D4,D3,D2. repeat apply diag_min. lia. }
  destruct (terminal k p a0 h z v ltac:(lia) V Path) as (t & s & J & Low & High).
  exists t,s. split; [exact J|]. lia.
Qed.
Print Assumptions conditional_seven.
