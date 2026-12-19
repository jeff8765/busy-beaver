(** Four rounds. All offsets count ordinary returns up to the beginning
    of the checked transition pass, which can include unchanged folds. *)
From Return Require Export Growth Pulses.
From GCert Require Import Frame.
From G12 Require Import GResidue.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque omega fin_fgh Nat.iter big.

Lemma twice_omega x : 2<=x -> 2*x<=omega x.
Proof.
 intro X. pose proof (f_index 1 x x X ltac:(lia)) as F.
 rewrite f1_double in F. exact F.
Qed.

Lemma omega_next x : 2<=x -> 2*omega x<=omega (S x).
Proof.
 intro X.
 assert (V:omega x<=fin_fgh x (S x)) by exact (f_mono x x (S x) X ltac:(lia)).
 pose proof (omega_steep x X) as G.
 pose proof (f_index 1 x (fin_fgh x (S x)) ltac:(lia) ltac:(lia)) as D.
 rewrite f1_double in D.
 assert (H:2*omega x<=Nat.iter 2 (fin_fgh x) (S x)).
 { rewrite !its,it0. lia. }
 pose proof (it_mono _ (steep_f x) 2 (S x) (S x) ltac:(lia) ltac:(lia)) as L.
 change (2*omega x<=Nat.iter (S x) (fin_fgh x) (S x)). lia.
Qed.

Definition restart (loss offset x m:nat) (a:nat -> nat) :=
 exists H r v, x+2<=H /\ ginput v /\ margin r<=hd 4 v /\
   K H v=loss*m+offset /\ raw H v<a 0 /\ grows_by_returns m a.

Lemma first_stage n a : witness 272 41 117 n a -> diagonal (diagonal 273)<=a n.
Proof.
 intros (H & r & x & v & J & V & M & X & E & T & A & G).
 pose proof (links_size 273 _ _ ltac:(lia) X).
 pose proof (it_up _ omega_steep 272 273 ltac:(lia)).
 pose proof (K_big H r v J V M).
 pose proof (big_exp (H-1) (S (Nat.iter 272 omega 273)) ltac:(lia) ltac:(lia)).
 pose proof (omega_next (Nat.iter 272 omega 273) ltac:(lia)).
 pose proof (omega_steep (Nat.iter 272 omega 273) ltac:(lia)).
 assert (D:diagonal 273<=n).
 { change (Nat.iter (S 272) omega 273<=n). rewrite its. lia. }
 assert (P:2<=diagonal 273).
 { change (2<=Nat.iter 273 omega 273).
   pose proof (it_up _ omega_steep 273 273 ltac:(lia)). lia. }
 apply (Nat.le_trans _ (diagonal n));[apply diagonal_up;assumption|].
 unfold diagonal. apply iterate_a;[lia| |exact G|lia].
 unfold raw in A. pose proof (seed_ceiling H r v J V M). lia.
Qed.

Lemma advance loss offset x m a : 1<=loss<=82 -> offset<=322 ->
 161<x -> restart loss offset x m a -> diagonal x<=a m.
Proof.
 intros L O Z (H & r & v & J & V & M & T & A & G).
 pose proof (K_big H r v ltac:(lia) V M).
 pose proof (big_exp (H-1) (x-1) ltac:(lia) ltac:(lia)).
 pose proof (twice_omega (x-1) ltac:(lia)).
 assert (L0:m<=loss*m<=82*m) by nia.
 assert (D:x<=m) by lia.
 apply (Nat.le_trans _ (diagonal m));[apply diagonal_up;lia|].
 unfold diagonal. apply iterate_a;[lia| |exact G|lia].
 unfold raw in A. pose proof (seed_ceiling H r v ltac:(lia) V M). lia.
Qed.

Definition D2 := diagonal (diagonal 273).
Definition D3 := diagonal D2.
Definition D4 := diagonal D3.
Definition D5 := diagonal D4.

Lemma diag_min x : 2<=x -> 2<=diagonal x.
Proof.
 intro X. unfold diagonal. pose proof (it_up _ omega_steep x x X). lia.
Qed.

Theorem four_stages n a m b h c t d :
  witness 272 41 117 n a ->
  161<a n -> restart 40 70 (a n) m b ->
  161<b m -> restart 40 110 (b m) h c ->
  161<c h -> restart 82 322 (c h) t d ->
  D5 <= d t.
Proof.
 intros T A B H C V D.
 assert (P:D2<=a n) by exact (first_stage _ _ T).
 assert (U:2<=D2) by (unfold D2;apply diag_min,diag_min;lia).
 assert (R:D3<=b m).
 { eapply Nat.le_trans; [|exact (advance 40 70 _ _ _ ltac:(lia) ltac:(lia) A B)].
   exact (diagonal_up _ _ U P). }
 assert (W:D4<=c h).
 { eapply Nat.le_trans; [|exact (advance 40 110 _ _ _ ltac:(lia) ltac:(lia) H C)].
   exact (diagonal_up _ _ (diag_min D2 U) R). }
 eapply Nat.le_trans; [|exact (advance 82 322 _ _ _ ltac:(lia) ltac:(lia) V D)].
 exact (diagonal_up _ _ (diag_min D3 (diag_min D2 U)) W).
Qed.
Print Assumptions four_stages.
