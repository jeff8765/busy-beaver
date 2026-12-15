(** Countdown extension of G12. The final 1RZ transition is counted
    explicitly by run_Z. Halting at the undefined slot is covered too. *)
From G12 Require Export ZStart ZFinish.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque rounds stake omega Nat.iter.

Lemma diagonal_up : forall i j, 2<=i -> i<=j -> diagonal i<=diagonal j.
Proof.
  intros i j I J. unfold diagonal.
  pose proof (it_base _ omega_steep omega_mono i i j I J).
  pose proof (it_mono _ omega_steep i j j ltac:(lia) J). lia.
Qed.

Theorem countdown_bound : champion_above (diagonal rounds).
Proof. exact (final_bound _ from_blank). Qed.
Theorem record_bound : champion_above (diagonal stake).
Proof.
  eapply champion_weaken;[|exact countdown_bound].
  apply diagonal_up; [pose proof stake_lb;lia|exact (proj2 source_split)].
Qed.

Theorem countdown_halts :
  halts (parse champion) c0 /\
  (forall n, halts_in (parse champion) c0 n -> diagonal stake<n) /\
  (forall c N, c0 -[parse champion]->* c -> halted (parse champion) c ->
               ones c N -> diagonal stake<N) /\
  (exists time score, with_final_write time score /\
                      diagonal stake<score /\ score<time).
Proof. exact (champion_conclusions _ record_bound). Qed.

Theorem countdown_Z :
  exists time score, run_Z champion time score /\
    diagonal stake<score /\ score+2<=time /\
    (forall m count, run_Z champion m count -> m=time /\ count=score).
Proof. exact (counted_conclusions _ record_bound). Qed.
Theorem exact_rounds_Z :
  exists time score, run_Z champion time score /\
    diagonal rounds<score /\ score+2<=time /\
    (forall m count, run_Z champion m count -> m=time /\ count=score).
Proof. exact (counted_conclusions _ countdown_bound). Qed.
Theorem BB9_lower : forall B,
  (forall tm n, halts_in tm c0 n -> n<=B) -> diagonal stake < B.
Proof.
  intros B H. destruct countdown_halts as [[n R0] [T _]].
  exact (Nat.lt_le_trans _ _ _ (T n R0) (H _ _ R0)).
Qed.

(** The Turing machine record is stated with no shorthand for
    the argument of the diagonal function. *)
Local Transparent stake omega.
Theorem explicit_bound :
  exists time score, run_Z champion time score /\
    Nat.iter (fin_fgh 8 (fin_fgh 8 100)) (fun n=>fin_fgh n n)
             (fin_fgh 8 (fin_fgh 8 100)) < score /\ score<time.
Proof.
  destruct countdown_Z as [n [c [R [H [G _]]]]].
  exists n,c. split; [exact R|]. split;[exact H|lia].
Qed.
Print champion.
Print fin_fgh.
Print omega.
Print diagonal.
Print stake.
Check explicit_bound.
Print Assumptions champion_table.
Print Assumptions explicit_bound.
Print Assumptions countdown_halts.
Print Assumptions countdown_Z.
Print Assumptions exact_rounds_Z.
Print Assumptions BB9_lower.
