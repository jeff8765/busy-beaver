(** Comparison with the usual Graham sequence, including the halt step. *)
From G12 Require Export GEight.
From GCert Require Export Graham.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Local Opaque Nat.iter A g omega fin_fgh.

Lemma start_above : g 1 + 2 <= anchor.
Proof.
  change (A 4 3 + 2 <= anchor). unfold anchor.
  pose proof (arrows_upper 4 3 ltac:(lia)). change (A 4 3<=fin_fgh 5 6) in H. lia.
Qed.
Lemma extra_level : g 98 + 2 <= anchor_bound.
Proof.
  pose proof start_above as D.
  exact (graham_iterations 97 1 anchor ltac:(pose proof (g_lower 1);lia) D).
Qed.
Theorem eight_graham :
   exists time score, run_Z champion time score /\
      g 64 < g 98 /\ g 98 < anchor_bound /\ anchor_bound < score /\ score<time.
Proof.
  destruct champion_Z_anchor as (t&s&R&B&Q&_).
  assert (G:g 64 < g 98).
  { pose proof (g_up 64 97 ltac:(lia)).
    pose proof (A3_lower (g 97)).
    pose proof (Graham.next 97) as Eq. change (g 98=A (g 97) 3) in Eq. lia. }
  exists t,s. split;[exact R|]. pose proof extra_level. lia.
Qed.

(** The upper bound in UResult.v uses this conversion to the Graham sequence. *)
Theorem eight_ceiling : Nat.iter 97 omega (fin_fgh 20 100) < g 99.
Proof. exact (ceilings 97). Qed.
Check eight_graham.
Check eight_ceiling.
Print Assumptions eight_graham.
Print Assumptions eight_ceiling.
