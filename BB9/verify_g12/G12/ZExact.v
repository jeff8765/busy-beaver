(** Score, height and Graham index of the actual countdown run. *)
From G12 Require Export ZBankCap.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Local Opaque f evalR rounds Nat.iter fin_fgh g.

Lemma final_count : forall u, path (bank 3 endWord) 0 true u -> 2<=length u ->
   exists time score, run_Z champion time score /\ score=sumv u+4*length u+27.
Proof.
  intros [|a v] R L;[cbn in L;lia|].
  assert (N:v<>[]) by (intro E;subst;cbn in L;lia).
  destruct (proj1 (proj1 R)) as [E A].
  pose proof (expose 1 _ _ N R) as H.
  assert (D:Nat.even (a+2)=true).
  { apply Nat.even_spec in E. destruct E as [m E].
    apply Nat.even_spec. exists (m+1). lia. }
  pose proof (ZLoop.go_even _ _ _ _ _ H ltac:(lia) D (t_last0 0)) as R1.
  replace (a+2-2+0) with a in R1 by lia.
  pose proof (ZLoop.go_tail _ _ _ _ _ R1 ltac:(lia) E (t_last1 0)) as R2.
  set (h:=a-2+1) in *. set (w:=(v++[4;4])++[4]) in *.
  assert (P:0<h) by (unfold h;lia).
  destruct (normalize_run _ (end_run h w R2 P)) as [n U].
  pose proof (normalize_ones _ _ (score_done h w)) as W.
  assert (T:halted championTM (normalized (doneConfig h w))) by reflexivity.
  exists (S n),(S (preScore h w)).
  split;[apply count_last;exact (append_halt _ _ _ U T W)|].
  rewrite (score_all _ _ P (proj1 R2)). unfold w,h. rewrite !sum_cat,!length_app.
  cbn [sumv length]. lia.
Qed.

Lemma entry_ceiling : Nat.iter rounds omega baseLimit < diagonal (rounds+1).
Proof.
  pose proof (proj2 source_split) as TL. pose proof stake_lb as SL.
  unfold diagonal. rewrite Nat.add_1_r,itr.
  assert (H:baseLimit+1<=omega (S rounds)).
  { unfold baseLimit,omega. eapply Nat.le_trans;[|apply (f_index 20);lia].
    pose proof (strict_f 20 100 (S rounds) ltac:(lia) ltac:(lia)). lia. }
  assert (T:2<=baseLimit) by (unfold baseLimit;pose proof (steep_f 20 100 ltac:(lia));lia).
  assert (F:forall i, Nat.iter i omega baseLimit < Nat.iter i omega (omega (S rounds))).
  { induction i;[rewrite !it0;lia|].
    rewrite !its.
    pose proof (it_up _ omega_steep i baseLimit T).
    change (fin_fgh (Nat.iter i omega baseLimit) (Nat.iter i omega baseLimit) <
            fin_fgh (Nat.iter i omega (omega (S rounds))) (Nat.iter i omega (omega (S rounds)))).
    eapply Nat.lt_le_trans;[|apply (f_index (Nat.iter i omega baseLimit));lia].
    pose proof (strict_f (Nat.iter i omega baseLimit) (Nat.iter i omega baseLimit)
       (Nat.iter i omega (omega (S rounds))) ltac:(lia) ltac:(lia)). lia. }
  apply F.
Qed.

Theorem score_reserve :
   exists time score, run_Z champion time score /\
     2^(1400*score)<Nat.iter rounds omega baseLimit.
Proof.
  destruct final_reserve as [w [R [L [_ B]]]].
  destruct (final_count w R L) as [n [s [T E]]].
  exists n,s. split;[exact T|rewrite E;exact B].
Qed.

Theorem sharp_score :
   scale 7<rounds<scale 8 /\
   exists time score, run_Z champion time score /\
     diagonal rounds<score /\ score<diagonal (rounds+1) /\
     g (rounds+1)<score /\ score<g (rounds+2) /\
     score<time /\ (Z.of_nat score mod 1000000000000=152938062305)%Z.
Proof.
  split;[apply (proj1 countdown_scale)|].
  destruct countdown_digits as [n [c [R [D [L M]]]]].
  destruct score_reserve as [t [s [T U]]].
  destruct (run_Z_unique _ _ _ _ _ R T) as [E F]. subst t s.
  assert (K:c<2^(1400*c)).
  { clear - c. assert (P:forall x,x<2^x).
    { induction x;[cbn;lia|rewrite Nat.pow_succ_r';lia]. }
    pose proof (P (1400*c));lia. }
  pose proof entry_ceiling.
  pose proof countdown_ceiling as G. fold baseLimit in G.
  destruct countdown_graham as [x [y [_ [W _]]]].
  exists n,c. split;[exact R|]. split;[exact D|].
  split;[clear M;lia|]. split;[clear M;lia|]. split;[clear M;lia|]. split;assumption.
Qed.
Print Assumptions score_reserve.
Print Assumptions sharp_score.
