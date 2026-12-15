(** Explicit machine, blank tape, including the final transition to Z.
    Both elapsed time and the number of ones exceed the indicated bound. *)
From G12 Require Export GEndpoint GSeed.
From GCert Require Export FinalCall.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque seed omega Nat.iter target.

Definition F_omega_plus_one (n:nat) := Nat.iter n omega n.
Definition deeper_bound := Nat.iter 97 omega seed.
Theorem deep_terminal : forall b, terminal_deep b -> champion_above b.
Proof.
 intros b [p [u [h [t [L [U [H F]]]]]]].
 eapply champion_weaken; [apply Nat.lt_le_incl,F|].
 exact (live_terminal _ _ _ _ L U H).
Qed.
Definition anchor_bound := Nat.iter 97 omega anchor.
Theorem champion_anchor : champion_above anchor_bound.
Proof. exact (deep_terminal _ record97_anchor). Qed.
Theorem champion_Z_anchor :
  exists time score, run_Z champion time score /\
    anchor_bound<score /\ score+2<=time /\
    (forall m count, run_Z champion m count -> m=time /\ count=score).
Proof. exact (counted_conclusions _ champion_anchor). Qed.
Local Transparent target.
Theorem champion_deep : champion_above deeper_bound.
Proof.
  eapply champion_weaken;[|exact champion_anchor].
  exact (it_base _ omega_steep omega_mono 97 seed anchor ltac:(pose proof seed_lb;lia) anchor_seed).
Qed.

Lemma seed97 : 97<=seed.
Proof.
 pose proof (tower_inc 4).
 assert (B:97 <= tower 4).
 { rewrite tower_s,tower3. change (97<=2^16).
   eapply Nat.le_trans with (m:=2^7);[change (97<=128);lia|apply Nat.pow_le_mono_r;lia]. }
 pose proof (tower_lb (tower 5)). change (97<=tower (tower 5)). lia.
Qed.
Lemma comparison : F_omega_plus_one 97 <= deeper_bound.
Proof. exact (it_base omega omega_steep omega_mono 97 97 seed ltac:(lia) seed97). Qed.
Theorem champion97 : champion_above (F_omega_plus_one 97).
Proof. exact (champion_weaken _ _ comparison champion_deep). Qed.
Theorem champion31 : champion_above (F_omega_plus_one 31).
Proof.
 eapply champion_weaken; [|exact champion97].
 unfold F_omega_plus_one.
 eapply Nat.le_trans;[exact (it_base omega omega_steep omega_mono 31 31 97 ltac:(lia) ltac:(lia))|].
 pose proof (it_mono omega omega_steep 31 97 97 ltac:(lia) ltac:(lia)). lia.
Qed.

Theorem champion_Z97 :
  exists time score, run_Z champion time score /\
    deeper_bound<score /\ score+2<=time /\
    (forall m count, run_Z champion m count -> m=time /\ count=score).
Proof. exact (counted_conclusions _ champion_deep). Qed.

Theorem champion_strong97 :
  halts (parse champion) c0 /\
  (forall n, halts_in (parse champion) c0 n -> deeper_bound<n) /\
  (forall c N, c0 -[parse champion]->* c -> halted (parse champion) c ->
               ones c N -> deeper_bound<N) /\
  (exists time score, with_final_write time score /\
                      deeper_bound<score /\ score<time).
Proof. exact (champion_conclusions _ champion_deep). Qed.

Theorem BB8_lower97 : forall B,
  (forall tm n, halts_in tm c0 n -> n<=B) -> F_omega_plus_one 97 < B.
Proof.
  intros B H. destruct (champion_conclusions _ champion97) as [[n R0] [T _]].
  exact (Nat.lt_le_trans _ _ _ (T n R0) (H _ _ R0)).
Qed.

Print champion.
Print fin_fgh.
Print omega.
Print seed.
Print deeper_bound.
Check champion_Z97.
Print Assumptions champion31.
Print Assumptions BB8_lower97.
Print Assumptions champion_strong97.
Print Assumptions champion_Z97.

Print Assumptions champion_Z_anchor.
