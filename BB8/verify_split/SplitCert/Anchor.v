(** The second exhausted head has been made at level 7. It allows
    172 full diagonal applications from strictly above Graham term 1. *)
From SplitCert Require Export Groups.
From G12 Require GSeed.
Set Default Goal Selector "!".
Local Open Scope nat_scope.

Definition anchor := fin_fgh 5 6+8.
Definition strong_target n :=
  match n with
  | 0 => GSeed.seed
  | S i => Nat.iter i omega anchor
  end.
Local Opaque GSeed.seed GSeed.tower Nat.iter fin_fgh omega big.
Lemma two_tower : forall x, 2<=x -> GSeed.tower x <= fin_fgh 3 x.
Proof.
  intros x X. rewrite f_iter.
  assert (A:forall n,GSeed.tower n <= Nat.iter n (fin_fgh 2) x).
  { induction n.
    - rewrite it0,GSeed.tower_zero. lia.
    - rewrite its,GSeed.tower_s,f2_pow.
      pose proof (it_up _ (steep_f 2) n x X).
      eapply Nat.le_trans;[apply Nat.pow_le_mono_r;[lia|exact IHn]|].
      eapply Nat.le_trans;[|apply Nat.mul_le_mono_r with (n:=1);lia]. lia. }
  apply A.
Qed.
Lemma anchor_seed : GSeed.seed<=anchor.
Proof.
  assert (D:GSeed.seed<=fin_fgh 3 (fin_fgh 3 5)).
  { change (GSeed.tower (GSeed.tower 5)<=fin_fgh 3 (fin_fgh 3 5)).
    eapply Nat.le_trans;[|apply two_tower;pose proof (steep_f 3 5 ltac:(lia));lia].
    apply GSeed.tower_mono,two_tower. lia. }
  assert (E:fin_fgh 3 (fin_fgh 3 5)<=fin_fgh 4 5).
  { pose proof (it_mono _ (steep_f 3) 2 5 5 ltac:(lia) ltac:(lia)) as L.
    rewrite (f_iter 3 5). rewrite its,its,it0 in L. lia. }
  pose proof (f_mono 4 5 6 ltac:(lia) ltac:(lia)).
  pose proof (f_index 4 5 6 ltac:(lia) ltac:(lia)). unfold anchor. lia.
Qed.
Lemma strong_base : forall j, 7<=j -> 16*anchor<=big j 2.
Proof.
  intros j J. eapply Nat.le_trans;[|apply (big2_raise 7 j);lia].
  rewrite big2 by lia. rewrite bigS by lia.
  change (16*anchor<=big 5 (big 5 (big 5 6))-2-2).
  pose proof (big_seed 5 ltac:(lia)).
  pose proof (big_inc 5 ltac:(lia) (4*6) (big 5 6) ltac:(lia) ltac:(lia)).
  pose proof (big_fast 5 ltac:(lia) 6 ltac:(lia)).
  pose proof (big_grows 5 ltac:(lia) (big 5 (big 5 6)) ltac:(lia)).
  pose proof (steep_f 5 6 ltac:(lia)). unfold anchor. lia.
Qed.
Lemma strong_pos : forall n, 29<=strong_target n.
Proof.
  destruct n as [|n];[exact GSeed.seed_lb|].
  change (29<=Nat.iter n omega anchor). pose proof anchor_seed.
  pose proof GSeed.seed_lb. pose proof (it_up _ omega_steep n anchor ltac:(lia)). lia.
Qed.
Lemma strong_step : forall j n, 1<=n -> strong_target n+2<=j ->
   64*strong_target (S n)+64<=big j 2.
Proof.
  intros j [|n] N J;[lia|].
  change (64*Nat.iter (S n) omega anchor+64<=big j 2).
  rewrite its. apply big_exp;[exact (Nat.le_trans 2 29 _ ltac:(lia) (strong_pos (S n)))|exact J].
Qed.
Print Assumptions strong_step.
Print Assumptions strong_base.
