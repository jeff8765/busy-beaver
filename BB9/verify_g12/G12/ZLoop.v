(** Eleven moves at positive depth implement a triangular growth rule.
    The entire prefix is retained. At h=2 the very first move instead
    goes to a fold where the next counter is exposed. *)
From G12 Require Export ZTurns ZPower.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque f evalR.
Lemma go_even : forall l m x h v,
    path l h false v -> 0<h -> Nat.even h=true -> Turn l (m++xr x) ->
    path m (h-2+x) true v.
Proof. intros. exact (path_even _ _ _ _ _ _ H H0 H1 H2). Qed.
Lemma go_tail : forall l m x h v,
    path l h true v -> 0<h -> Nat.even h=true -> Turn l (m++xr x) ->
    path m (h-2+x) false (v++[4]).
Proof. intros. exact (path_even _ _ _ _ _ _ H H0 H1 H2). Qed.
Lemma go_positive : forall j l m x h v,
    path l h false v -> length v=j+1 -> Nat.odd h=true -> Turn l (m++xr x) ->
    path m (h-1+x) false (f j v).
Proof.
  intros j l m x h v R L H T. pose proof (path_pos _ _ _ _ _ R H T) as K.
  unfold vlevel in K. rewrite L,Nat.add_sub in K. exact K.
Qed.

Lemma pump_len : forall j v, length (pump j v)=j+3+1.
Proof. intros. unfold pump,quad. apply f_length. Qed.

Lemma cycle : forall k m j v, length v=j+1 ->
    path (bank (2+k) activeWord) (2*m+4) false v ->
    path (bank (2+k) activeWord) (2*m+2) false (pump j v).
Proof.
  intros k m j v L R.
  assert (E:Nat.even (2*m+4)=true) by (apply Nat.even_spec;exists (m+2);lia).
  assert (D:Nat.even (2*m+2)=true) by (apply Nat.even_spec;exists (m+1);lia).
  assert (O:Nat.odd (2*m+1)=true) by (apply Nat.odd_spec;exists m;lia).
  pose proof (go_even _ _ _ _ _ R ltac:(lia) E (t_k0 k)) as R1.
  replace (2*m+4-2+0) with (2*m+2) in R1 by lia.
  pose proof (go_tail _ _ _ _ _ R1 ltac:(lia) D (t_k1 k)) as R2.
  replace (2*m+2-2+1) with (2*m+1) in R2 by lia.
  assert (L1:length (v++[4])=j+1+1) by (rewrite length_app,L;reflexivity).
  pose proof (go_positive _ _ _ _ _ _ R2 L1 O (t_k2 k)) as R3.
  replace (2*m+1-1+4) with (2*m+4) in R3 by lia.
  pose proof (go_even _ _ _ _ _ R3 ltac:(lia) E (t_k3 k)) as R4.
  replace (2*m+4-2+0) with (2*m+2) in R4 by lia.
  pose proof (go_tail _ _ _ _ _ R4 ltac:(lia) D (t_k4 k)) as R5.
  replace (2*m+2-2+2) with (2*m+2) in R5 by lia.
  pose proof (go_even _ _ _ _ _ R5 ltac:(lia) D (t_k5 k)) as R6.
  replace (2*m+2-2+2) with (2*m+2) in R6 by lia.
  pose proof (go_tail _ _ _ _ _ R6 ltac:(lia) D (t_k6 k)) as R7.
  replace (2*m+2-2+1) with (2*m+1) in R7 by lia.
  rewrite <-app_assoc in R7. change ([4]++[4]) with [4;4] in R7. fold (swell j v) in R7.
  assert (L3:length (swell j v)=j+3+1).
  { unfold swell. rewrite length_app,f_length. cbn [length]. lia. }
  pose proof (go_positive _ _ _ _ _ _ R7 L3 O (t_k7 k)) as R8.
  replace (2*m+1-1+1) with (2*m+1) in R8 by lia.
  pose proof (go_positive _ _ _ _ _ _ R8 (f_length _ _) O (t_k8 k)) as R9.
  replace (2*m+1-1+1) with (2*m+1) in R9 by lia.
  pose proof (go_positive _ _ _ _ _ _ R9 (f_length _ _) O (t_k9 k)) as R10.
  replace (2*m+1-1+1) with (2*m+1) in R10 by lia.
  pose proof (go_positive _ _ _ _ _ _ R10 (f_length _ _) O (t_ka k)) as R11.
  replace (2*m+1-1+2) with (2*m+2) in R11 by lia. exact R11.
Qed.

Lemma stop_cycle : forall k v,
    path (bank (2+k) activeWord) 2 false v ->
    path (bank (2+k) endWord) 0 true v.
Proof.
  intros. exact (go_even _ _ _ _ _ H ltac:(lia) eq_refl (t_k0 k)).
Qed.

Lemma finish_cycles : forall k m j v, 1<=m -> length v=j+1 ->
    path (bank (2+k) activeWord) (2*m+2) false v ->
    exists w, path (bank (2+k) endWord) 0 true w /\
      length w=j+3*m+1 /\ big (j+3*m) 2<=hd 0 w.
Proof.
  intros k m. induction m as [|m IH];intros j v M L R;[lia|].
  replace (2*S m+2) with (2*m+4) in R by lia.
  pose proof (cycle k _ j v L R) as P0.
  destruct m as [|m].
  - exists (pump j v). split;[apply stop_cycle;exact P0|].
    split;[apply pump_len|apply final_gain;exact (proj1 R)].
  - replace (j+3*S (S m)) with (j+3+3*S m) by lia.
    exact (IH _ _ ltac:(lia) (pump_len j v) P0).
Qed.

(** Moving W to the left exposes the first counter. The next three
    even sweeps consume two copies of P and retain length plus one. *)
Lemma expose : forall k a v, v<>[] ->
    path (bank (2+k) endWord) 0 true (a::v) ->
    path (bank k activeWord) (a+2) false (v++[4;4]).
Proof.
  intros k a v N R.
  destruct (proj1 (proj1 R)) as [E A].
  pose proof (path_fold _ _ _ _ R N) as P0.
  pose proof (go_tail _ _ _ _ _ P0 ltac:(lia) E (t_fold0 k)) as P1.
  replace (a-2+2) with a in P1 by lia.
  pose proof (go_even _ _ _ _ _ P1 ltac:(lia) E (t_fold1 k)) as P2.
  replace (a-2+2) with a in P2 by lia.
  pose proof (go_tail _ _ _ _ _ P2 ltac:(lia) E (t_fold2 k)) as P3.
  replace (a-2+4) with (a+2) in P3 by lia.
  rewrite <-app_assoc in P3. exact P3.
Qed.
Print Assumptions finish_cycles.
