(** Growth implication for the six rounds of the 140-fold machine.
    Each premise describes an arithmetic witness in the paper argument. *)
From UFour Require Import Growth4.
From UReturn Require Import Growth Pulses.
From GCert Require Import Frame.
From G12 Require Import GResidue.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque omega fin_fgh Nat.iter big diagonal.

Theorem six_stages n a m b h c t d u e j g :
  witness 361 109 311 n a ->
  161<a n -> restart 109 202 (a n) m b ->
  161<b m -> restart 109 311 (b m) h c ->
  161<c h -> restart 109 202 (c h) t d ->
  161<d t -> restart 109 311 (d t) u e ->
  161<e u -> restart 109 202 (e u) j g ->
  D7 <= g j.
Proof.
 intros T A B H C V D K E X F.
 assert (P:D2<=a n) by exact (first_stage _ _ T).
 assert (U:2<=D2) by (unfold D2;apply diag_min,diag_min;lia).
 assert (R:D3<=b m).
 { eapply Nat.le_trans; [|exact (advance 109 202 _ _ _ ltac:(lia) ltac:(lia) A B)].
   exact (diagonal_up _ _ U P). }
 assert (W:D4<=c h).
 { eapply Nat.le_trans; [|exact (advance 109 311 _ _ _ ltac:(lia) ltac:(lia) H C)].
   exact (diagonal_up _ _ (diag_min D2 U) R). }
 assert (Y:D5<=d t).
 { eapply Nat.le_trans; [|exact (advance 109 202 _ _ _ ltac:(lia) ltac:(lia) V D)].
   exact (diagonal_up _ _ (diag_min D3 (diag_min D2 U)) W). }
 assert (Z:D6<=e u).
 { eapply Nat.le_trans; [|exact (advance 109 311 _ _ _ ltac:(lia) ltac:(lia) K E)].
   exact (diagonal_up _ _ (diag_min D4 (diag_min D3 (diag_min D2 U))) Y). }
 eapply Nat.le_trans; [|exact (advance 109 202 _ _ _ ltac:(lia) ltac:(lia) X F)].
 exact (diagonal_up _ _ (diag_min D5 (diag_min D4 (diag_min D3 (diag_min D2 U)))) Z).
Qed.
Print Assumptions six_stages.
