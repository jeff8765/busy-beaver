From G12 Require Export ZTravel.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Local Notation "c ==! d" := (way 0 c d) (at level 40).
Local Notation "c ==[ k ]! d" := (way k c d) (at level 40).
Local Opaque f evalR Nat.iter rounds.
Lemma wide_start : travel 6 prefixE 5 false initial.
Proof.
  assert (V:valid [14;4;4;4]) by repeat constructor.
  split;[exact (evalR_valid _ _ _ V good12)|].
  eapply append_free;[eapply way_more;[exact compact_blank_to_T|lia]|].
  exact (compact_eval_all 2 (pl blank prefixE) 6 [14;4;4;4] 12 ltac:(lia) (valid_input _ V) good12).
Qed.
Lemma wide_enter : travel 9 (bank 2 activeWord) 6 false loaded.
Proof.
  assert (L:length initial=2+1) by apply evalR_length.
  pose proof (jump_go_positive _ _ _ _ _ _ _ wide_start L eq_refl (compact_t_k8 0)) as R1.
  pose proof (jump_go_positive _ _ _ _ _ _ _ R1 (f_length _ _) eq_refl (compact_t_k9 0)) as R2.
  exact (jump_go_positive _ _ _ _ _ _ _ R2 (f_length _ _) eq_refl (compact_t_ka 0)).
Qed.
Lemma wide_origin :
    travel 32 (bank 2 endWord) 0 true (pump 5 (pump 2 loaded)).
Proof.
  assert (L:length loaded=2+1) by apply f_length.
  pose proof (jump_cycle _ 0 1 2 _ L wide_enter) as R1.
  exact (jump_stop_cycle _ 0 _ (jump_cycle _ 0 0 5 _ (pump_len 2 loaded) R1)).
Qed.

Lemma wide_seed : exists v, length v=8 /\ travel 32 (bank 2 endWord) 0 true (source::v).
Proof.
  pose proof wide_origin as R. pose proof (pump_len 5 (pump 2 loaded)) as L.
  unfold source. destruct (pump 5 (pump 2 loaded)) as [|a [|d v]];
    try (cbn [length] in L;lia).
  exists (d::v). split;[cbn [length] in *;lia|exact R].
Qed.
Lemma wide_setup : forall a v, length v=8 -> travel 32 (bank 2 endWord) 0 true (a::v) ->
   exists w, travel 39 (bank 1 []) a false w /\ length w=11.
Proof.
  intros a v Len R. assert (N:v<>[]) by (intro H;subst;cbn in Len;lia). destruct (proj1 (proj1 R)) as [E A].
  pose proof (jump_expose 32 0 _ _ N R) as P0.
  assert (D:Nat.even (a+2)=true).
  { apply Nat.even_spec in E. destruct E as [m E].
    apply Nat.even_spec. exists (m+1). lia. }
  pose proof (jump_go_even _ _ _ _ _ _ P0 ltac:(lia) D compact_t_seed0) as R1.
  replace (a+2-2+0) with a in R1 by lia.
  pose proof (jump_go_tail _ _ _ _ _ _ R1 ltac:(lia) E compact_t_seed1) as R2.
  replace (a-2+1) with (a-1) in R2 by lia.
  assert (L:length ((v++[4;4])++[4])=length v+2+1).
  { rewrite !length_app. reflexivity. }
  pose proof (jump_go_positive _ _ _ _ _ _ _ R2 L (odd_of_even a (conj E A)) compact_t_seed2) as R3.
  replace (a-1-1+3) with (a+1) in R3 by lia.
  assert (O:Nat.odd (a+1)=true).
  { apply Nat.even_spec in E. destruct E as [m E].
    apply Nat.odd_spec. exists m. lia. }
  pose proof (jump_go_positive _ _ _ _ _ _ _ R3 (f_length _ _) O compact_t_seed3) as R4.
  replace (a+1-1+0) with a in R4 by lia.
  eexists. split;[exact R4|rewrite f_length;lia].
Qed.

Lemma wide_build : forall b i k v, travel i (bank k []) (4*b+2) false v ->
    exists w, travel (i+2*b+1) (bank (k+2*b+1) []) 0 true w /\ length w=length v+b.
Proof.
  induction b as [|b IH];intros i k v R.
  - exists v. replace (k+2*0+1) with (1+k) by lia. split;[|lia]. replace (i+2*0+1) with (S i) by lia.
    exact (jump_go_even _ _ _ _ _ _ R ltac:(lia) eq_refl (compact_t_many k)).
  - pose proof (jump_go_even _ _ _ _ _ _ R ltac:(lia)
       ltac:(apply Nat.even_spec;exists (2*b+3);lia) (compact_t_many k)) as H.
    pose proof (jump_go_tail _ _ _ _ _ _ H ltac:(lia)
       ltac:(apply Nat.even_spec;exists (2*b+2);lia) (compact_t_many (1+k))) as J.
    replace (4*S b+2-2+0-2+0) with (4*b+2) in J by lia.
    destruct (IH _ _ _ J) as [w [T L]].
    exists w. rewrite length_app in L. cbn [length] in L.
    replace (k+2*S b+1) with (1+(1+k)+2*b+1) by lia. replace (i+2*S b+1) with (S (S i)+2*b+1) by lia. split;[exact T|lia].
Qed.
Lemma wide_restart : forall i k a v, v<>[] ->
    travel i (bank (1+k) []) 0 true (a::v) ->
    travel (2+i) (bank k activeWord) (a+2) false (f (length v) (v++[4])).
Proof.
  intros i k a v N R. destruct (proj1 (proj1 R)) as [E A].
  pose proof (travel_fold _ _ _ _ _ R N) as P0.
  unfold bank in P0. rewrite <-app_assoc in P0.
  pose proof (jump_go_tail _ _ _ _ _ _ P0 ltac:(lia) E (compact_t_restart0 k)) as H.
  replace (a-2+3) with (a+1) in H by lia.
  assert (O:Nat.odd (a+1)=true).
  { apply Nat.even_spec in E. destruct E as [m E].
    apply Nat.odd_spec. exists m. lia. }
  assert (L:length (v++[4])=length v+1) by (rewrite length_app;reflexivity).
  pose proof (jump_go_positive _ _ _ _ _ _ _ H L O (compact_t_restart1 k)) as J.
  replace (a+1-1+2) with (a+2) in J by lia. exact J.
Qed.


Print Assumptions wide_restart.
