(** Three zeros lead to H on zero. Bound all previous clock ticks
    using the final mass and the quadratic potential. *)
From Roro Require Export RFourth.
Import ListNotations.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Local Opaque cap x20 x21 base.
Lemma pile_cost : forall m l, Forall (payload m) l -> list_sum l<=length l*cap m 4.
Proof.
  intros m l H. induction H as [|b l [_ [A _]] U I].
  - reflexivity.
  - rewrite sum_cons. cbn [length]. rewrite Nat.mul_succ_l. lia.
Qed.

Lemma budget_bound : forall m u, 100<=m -> u<=cap m 5 -> budget u+1<=cap m 7.
Proof.
  intros m u M U. pose proof (cap_ge m 5).
  assert (J:cap m 5*cap m 5+100*cap m 5<=cap m 6).
  { rewrite (capS m 5). apply omega_square;lia. }
  assert (B0:cap m 6*cap m 6+100*cap m 6<=cap m 7).
  { rewrite (capS m 6). apply omega_square;lia. }
  assert (T:100*u<=cap m 6) by lia.
  pose proof (Nat.mul_le_mono _ _ _ _ T T). unfold budget. nia.
Qed.

Lemma three_remain : forall m y k q, shape m y k -> k=5*q+3 ->
  exists a d r, terminal y k ==p> stop_node a d r /\ budget (snd (stop_node a d r))+1<=cap m 7.
Proof.
  intros m y k q V K.
  destruct (sweep_stack _ _ _ _ 3 V K ltac:(lia)) as [c [T (x&d&l&->&X&D&U&E&P&L&A)]].
  destruct (uniform _ _ _ V) as [G [N [M [B [Q H]]]]].
  destruct V as [Z _].
  destruct (gap_shift m 2 x d (l++trail (zeros y k)) Z ltac:(lia) X D)
     as (w&b&R&W&J&O&Y&I&C).
  pose proof (go_two w (b-2) ((d-2)::l++trail (zeros y k)) ltac:(lia)) as F.
  replace (b-2+2) with b in F by lia.
  set (p:=3*w+1). set (v:=iter ((p-1)/2) (Gq 0) 13). set (a:=v/2).
  assert (D0:v=2*a+1) by (unfold a,v;pose proof (left_mod ((p-1)/2) 13);residues).
  assert (D1:3*w+1<=cap m 2) by (pose proof (cap_large m 1 ltac:(lia));lia).
  assert (D2:v<=cap m 3).
  { unfold v. apply consume_cap;[lia|pose proof (cap_ge m 2);lia|unfold p;clear -D1;residues]. }
  exists a,(b-4),((d-2)::l++trail (zeros y k)). split.
  - eapply paid_trans; [exact T|]. eapply paid_trans; [exact R|]. eapply paid_trans;[exact F|].
    eapply paid_trans;[apply (strip 13 p 1);[unfold p;lia|unfold p;clear -W;residues]|].
    fold v. rewrite D0. replace (b-2) with (b-4+2) by lia. apply go_stop.
  - apply budget_bound;[exact M|].
    change (50+20*a+(b-4)+list_sum ((d-2)::l++trail (zeros y k))<=cap m 5).
    unfold trail. rewrite sum_cons,list_sum_app,sum_cons,list_sum_app,sum_cons,sum_rep.
    change (list_sum []) with 0.
    pose proof (cap_ge m 4). pose proof (cap_mono m 3 4 ltac:(lia)).
    pose proof (pile_cost _ _ P).
    assert (J0:length l*cap m 4<=cap m 4*cap m 4) by (apply Nat.mul_le_mono_r;lia).
    pose proof (omega_square (cap m 4) ltac:(lia)) as S0. rewrite <-(capS m 4) in S0.
    lia.
Qed.
