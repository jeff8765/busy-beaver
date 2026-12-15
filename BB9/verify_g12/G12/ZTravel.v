(** Counting the possible losses of a tape boundary in units of
    512 cells. Each initial turn fits one unit. All nested calls are free. *)
From G12 Require Export ZWord ZCompute ZStart.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Local Opaque f evalR.

Definition travel i l h z v :=
  valid v /\ way (i*512) Eblank (DD (pl blank l) h z v).
Lemma travel_up : forall i j l h z v, i<=j -> travel i l h z v -> travel j l h z v.
Proof.
  intros i j l h z v I [V T]. split;[exact V|].
  eapply way_more;[exact T|apply Nat.mul_le_mono_r,I].
Qed.
Lemma another : forall i c d e, way (i*512) c d -> way 512 d e ->
    way (S i*512) c e.
Proof.
  intros. rewrite Nat.mul_succ_l. eapply join;eassumption.
Qed.
Lemma travel_fold : forall i l z a v, travel i l 0 z (a::v) -> v<>[] ->
    travel i (l++W) a z v.
Proof.
  intros i l z a v [[A V] R0] H. split.
  - destruct v as [|x v]; [contradiction|].
    inversion V as [|b t J K]; subst. split; [exact (good_weaken 2 4 _ ltac:(lia) J)|exact K].
  - rewrite DD_cons in R0 by (intros T;contradiction).
    rewrite pl_cat. exact R0.
Qed.
Lemma travel_even : forall i l m x h z v, travel i l h z v ->
    0<h -> Nat.even h=true -> compact_widthTurn l (m++rep X x) ->
    travel (S i) m (h-2+x) (negb z) (if z then v++[4] else v).
Proof.
  intros i l m x h z v [V R0] H I T. split.
  - destruct z; [apply valid_pad_any,V|exact V].
  - assert (K : good 2 h).
    { split; [exact I|]. apply Nat.even_spec in I. destruct I as [k J]. lia. }
    unfold compact_widthTurn in T. rename T into U. rewrite pl_cat in U.
    eapply another; [exact R0|].
    rewrite <- DD_shift. apply compact_even_pass; [exact K|apply valid_ready,V|exact U].
Qed.
Lemma travel_pos : forall i l m x h v, travel i l h false v ->
    Nat.odd h=true -> compact_widthTurn l (m++rep X x) ->
    travel (S i) m (h-1+x) false (f (vlevel false v) v).
Proof.
  intros i l m x h v [V R0] H T. split; [apply f_valid,V|].
  unfold compact_widthTurn in T. rename T into U. rewrite pl_cat in U.
  eapply another; [exact R0|]. rewrite <- DD_shift.
  apply compact_positive_pass; [exact H|exact V| |exact U].
  unfold vlevel. destruct v; [contradiction|cbn [length];lia].
Qed.
Lemma jump_go_even : forall i l m x h v,
    travel i l h false v -> 0<h -> Nat.even h=true -> compact_widthTurn l (m++xr x) ->
    travel (S i) m (h-2+x) true v.
Proof. intros. exact (travel_even _ _ _ _ _ _ _ H H0 H1 H2). Qed.
Lemma jump_go_tail : forall i l m x h v,
    travel i l h true v -> 0<h -> Nat.even h=true -> compact_widthTurn l (m++xr x) ->
    travel (S i) m (h-2+x) false (v++[4]).
Proof. intros. exact (travel_even _ _ _ _ _ _ _ H H0 H1 H2). Qed.
Lemma jump_go_positive : forall i j l m x h v,
    travel i l h false v -> length v=j+1 -> Nat.odd h=true -> compact_widthTurn l (m++xr x) ->
    travel (S i) m (h-1+x) false (f j v).
Proof.
  intros i j l m x h v R L H T. pose proof (travel_pos _ _ _ _ _ _ R H T) as K.
  unfold vlevel in K. rewrite L,Nat.add_sub in K. exact K.
Qed.

Lemma jump_cycle : forall i k m j v, length v=j+1 ->
    travel i (bank (2+k) activeWord) (2*m+4) false v ->
    travel (11+i) (bank (2+k) activeWord) (2*m+2) false (pump j v).
Proof.
  intros i k m j v L R.
  assert (E:Nat.even (2*m+4)=true) by (apply Nat.even_spec;exists (m+2);lia).
  assert (D:Nat.even (2*m+2)=true) by (apply Nat.even_spec;exists (m+1);lia).
  assert (O:Nat.odd (2*m+1)=true) by (apply Nat.odd_spec;exists m;lia).
  pose proof (jump_go_even _ _ _ _ _ _ R ltac:(lia) E (compact_t_k0 k)) as R1.
  replace (2*m+4-2+0) with (2*m+2) in R1 by lia.
  pose proof (jump_go_tail _ _ _ _ _ _ R1 ltac:(lia) D (compact_t_k1 k)) as R2.
  replace (2*m+2-2+1) with (2*m+1) in R2 by lia.
  assert (L1:length (v++[4])=j+1+1) by (rewrite length_app,L;reflexivity).
  pose proof (jump_go_positive _ _ _ _ _ _ _ R2 L1 O (compact_t_k2 k)) as R3.
  replace (2*m+1-1+4) with (2*m+4) in R3 by lia.
  pose proof (jump_go_even _ _ _ _ _ _ R3 ltac:(lia) E (compact_t_k3 k)) as R4.
  replace (2*m+4-2+0) with (2*m+2) in R4 by lia.
  pose proof (jump_go_tail _ _ _ _ _ _ R4 ltac:(lia) D (compact_t_k4 k)) as R5.
  replace (2*m+2-2+2) with (2*m+2) in R5 by lia.
  pose proof (jump_go_even _ _ _ _ _ _ R5 ltac:(lia) D (compact_t_k5 k)) as R6.
  replace (2*m+2-2+2) with (2*m+2) in R6 by lia.
  pose proof (jump_go_tail _ _ _ _ _ _ R6 ltac:(lia) D (compact_t_k6 k)) as R7.
  replace (2*m+2-2+1) with (2*m+1) in R7 by lia.
  rewrite <-app_assoc in R7. change ([4]++[4]) with [4;4] in R7. fold (swell j v) in R7.
  assert (L3:length (swell j v)=j+3+1).
  { unfold swell. rewrite length_app,f_length. cbn [length]. lia. }
  pose proof (jump_go_positive _ _ _ _ _ _ _ R7 L3 O (compact_t_k7 k)) as R8.
  replace (2*m+1-1+1) with (2*m+1) in R8 by lia.
  pose proof (jump_go_positive _ _ _ _ _ _ _ R8 (f_length _ _) O (compact_t_k8 k)) as R9.
  replace (2*m+1-1+1) with (2*m+1) in R9 by lia.
  pose proof (jump_go_positive _ _ _ _ _ _ _ R9 (f_length _ _) O (compact_t_k9 k)) as R10.
  replace (2*m+1-1+1) with (2*m+1) in R10 by lia.
  pose proof (jump_go_positive _ _ _ _ _ _ _ R10 (f_length _ _) O (compact_t_ka k)) as R11.
  replace (2*m+1-1+2) with (2*m+2) in R11 by lia. exact R11.
Qed.

Lemma jump_stop_cycle : forall i k v,
    travel i (bank (2+k) activeWord) 2 false v ->
    travel (S i) (bank (2+k) endWord) 0 true v.
Proof.
  intros. exact (jump_go_even _ _ _ _ _ _ H ltac:(lia) eq_refl (compact_t_k0 k)).
Qed.

Lemma jump_expose : forall i k a v, v<>[] ->
    travel i (bank (2+k) endWord) 0 true (a::v) ->
    travel (3+i) (bank k activeWord) (a+2) false (v++[4;4]).
Proof.
  intros i k a v N R.
  destruct (proj1 (proj1 R)) as [E A].
  pose proof (travel_fold _ _ _ _ _ R N) as P0.
  pose proof (jump_go_tail _ _ _ _ _ _ P0 ltac:(lia) E (compact_t_fold0 k)) as P1.
  replace (a-2+2) with a in P1 by lia.
  pose proof (jump_go_even _ _ _ _ _ _ P1 ltac:(lia) E (compact_t_fold1 k)) as P2.
  replace (a-2+2) with a in P2 by lia.
  pose proof (jump_go_tail _ _ _ _ _ _ P2 ltac:(lia) E (compact_t_fold2 k)) as P3.
  replace (a-2+4) with (a+2) in P3 by lia.
  rewrite <-app_assoc in P3. exact P3.
Qed.

Print Assumptions jump_cycle.
