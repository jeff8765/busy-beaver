(** Convert the vector cap into an upper bound on the time through Z.
    The width argument and normalization are in Bank.BFinish. *)
From Bank Require Export BFinish.
From Ceiling Require Export Load.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque f big evalR omega Nat.iter fin_fgh Nat.pow.

Lemma swept_cap z v x : below x v -> mass (swept z v) <= (x+5)*length v.
Proof.
  unfold below. intros V. induction V as [|a t A H IH].
  - cbn [length swept]. rewrite Nat.mul_0_r. exact (Nat.le_refl 0).
  - cbn [swept length]. rewrite Nat.mul_succ_r.
    destruct (endV z t).
    + rewrite mass_x. lia.
    + rewrite !mass_cat,mass_x. change (mass Vb) with 5. lia.
Qed.

Lemma tape_cap x h v : pocket x h v -> preScore h v <= x*x+6*x+11.
Proof.
  intros (H & X & L & V).
  unfold preScore,finalWord,rightImage. rewrite !mass_cat,mass_x.
  change (mass Vb) with 5. change (mass Jb) with 1. change (mass terminalBits) with 5.
  pose proof (swept_cap false v x V).
  pose proof (Nat.mul_le_mono_l (length v) x (x+5) ltac:(lia)). nia.
Qed.

Lemma pow_step x : 8<=x -> 16*x<=2^x.
Proof.
  intros H. induction H;[change (128<=256);lia|]. rewrite Nat.pow_succ_r'. lia.
Qed.
Lemma square_step x : 100<=x -> 16*x*x<=omega x.
Proof.
  intros X. eapply Nat.le_trans with (m:=fin_fgh 2 x).
  - rewrite f2_pow,(Nat.mul_comm (16*x) x). apply Nat.mul_le_mono_l. apply pow_step;lia.
  - change (fin_fgh 2 x <= fin_fgh x x). apply f_index;lia.
Qed.
Lemma end_budget x y :
    100<=x -> y<=x*x+6*x+11 -> 1373+2^(4*y+7) < omega (omega x).
Proof.
  intros X Y. pose proof (square_step x X) as W.
  assert (N:1375<=omega x) by nia.
  assert (P:2^(4*y+7)<=2^(omega x)).
  { apply Nat.pow_le_mono_r;nia. }
  pose proof (Nat.pow_nonzero 2 (omega x) ltac:(lia)).
  eapply Nat.lt_le_trans with (m:=fin_fgh 2 (omega x)).
  - rewrite f2_pow. nia.
  - change (fin_fgh 2 (omega x) <= fin_fgh (omega x) (omega x)). apply f_index;lia.
Qed.

Lemma bank_clock k x : 2*k+3<=x -> station k x ->
    exists t s, run_Z champion t s /\ s<t /\ t<diagonal x.
Proof.
  intros K R. pose proof R as RR. destruct R as (h & b & v & P0 & E & B0 & D & C0).
  pose proof (proj1 (proj2 C0)) as X.
  destruct (empty_station k x RR) as (u & a & w & P1 & A & B1 & L & C1).
  change (path W u false (a::w)) in P1.
  destruct (final_score u (a::w) P1 ltac:(destruct A;lia)) as [t [T [G0 F0]]].
  exists t,(S (preScore u (a::w))). split;[exact T|]. split;[lia|].
  apply (Nat.le_lt_trans _ _ _ F0).
  eapply Nat.lt_le_trans;[exact (end_budget _ _ (proj1 (proj2 C1))
                   (tape_cap _ _ _ C1))|].
  change (Nat.iter (S (S (2*k))) omega x <= diagonal x).
  unfold diagonal. pose proof (it_mono _ omega_steep (S (S (2*k))) x x ltac:(lia) ltac:(lia)).
  lia.
Qed.

Lemma two_diagonals x : 100<=x -> diagonal (Nat.iter 8 omega x) <= diagonal (diagonal x).
Proof.
  intros X.
  pose proof (it_up _ omega_steep 8 x ltac:(lia)) as A.
  pose proof (it_mono _ omega_steep 8 x x ltac:(lia) ltac:(lia)) as B0.
  assert (C0:Nat.iter 8 omega x<=diagonal x) by (unfold diagonal;lia).
  change (Nat.iter (Nat.iter 8 omega x) omega (Nat.iter 8 omega x) <=
          Nat.iter (diagonal x) omega (diagonal x)).
  eapply Nat.le_trans;[apply it_base; [exact omega_steep|exact omega_mono|lia|exact C0]|].
  pose proof (it_mono _ omega_steep _ _ (diagonal x) ltac:(lia) C0). lia.
Qed.

Theorem bank_ceiling :
    exists t s, run_Z champion t s /\ s<t /\ t<diagonal (diagonal 273).
Proof.
  destruct count_blocks as [k [K C0]].
  destruct (bank_clock k _ K C0) as (t & s & T & G0 & F0).
  exists t,s. split;[exact T|]. split;[exact G0|].
  exact (Nat.lt_le_trans _ _ _ F0 (two_diagonals 273 ltac:(lia))).
Qed.
Print Assumptions bank_ceiling.
