(** Growth implication for the five rounds of the W208 variant.
    Each premise describes an arithmetic witness in the paper argument. *)
From Four Require Import Growth4.
From Return Require Import Growth Pulses.
From GCert Require Import Frame.
From G12 Require Import GResidue.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque omega fin_fgh Nat.iter big diagonal.

Definition D6 := diagonal D5.
Theorem five_stages n a m b h c t d u e :
  witness 272 41 117 n a ->
  161<a n -> restart 40 110 (a n) m b ->
  161<b m -> restart 40 70 (b m) h c ->
  161<c h -> restart 40 110 (c h) t d ->
  161<d t -> restart 82 322 (d t) u e ->
  D5 <= u /\ D6 <= e u.
Proof.
 intros T A B H C V D K E.
 assert (P:D2<=a n) by exact (first_stage _ _ T).
 assert (U:2<=D2) by (unfold D2;apply diag_min,diag_min;lia).
 assert (R:D3<=b m).
 { eapply Nat.le_trans; [|exact (advance 40 110 _ _ _ ltac:(lia) ltac:(lia) A B)].
   exact (diagonal_up _ _ U P). }
 assert (W:D4<=c h).
 { eapply Nat.le_trans; [|exact (advance 40 70 _ _ _ ltac:(lia) ltac:(lia) H C)].
   exact (diagonal_up _ _ (diag_min D2 U) R). }
 assert (Y:D5<=d t).
 { eapply Nat.le_trans; [|exact (advance 40 110 _ _ _ ltac:(lia) ltac:(lia) V D)].
   exact (diagonal_up _ _ (diag_min D3 (diag_min D2 U)) W). }
 split.
 - destruct E as (H0 & r & v & J & V0 & M & U0 & A0 & G).
   pose proof (K_big H0 r v ltac:(lia) V0 M).
   pose proof (big_exp (H0-1) (d t-1) ltac:(lia) ltac:(lia)).
   pose proof (twice_omega (d t-1) ltac:(lia)). lia.
 - eapply Nat.le_trans; [|exact (advance 82 322 _ _ _ ltac:(lia) ltac:(lia) K E)].
 exact (diagonal_up _ _ (diag_min D4 (diag_min D3 (diag_min D2 U))) Y).
Qed.
Print Assumptions five_stages.
