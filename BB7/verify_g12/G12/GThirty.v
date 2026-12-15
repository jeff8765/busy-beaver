(** One last diagonal remains on the tape.  In the final vector its
    first entry alone certifies the stronger lower bound. *)
From G12 Require Export GResult.
From GCert Require Export FinalCall.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque seed omega Nat.iter target.

Definition deeper_bound := Nat.iter 30 omega seed.
Lemma hd_counter : forall v, hd 0 v <= counterSum v.
Proof. intros [|x v];cbn [hd counterSum fold_right];lia. Qed.
Theorem deep_terminal : forall b, terminal_deep b -> champion_above b.
Proof.
 intros b [p [u [v [k [h [t [L [U [V [H F]]]]]]]]]].
 destruct (normalized_terminal _ _ _ _ _ _ L U V H) as [n [c [R0 [T W]]]].
 exists n,c,(preScore p u v k h t).
 split; [exact R0|]. split; [exact T|]. split; [exact W|].
 split.
 - pose proof (hd_counter t). unfold preScore. lia.
 - pose proof (time_gap _ _ _ R0 T W). lia.
Qed.
Local Transparent target.
Theorem champion_deep : champion_above deeper_bound.
Proof. exact (deep_terminal _ record30_seed). Qed.
Theorem champion30 : champion_above (F_omega_plus_one 30).
Proof. exact (deep_terminal _ record30). Qed.

Theorem time30 :
  halts (parse champion) c0 /\
  forall n, halts_in (parse champion) c0 n -> F_omega_plus_one 30 < n.
Proof.
  destruct (champion_conclusions _ champion30) as [H [T _]].
  exact (conj H T).
Qed.
Theorem BB7_lower30 : forall B,
  (forall tm n, halts_in tm c0 n -> n<=B) -> F_omega_plus_one 30 < B.
Proof.
  intros B H. destruct time30 as [[n R0] T].
  exact (Nat.lt_le_trans _ _ _ (T n R0) (H _ _ R0)).
Qed.

Theorem champion_strong30 :
  halts (parse champion) c0 /\
  (forall n, halts_in (parse champion) c0 n -> deeper_bound<n) /\
  (forall c N, c0 -[parse champion]->* c -> halted (parse champion) c ->
               ones c N -> deeper_bound<N) /\
  (exists time score, with_final_write time score /\
                      deeper_bound<score /\ score<time).
Proof. exact (champion_conclusions _ champion_deep). Qed.

Theorem champion_Z30 :
  exists time score, run_Z champion time score /\
    deeper_bound<score /\ score+2<=time /\
    (forall m count, run_Z champion m count -> m=time /\ count=score).
Proof. exact (counted_conclusions _ champion_deep). Qed.

Theorem three_starts30 :
  exists n count, deeper_bound<count /\ count+2<=S n /\
    counted_pair champion (S n) count /\
    counted_pair tied (S n) count /\
    counted_pair earlier n count.
Proof. exact (tied_times _ champion_deep). Qed.

Print deeper_bound.
Check time30.
Check champion_Z30.
Print Assumptions time30.
Print Assumptions BB7_lower30.
Print Assumptions champion_strong30.
Print Assumptions champion_Z30.
Print Assumptions three_starts30.
