(** Both counts are strictly between the same consecutive diagonal
    values and between the same consecutive terms of Graham's sequence. *)
From G12 Require Export ZWatch.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Local Opaque rounds source scale diagonal omega fin_fgh Nat.iter g.

Theorem exact_countdown :
    scale 7<rounds<scale 8 /\
    exists time score, run_Z champion time score /\
      diagonal rounds<score /\ score<time /\ time<diagonal (rounds+1) /\
      g (rounds+1)<score /\ time<g (rounds+2) /\
      (Z.of_nat score mod 1000000000000=152938062305)%Z /\
      (forall t u, run_Z champion t u -> t=time /\ u=score).
Proof.
  destruct sharp_score as [B [n [s [T [D [_ [G [_ [L M]]]]]]]]].
  destruct clock_score as [t [c [R P]]].
  destruct (run_Z_unique _ _ _ _ _ T R) as [E F]. subst t c.
  destruct score_reserve as [t [c [U Q]]].
  destruct (run_Z_unique _ _ _ _ _ T U) as [E F]. subst t c.
  pose proof (Nat.le_lt_trans _ _ _ P Q) as H.
  pose proof countdown_ceiling as C0. fold baseLimit in C0.
  split; [exact B|]. exists n,s. split;[exact T|].
  split;[exact D|]. split;[exact L|].
  split;[exact (Nat.lt_trans _ _ _ H entry_ceiling)|].
  split;[exact G|]. split;[exact (Nat.lt_trans _ _ _ H C0)|].
  split;[exact M|]. intros x y W. exact (run_Z_unique _ _ _ _ _ W T).
Qed.

Theorem score_and_time :
    exists time score, run_Z champion time score /\
      diagonal (scale 7)<score /\ score<time /\ time<diagonal (scale 8).
Proof.
  destruct exact_countdown as [[A B] [n [s [T [D [L [U _]]]]]]].
  pose proof (scale_floor 7 ltac:(lia)).
  exists n,s. split;[exact T|].
  split;[eapply Nat.le_lt_trans; [|exact D];apply diagonal_up;lia|].
  split;[exact L|]. eapply Nat.lt_le_trans; [exact U|apply diagonal_up;lia].
Qed.
Check exact_countdown.
Print Assumptions exact_countdown.
Print Assumptions score_and_time.
