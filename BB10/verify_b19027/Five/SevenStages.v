(** Growth implication for the seven rounds of the 140-fold machine.
    Each premise describes an arithmetic witness in the paper argument. *)
From Four Require Import Growth4.
From Return Require Import Growth Pulses.
From GCert Require Import Frame.
From G12 Require Import GResidue.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque omega fin_fgh Nat.iter big diagonal.

Definition D8 := diagonal D7.

Theorem seven_stages n a m b j c l d u e z0 g w0 f0 :
  witness 361 109 311 n a ->
  161<a n -> restart 109 311 (a n) m b ->
  161<b m -> restart 109 202 (b m) j c ->
  161<c j -> restart 109 311 (c j) l d ->
  161<d l -> restart 109 202 (d l) u e ->
  161<e u -> restart 109 311 (e u) z0 g ->
  161<g z0 -> restart 109 202 (g z0) w0 f0 ->
  D8 <= f0 w0.
Proof.
 intros W0 M1 R1 M2 R2 M3 R3 M4 R4 M5 R5 M6 R6.
 assert (P2:D2<=a n) by exact (first_stage _ _ W0).
 assert (U2:2<=D2) by (unfold D2;apply diag_min,diag_min;lia).
 assert (P3:D3<=b m).
 { eapply Nat.le_trans; [|exact (advance 109 311 _ _ _ ltac:(lia) ltac:(lia) M1 R1)].
   exact (diagonal_up _ _ U2 P2). }
 assert (U3:2<=D3) by exact (diag_min D2 U2).
 assert (P4:D4<=c j).
 { eapply Nat.le_trans; [|exact (advance 109 202 _ _ _ ltac:(lia) ltac:(lia) M2 R2)].
   exact (diagonal_up _ _ U3 P3). }
 assert (U4:2<=D4) by exact (diag_min D3 U3).
 assert (P5:D5<=d l).
 { eapply Nat.le_trans; [|exact (advance 109 311 _ _ _ ltac:(lia) ltac:(lia) M3 R3)].
   exact (diagonal_up _ _ U4 P4). }
 assert (U5:2<=D5) by exact (diag_min D4 U4).
 assert (P6:D6<=e u).
 { eapply Nat.le_trans; [|exact (advance 109 202 _ _ _ ltac:(lia) ltac:(lia) M4 R4)].
   exact (diagonal_up _ _ U5 P5). }
 assert (U6:2<=D6) by exact (diag_min D5 U5).
 assert (P7:D7<=g z0).
 { eapply Nat.le_trans; [|exact (advance 109 311 _ _ _ ltac:(lia) ltac:(lia) M5 R5)].
   exact (diagonal_up _ _ U6 P6). }
 assert (U7:2<=D7) by exact (diag_min D6 U6).
 assert (P8:D8<=f0 w0).
 { eapply Nat.le_trans; [|exact (advance 109 202 _ _ _ ltac:(lia) ltac:(lia) M6 R6)].
   exact (diagonal_up _ _ U7 P7). }
 exact P8.
Qed.
Print Assumptions seven_stages.
