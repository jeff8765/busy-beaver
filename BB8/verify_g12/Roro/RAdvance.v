(** Actual returns when there is one or there are two empty blocks left. *)
From Roro Require Export RClear.
Import ListNotations.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Local Opaque cap x20 x21 base.

Lemma two_remain : forall m y k q, shape m y k -> k=5*q+2 ->
  let j:=3*(y/2)-4*q-2 in
  exists u, terminal y k ==p> terminal u j /\ shape (cap m 9) u j /\
       mark u /\ u mod 4=(2*zeros y k+2) mod 4.
Proof.
  intros m y k q V K j.
  destruct (sweep_stack _ _ _ _ 2 V K ltac:(lia)) as [c [T (x&d&l&->&X&D&U&E&P&L&A)]].
  destruct (uniform _ _ _ V) as [G [N [M [B [Q H]]]]].
  destruct V as [Z _].
  destruct (gap_shift m 1 x d (l++trail (zeros y k)) Z ltac:(lia) X D)
     as (w&b&R&W&J&O&Y&I&C).
  pose proof (go_one w (b-4) ((d-2)::l++trail (zeros y k)) ltac:(lia)) as F.
  replace (b-4+4) with b in F by lia.
  destruct (contents _ _ P) as [E0 [P0 U0]].
  pose proof (cap_large m 1 ltac:(lia)).
  pose proof (cap_mono m 2 8 ltac:(lia)). pose proof (cap_mono m 4 8 ltac:(lia)).
  assert (K0:j=q+1+zeros y k) by (unfold j,zeros in *;lia).
  apply div_even in E.
  assert (E1:Forall Nat.Even ((b-4)::(d-2)::l)).
  { constructor;[apply div_even;residues|constructor;[apply div_even;residues|exact E0]]. }
  assert (P1:Forall (fun a:nat=>2<=a) ((b-4)::(d-2)::l)).
  { constructor;[lia|constructor;[lia|exact P0]]. }
  assert (U1:small (cap m 8) ((b-4)::(d-2)::l)).
  { constructor;[lia|constructor;[lia|exact U0]]. }
  destruct (done_last m (9*w+22) _ (zeros y k) j Z ltac:(lia)
    ltac:(apply div_even;clear -W;residues) ltac:(lia) E1 P1 U1 ltac:(lia)
    ltac:(cbn [length];lia) ltac:(lia) ltac:(lia)) as [u [S0 [S1 [S2 S3]]]].
  exists u. split.
  - eapply paid_trans; [exact T|]. eapply paid_trans; [exact R|]. eapply paid_trans;[exact F|exact S0].
  - split; [assumption|]. split;[assumption|]. rewrite S3,!sum_cons. clear -W A Y I D. residues.
Qed.

Lemma one_remains : forall m y k q, shape m y k -> k=5*q+1 ->
  arrived (terminal y k) m (3*(y/2)-4*q-2).
Proof.
  intros m y k q V K.
  destruct (sweep_stack _ _ _ _ 1 V K ltac:(lia)) as [c [T (x&d&l&->&X&D&U&E&P&L&A)]].
  destruct (uniform _ _ _ V) as [G [N [M [B [Q H]]]]].
  destruct V as [Z _].
  destruct (gap_shift m 0 x d (l++trail (zeros y k)) Z ltac:(lia) X D)
     as (w&b&R&W&J&O&Y&I&C).
  pose proof (go_none w (b-1) (d-4) (l++trail (zeros y k))) as F.
  replace (d-4+2) with (d-2) in F by lia.
  replace (S (b-1)) with b in F by lia.
  destruct (contents _ _ P) as [E0 [P0 U0]].
  pose proof (cap_mono m 1 4 ltac:(lia)). pose proof (cap_large m 4 ltac:(lia)).
  pose proof (cap_mono m 5 8 ltac:(lia)).
  set (j:=3*(y/2)-4*q-2).
  assert (K0:j=q+zeros y k) by (unfold j,zeros in *;lia).
  apply div_even in E.
  assert (E1:Forall Nat.Even ((d-4)::l)) by (constructor;[apply div_even;clear -E D;residues|exact E0]).
  assert (P1:Forall (fun a:nat=>2<=a) ((d-4)::l)) by (constructor;[lia|exact P0]).
  assert (U1:small (cap m 8) ((d-4)::l)) by (constructor;[lia|exact U0]).
  destruct (done_last m (3*w+3*b+6) _ (zeros y k) j Z ltac:(lia)
    ltac:(apply div_even;clear -W Y;residues) ltac:(lia) E1 P1 U1 ltac:(lia)
    ltac:(cbn [length];lia) ltac:(lia) ltac:(lia)) as [u [S0 [S1 [S2 S3]]]].
  exists u. split.
  - eapply paid_trans; [exact T|]. eapply paid_trans; [exact R|]. eapply paid_trans;[exact F|exact S0].
  - exact (conj S1 S2).
Qed.
