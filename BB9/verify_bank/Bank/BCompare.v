(** Both tables run from the blank tape in the same literal semantics.
    The new final score is larger than the previous machine's time. *)
From G12 Require ZNine.
From Bank Require Export BFinish.
From GCert Require Import Graham.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Local Opaque Nat.iter ZStart.rounds.

Lemma large_index : fin_fgh 10 3 < r3.
Proof.
  pose proof (f_index 10 36 3 ltac:(lia) ltac:(lia)).
  pose proof (strict_f 36 3 36 ltac:(lia) ltac:(lia)).
  assert (T:fin_fgh 36 36=r1) by reflexivity.
  pose proof ladder. lia.
Qed.
Theorem compare_countdowns :
    exists t s t' s',
      G12.GEndpoint.run_Z G12.GNorm.champion t s /\ G12.GEndpoint.run_Z champion t' s' /\
      s<t /\ t<diagonal (ZStart.rounds+1) /\
      diagonal (ZStart.rounds+1)<=diagonal r3 /\ diagonal r3<s' /\
      s'<t' /\ t<s'.
Proof.
  destruct ZNine.exact_countdown as [_ [t [s [R [_ [D [E _]]]]]]].
  destruct bank_result as [n [u [Q [K [T _]]]]].
  change (diagonal r3<u) in K.
  change (t<diagonal (ZStart.rounds+1)) in E.
  destruct ZCeiling.level_ten as [A0 B0].
  pose proof (steep_f 10 2 ltac:(lia)).
  pose proof large_index.
  assert (C0:diagonal (ZStart.rounds+1)<=diagonal r3).
  { apply ZResult.diagonal_up; lia. }
  exists t,s,n,u. split; [exact R|]. split;[exact Q|]. lia.
Qed.

Theorem bank_graham :
   exists time score, G12.GEndpoint.run_Z champion time score /\
    g (r3+1)<diagonal r3 /\ diagonal r3<score /\ score<time.
Proof.
  destruct bank_result as [t [s [R [K [T _]]]]].
  change (diagonal r3<s) in K.
  pose proof GrahamNine.above_one as G0.
  pose proof (proj2 ZStart.source_split).
  pose proof ZPower.stake_lb.
  pose proof (proj2 ZCeiling.level_ten). pose proof large_index.
  pose proof (graham_iterations r3 1 r3 ltac:(lia) ltac:(lia)) as D.
  assert (G:g (r3+1)<diagonal r3).
  { change (g (r3+1)<Nat.iter r3 omega r3).
    replace (r3+1) with (1+r3) by lia. lia. }
  exists t,s. split;[exact R|]. lia.
Qed.
Check compare_countdowns.
Print Assumptions compare_countdowns.
Print Assumptions bank_graham.
