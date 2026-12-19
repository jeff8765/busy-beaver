(** Four rounds. All offsets count ordinary returns up to the beginning
    of the checked transition pass, which can include unchanged folds. *)
From UReturn Require Export Growth Pulses.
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

Lemma seed362 : 64*362+64<=big 4 2.
Proof.
 rewrite big2 by lia. rewrite bigS by lia.
 change (6/2) with 3. rewrite !its,it0.
 assert (G:400<=big 2 6).
 { rewrite bigS by lia. change (6/2) with 3.
   pose proof (it6 _ (big_grows 1 ltac:(lia)) 3). lia. }
 pose proof (big_grows 2 ltac:(lia) (big 2 6) ltac:(lia)).
 pose proof (big_grows 2 ltac:(lia) (big 2 (big 2 6)) ltac:(lia)). lia.
Qed.

Lemma links_size362 z i x : 2<=z<=362 -> links i x -> 64*Nat.iter i omega z+64<=x.
Proof.
 intros Z T. induction T as [x B|i x p y T U V L].
 - rewrite it0. pose proof seed362. lia.
 - pose proof (it_up _ omega_steep i z ltac:(lia)). rewrite its.
   pose proof (big_exp p (Nat.iter i omega z) ltac:(lia) ltac:(lia)). lia.
Qed.

Lemma first_stage n a : witness 361 109 311 n a -> diagonal (diagonal 362)<=a n.
Proof.
 intros (H & r & x & v & J & V & M & X & E & T & A & G).
 pose proof (links_size362 362 _ _ ltac:(lia) X).
 pose proof (it_up _ omega_steep 361 362 ltac:(lia)).
 pose proof (K_big H r v J V M).
 pose proof (big_exp (H-1) (S (Nat.iter 361 omega 362)) ltac:(lia) ltac:(lia)).
 pose proof (omega_next (Nat.iter 361 omega 362) ltac:(lia)).
 pose proof (omega_steep (Nat.iter 361 omega 362) ltac:(lia)).
 assert (D:diagonal 362<=n).
 { change (Nat.iter (S 361) omega 362<=n). rewrite its. lia. }
 assert (P:2<=diagonal 362).
 { change (2<=Nat.iter 362 omega 362).
   pose proof (it_up _ omega_steep 362 362 ltac:(lia)). lia. }
 apply (Nat.le_trans _ (diagonal n));[apply diagonal_up;assumption|].
 unfold diagonal. apply iterate_a;[lia| |exact G|lia].
 unfold raw in A. pose proof (seed_ceiling H r v J V M). lia.
Qed.

Lemma advance loss offset x m a : 1<=loss<=109 -> offset<=322 ->
 161<x -> restart loss offset x m a -> diagonal x<=a m.
Proof.
 intros L O Z (H & r & v & J & V & M & T & A & G).
 pose proof (K_big H r v ltac:(lia) V M).
 pose proof (big_exp (H-1) (x-1) ltac:(lia) ltac:(lia)).
 pose proof (twice_omega (x-1) ltac:(lia)).
 assert (L0:m<=loss*m<=109*m) by nia.
 assert (D:x<=m) by lia.
 apply (Nat.le_trans _ (diagonal m));[apply diagonal_up;lia|].
 unfold diagonal. apply iterate_a;[lia| |exact G|lia].
 unfold raw in A. pose proof (seed_ceiling H r v ltac:(lia) V M). lia.
Qed.

Definition D2 := diagonal (diagonal 362).
Definition D3 := diagonal D2.
Definition D4 := diagonal D3.
Definition D5 := diagonal D4.
Definition D6 := diagonal D5.
Definition D7 := diagonal D6.

Lemma diag_min x : 2<=x -> 2<=diagonal x.
Proof.
 intro X. unfold diagonal. pose proof (it_up _ omega_steep x x X). lia.
Qed.

Print Assumptions first_stage.
