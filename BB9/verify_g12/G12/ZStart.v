(** From the literal blank-tape run to a variable, odd number of
    countdown blocks. This file joins the two independent inductions
    on the inner counter and on the number of remaining blocks. *)
From G12 Require Export ZRise.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition initial := evalR 2 [14;4;4;4] 12.
Definition loaded := f 2 (f 2 (f 2 initial)).
Definition source := hd 0 (pump 5 (pump 2 loaded)).
Definition rounds := (source-2)/4.

Local Opaque f evalR Nat.iter.
Lemma at_start : path prefixE 5 false initial.
Proof.
  assert (V:valid [14;4;4;4]) by repeat constructor.
  split;[exact (evalR_valid _ _ _ V good12)|].
  eapply evstep_trans;[exact blank_to_T|].
  exact (eval_all 2 (pl blank prefixE) 6 [14;4;4;4] 12 ltac:(lia) (valid_input _ V) good12).
Qed.
Lemma enter_cycle : path (bank 2 activeWord) 6 false loaded.
Proof.
  assert (L:length initial=2+1) by apply evalR_length.
  pose proof (go_positive _ _ _ _ _ _ at_start L eq_refl (t_k8 0)) as R1.
  pose proof (go_positive _ _ _ _ _ _ R1 (f_length _ _) eq_refl (t_k9 0)) as R2.
  exact (go_positive _ _ _ _ _ _ R2 (f_length _ _) eq_refl (t_ka 0)).
Qed.
Lemma origin :
    path (bank 2 endWord) 0 true (pump 5 (pump 2 loaded)).
Proof.
  assert (L:length loaded=2+1) by apply f_length.
  pose proof (cycle 0 1 2 _ L enter_cycle) as R1.
  exact (stop_cycle 0 _ (cycle 0 0 5 _ (pump_len 2 loaded) R1)).
Qed.
Lemma source_split : source=4*rounds+2 /\ stake<=rounds.
Proof.
  destruct (entry_parity loaded (proj1 enter_cycle)) as [b [E H]].
  fold source in E. assert (K:rounds=b).
  { unfold rounds. rewrite E. replace (4*b+2-2) with (b*4) by lia.
    apply Nat.div_mul. lia. }
  lia.
Qed.
Lemma seed_fold : exists v, at_fold 2 source v.
Proof.
  pose proof origin as R. pose proof (pump_len 5 (pump 2 loaded)) as L.
  unfold source. destruct (pump 5 (pump 2 loaded)) as [|a [|d v]];
    try (cbn [length] in L;lia).
  exists (d::v). split;[exact R|discriminate].
Qed.

(** The exceptional empty-prefix return builds one P and retains a. *)
Lemma make_one : forall a v, at_fold 2 a v ->
    exists w, path (bank 1 []) a false w /\ 2<=length w.
Proof.
  intros a v [R N]. destruct (proj1 (proj1 R)) as [E A].
  pose proof (expose 0 _ _ N R) as P0.
  assert (D:Nat.even (a+2)=true).
  { apply Nat.even_spec in E. destruct E as [m E].
    apply Nat.even_spec. exists (m+1). lia. }
  pose proof (go_even _ _ _ _ _ P0 ltac:(lia) D t_seed0) as R1.
  replace (a+2-2+0) with a in R1 by lia.
  pose proof (go_tail _ _ _ _ _ R1 ltac:(lia) E t_seed1) as R2.
  replace (a-2+1) with (a-1) in R2 by lia.
  assert (L:length ((v++[4;4])++[4])=length v+2+1).
  { rewrite !length_app. reflexivity. }
  pose proof (go_positive _ _ _ _ _ _ R2 L (odd_of_even a (conj E A)) t_seed2) as R3.
  replace (a-1-1+3) with (a+1) in R3 by lia.
  assert (O:Nat.odd (a+1)=true).
  { apply Nat.even_spec in E. destruct E as [m E].
    apply Nat.odd_spec. exists m. lia. }
  pose proof (go_positive _ _ _ _ _ _ R3 (f_length _ _) O t_seed3) as R4.
  replace (a+1-1+0) with a in R4 by lia.
  eexists. split;[exact R4|rewrite f_length;lia].
Qed.

(** Two even passes append two copies of P and one entry to the vector. *)
Lemma build_blocks : forall b k v, path (bank k []) (4*b+2) false v ->
    exists w, path (bank (k+2*b+1) []) 0 true w /\ length w=length v+b.
Proof.
  induction b as [|b IH];intros k v R.
  - exists v. replace (k+2*0+1) with (1+k) by lia. split;[|lia].
    exact (go_even _ _ _ _ _ R ltac:(lia) eq_refl (t_many k)).
  - pose proof (go_even _ _ _ _ _ R ltac:(lia)
       ltac:(apply Nat.even_spec;exists (2*b+3);lia) (t_many k)) as H.
    pose proof (go_tail _ _ _ _ _ H ltac:(lia)
       ltac:(apply Nat.even_spec;exists (2*b+2);lia) (t_many (1+k))) as J.
    replace (4*S b+2-2+0-2+0) with (4*b+2) in J by lia.
    destruct (IH _ _ J) as [w [T L]].
    exists w. rewrite length_app in L. cbn [length] in L.
    replace (k+2*S b+1) with (1+(1+k)+2*b+1) by lia. split;[exact T|lia].
Qed.
Lemma generated :
    exists w, path (bank (2*rounds+2) []) 0 true w /\ rounds+2<=length w.
Proof.
  destruct seed_fold as [v V]. destruct (make_one _ _ V) as [u [P0 L]].
  rewrite (proj1 source_split) in P0.
  destruct (build_blocks _ _ _ P0) as [w [T D]].
  exists w. replace (2*rounds+2) with (1+2*rounds+1) by lia. split;[exact T|lia].
Qed.

Lemma restart : forall k a v, v<>[] ->
    path (bank (1+k) []) 0 true (a::v) ->
    path (bank k activeWord) (a+2) false (f (length v) (v++[4])).
Proof.
  intros k a v N R. destruct (proj1 (proj1 R)) as [E A].
  pose proof (path_fold _ _ _ _ R N) as P0.
  unfold bank in P0. rewrite <-app_assoc in P0.
  pose proof (go_tail _ _ _ _ _ P0 ltac:(lia) E (t_restart0 k)) as H.
  replace (a-2+3) with (a+1) in H by lia.
  assert (O:Nat.odd (a+1)=true).
  { apply Nat.even_spec in E. destruct E as [m E].
    apply Nat.odd_spec. exists m. lia. }
  assert (L:length (v++[4])=length v+1) by (rewrite length_app;reflexivity).
  pose proof (go_positive _ _ _ _ _ _ H L O (t_restart1 k)) as J.
  replace (a+1-1+2) with (a+2) in J by lia. exact J.
Qed.

Lemma countdown_ready : exists a v, at_fold (2*(rounds-1)+3) a v /\ omega rounds<=a.
Proof.
  pose proof (proj2 source_split) as K. pose proof stake_lb as U.
  destruct generated as [[|a v] [P0 L]];[cbn [length] in L;lia|].
  cbn [length] in L. assert (N:v<>[]) by (intro E;rewrite E in L;cbn in L;lia).
  destruct (proj1 (proj1 P0)) as [E A].
  replace (2*rounds+2) with (1+(2+(2*rounds-1))) in P0 by lia.
  pose proof (restart _ _ _ N P0) as H.
  apply Nat.even_spec in E. destruct E as [m E]. subst a.
  destruct (finish_cycles (2*rounds-1) m _ _ ltac:(lia)
             (f_length (length v) (v++[4])) H) as [w [T [D G]]].
  replace (2*(rounds-1)+3) with (2+(2*rounds-1)) by lia.
  eapply lead;[exact T|lia|].
  pose proof (big_exp (length v+3*m) rounds ltac:(lia) ltac:(lia)). lia.
Qed.
Lemma drop_one : forall b a, 2<=b -> omega b<=a ->
    diagonal b<=Nat.iter (b-1) omega a.
Proof.
  intros [|b] a B K;[lia|]. replace (S b-1) with b by lia. unfold diagonal.
  rewrite (itr omega b (S b)).
  apply (it_base _ omega_steep omega_mono);[pose proof (omega_steep _ B);lia|exact K].
Qed.
Local Opaque source rounds.
Theorem from_blank : last_at_least (diagonal rounds).
Proof.
  destruct countdown_ready as [a [v [R K]]].
  pose proof (proj2 source_split) as S0'. pose proof stake_lb.
  eapply last_down;[|exact (countdown _ _ _ R)].
  exact (drop_one rounds a ltac:(lia) K).
Qed.
Print Assumptions from_blank.
