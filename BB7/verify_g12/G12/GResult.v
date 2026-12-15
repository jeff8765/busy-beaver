(** Blank-tape lower bounds for a seven-state, two-symbol Turing machine.
    The statement includes BusyCoq's convention and a direct execution
    counting the final 1RZ as one more transition. *)
From Coq Require Import String.
From GCert Require Export Result.
From G12 Require Export GJoin GSeed.
Set Default Goal Selector "!".
Open Scope nat_scope.

(** [fin_fgh 0 x = x+1] and [fin_fgh (S i) x = Nat.iter x (fin_fgh i) x].
    The diagonal is [omega x = fin_fgh x x]. *)
Definition F_omega_plus_one (k:nat) := Nat.iter k omega k.
Definition stronger_bound := Nat.iter 29 omega seed.

Lemma terminal_run : forall b, terminal_above b -> champion_above b.
Proof.
  intros b [p [u [v [k [h [t [L [U [V [H B0]]]]]]]]]].
  exact (champion_weaken b _ (Nat.lt_le_incl _ _ B0)
           (live_terminal p u v k h t L U V H)).
Qed.

Theorem champion_seed : champion_above stronger_bound.
Proof. exact (terminal_run stronger_bound record_seed). Qed.
Theorem champion29 : champion_above (F_omega_plus_one 29).
Proof. exact (terminal_run _ record29). Qed.

(** A halting time exists, and every halting time exceeds F_(omega+1)(29). *)
Theorem time29 :
  halts (parse champion) c0 /\
  forall n, halts_in (parse champion) c0 n -> F_omega_plus_one 29 < n.
Proof.
  destruct (champion_conclusions _ champion29) as [H [T _]].
  exact (conj H T).
Qed.

(** This formulation needs only an upper bound on all seven-state
    halting times. It applies in particular to their maximum. *)
Theorem BB7_lower : forall B,
  (forall tm n, halts_in tm c0 n -> n<=B) -> F_omega_plus_one 29 < B.
Proof.
  intros B H. destruct time29 as [[n R0] T].
  exact (Nat.lt_le_trans _ _ _ (T n R0) (H _ _ R0)).
Qed.

(** The bound still holds if the seed is raised to 2 tetrated to
    (2 tetrated to 5). The same machine beats it in score as well. *)
Theorem champion_strong :
  halts (parse champion) c0 /\
  (forall n, halts_in (parse champion) c0 n -> stronger_bound<n) /\
  (forall c N, c0 -[parse champion]->* c -> halted (parse champion) c ->
               ones c N -> stronger_bound<N) /\
  (exists time score, with_final_write time score /\
                      stronger_bound<score /\ score<time).
Proof. exact (champion_conclusions stronger_bound champion_seed). Qed.

(** State Z is reached for the first and only time by the indicated
    number of ticks of the literal table. This includes its final write. *)
Theorem champion_Z :
  exists time score, run_Z champion time score /\
    stronger_bound<score /\ score+2<=time /\
    (forall m count, run_Z champion m count -> m=time /\ count=score).
Proof. exact (counted_conclusions _ champion_seed). Qed.

(** The second normalized table ties both quantities. A third has
    equal score and runs for one fewer step. [counted_pair] certifies
    both (n,count) before 1RZ and (n+1,count+1) in state Z. *)
Theorem three_starts :
  exists n count, stronger_bound<count /\ count+2<=S n /\
    counted_pair champion (S n) count /\
    counted_pair tied (S n) count /\
    counted_pair earlier n count.
Proof. exact (tied_times _ champion_seed). Qed.

Print champion.
Print F_omega_plus_one.
Print omega.
Print stronger_bound.
Print seed.
Print tower.
Check time29.
Check champion_Z.
Print Assumptions time29.
Print Assumptions BB7_lower.
Print Assumptions champion_strong.
Print Assumptions champion_Z.
Print Assumptions three_starts.
