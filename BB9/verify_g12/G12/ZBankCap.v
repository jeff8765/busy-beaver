(** Bounding the vector during the construction and the consumption of
    the bank. An actual turn theorem supplies each path used below. *)
From G12 Require Export ZBudget.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Local Opaque f evalR big omega rounds fin_fgh Nat.iter.

Lemma ready_seed : fits 11 100 28 (pump 5 (pump 2 loaded)).
Proof.
  apply (spend_ten 5 11 100 18);[lia|lia|].
  apply (spend_ten 2 11 100 8);[lia|lia|].
  unfold loaded,initial. rewrite <-fpos by lia.
  apply (spend_two 2 11 100 6);[lia|lia|lia|].
  apply (spend_two 2 11 100 4);[lia|lia|lia|].
  apply (spend_two 2 11 100 2);[lia|lia|lia|].
  apply (spend_two 2 11 100 0);[lia|lia|lia|].
  unfold fits,allowance. rewrite it0. repeat constructor;lia.
Qed.

Lemma full_entry : exists v, length v=8 /\ at_fold 2 source v /\ fits 11 100 28 (source::v).
Proof.
  pose proof origin as R. pose proof (pump_len 5 (pump 2 loaded)) as L.
  pose proof ready_seed as B.
  unfold source. destruct (pump 5 (pump 2 loaded)) as [|a [|d v]];
    try (cbn [length] in L;lia).
  exists (d::v). split;[cbn [length] in *;lia|].
  split;[split;[exact R|discriminate]|exact B].
Qed.

Local Opaque source.
Lemma setup_paid : forall a v, length v=8 -> at_fold 2 a v -> fits 11 100 28 v ->
   exists w, path (bank 1 []) a false w /\ length w=11 /\ fits 11 100 32 w.
Proof.
  intros a v Len [R N] Hcap. destruct (proj1 (proj1 R)) as [E A].
  pose proof (expose 0 _ _ N R) as P0.
  assert (D:Nat.even (a+2)=true).
  { apply Nat.even_spec in E. destruct E as [m E].
    apply Nat.even_spec. exists (m+1). lia. }
  pose proof (ZLoop.go_even _ _ _ _ _ P0 ltac:(lia) D t_seed0) as R1.
  replace (a+2-2+0) with a in R1 by lia.
  pose proof (ZLoop.go_tail _ _ _ _ _ R1 ltac:(lia) E t_seed1) as R2.
  replace (a-2+1) with (a-1) in R2 by lia.
  assert (L:length ((v++[4;4])++[4])=length v+2+1).
  { rewrite !length_app. reflexivity. }
  pose proof (ZLoop.go_positive _ _ _ _ _ _ R2 L (odd_of_even a (conj E A)) t_seed2) as R3.
  replace (a-1-1+3) with (a+1) in R3 by lia.
  assert (O:Nat.odd (a+1)=true).
  { apply Nat.even_spec in E. destruct E as [m E].
    apply Nat.odd_spec. exists m. lia. }
  pose proof (ZLoop.go_positive _ _ _ _ _ _ R3 (f_length _ _) O t_seed3) as R4.
  replace (a+1-1+0) with a in R4 by lia.
  eexists. split;[exact R4|]. split;[rewrite f_length;lia|].
  apply (spend_two _ _ _ 30);[lia|lia|lia|].
  apply (spend_two _ _ _ 28);[lia|lia|lia|].
  apply pad_one;[lia|apply pad_two;[lia|assumption]].
Qed.

Lemma build_paid : forall b k v, path (bank k []) (4*b+2) false v -> fits 11 100 32 v ->
    exists w, path (bank (k+2*b+1) []) 0 true w /\ length w=length v+b /\ fits 11 100 32 w.
Proof.
  induction b as [|b IH];intros k v R B.
  - exists v. replace (k+2*0+1) with (1+k) by lia. split;[|split;[lia|exact B]].
    exact (ZLoop.go_even _ _ _ _ _ R ltac:(lia) eq_refl (t_many k)).
  - pose proof (ZLoop.go_even _ _ _ _ _ R ltac:(lia)
       ltac:(apply Nat.even_spec;exists (2*b+3);lia) (t_many k)) as H.
    pose proof (ZLoop.go_tail _ _ _ _ _ H ltac:(lia)
       ltac:(apply Nat.even_spec;exists (2*b+2);lia) (t_many (1+k))) as J.
    replace (4*S b+2-2+0-2+0) with (4*b+2) in J by lia.
    destruct (IH _ _ J (pad_one 11 100 32 v ltac:(lia) B)) as [w [T [L P0]]].
    exists w. rewrite length_app in L. cbn [length] in L.
    replace (k+2*S b+1) with (1+(1+k)+2*b+1) by lia.
    split;[exact T|split;[lia|exact P0]].
Qed.

Definition baseLimit := fin_fgh 20 100.
Lemma tier_max : 16*allowance 11 100 32 <= baseLimit.
Proof.
  pose proof (room 11 100 32 ltac:(lia)).
  eapply Nat.le_trans;[|unfold baseLimit;apply (f_index 12);lia].
  eapply Nat.le_trans;[apply (many_times 11);lia|].
  unfold allowance. rewrite <-its,(f_iter 11 100). apply many_steps;lia.
Qed.

Lemma bank_loaded :
    exists w, path (bank (2*rounds+2) []) 0 true w /\ 2<=length w /\ safe baseLimit w.
Proof.
  destruct full_entry as [v [L [R B]]].
  assert (P:fits 11 100 28 v) by (apply (below_tl _ _ B)).
  destruct (setup_paid _ _ L R P) as [u [T [U D]]].
  rewrite (proj1 source_split) in T.
  destruct (build_paid _ _ _ T D) as [w [S0 [Len Bound]]].
  exists w. split;[replace (2*rounds+2) with (1+2*rounds+1) by lia;exact S0|].
  assert (A:source<=allowance 11 100 28).
  { exact (Forall_inv B). }
  pose proof source_split. pose proof tier_max.
  pose proof (room 11 100 28 ltac:(lia)).
  assert (Y:allowance 11 100 28<=allowance 11 100 32) by (apply many_steps;lia).
  split;[lia|]. split;[lia|]. split;[lia|].
  eapply below_cut;[|exact Bound]. pose proof (eighth baseLimit). lia.
Qed.

Lemma expand_pos : forall n a v, safe n (a::v) ->
  800<=n /\ 8*a<=n /\ 8*(1+length v)<=n /\ fits (n-1) n 0 v.
Proof.
  intros n a v [N [L B]]. cbn [length] in L.
  pose proof (eighth n). unfold below in B. inversion B;subst.
  split;[lia|]. split;[lia|]. split;[lia|].
  unfold fits,allowance. rewrite it0. eapply below_cut;[|exact (below_tl _ _ B)]. lia.
Qed.

Lemma paid_restart :
    exists w, path (bank (2*(rounds-1)+3) endWord) 0 true w /\
               2<=length w /\ reserve (omega baseLimit) w.
Proof.
  pose proof stake_lb. pose proof (proj2 source_split).
  destruct bank_loaded as [[|a v] [R [L B]]];[cbn in L;lia|].
  cbn [length] in L. assert (N:v<>[]) by (intro E;subst;cbn in L;lia).
  destruct (expand_pos _ _ _ B) as [C [A [D T]]].
  destruct (proj1 (proj1 R)) as [E _].
  replace (2*rounds+2) with (1+(2+(2*rounds-1))) in R by lia.
  pose proof (restart _ _ _ N R) as I.
  apply Nat.even_spec in E. destruct E as [m E]. subst a.
  replace (2*(rounds-1)+3) with (2+(2*rounds-1)) by lia.
  eapply (cycles_bound m (length v) baseLimit (2*rounds-1) 2);[lia|lia|lia|lia|apply f_length| |exact I].
  apply (spend_two _ _ _ 0);[lia|lia|lia|apply pad_one;[lia|exact T]].
Qed.

Lemma paid_advance : forall k n u, path (bank (4+k) endWord) 0 true u ->
    2<=length u -> safe n u ->
    exists w, path (bank (2+k) endWord) 0 true w /\ 2<=length w /\ reserve (omega n) w.
Proof.
  intros k n [|a v] R L B;[cbn in L;lia|].
  cbn [length] in L. assert (N:v<>[]) by (intro E;subst;cbn in L;lia).
  destruct (expand_pos _ _ _ B) as [C [A [D T]]].
  destruct (proj1 (proj1 R)) as [E _]. pose proof (expose (2+k) _ _ N R) as I.
  apply Nat.even_spec in E. destruct E as [m E]. subst a.
  assert (W:length (v++[4;4])=length v+1+1) by (rewrite length_app;cbn [length];lia).
  exact (cycles_bound m (length v+1) n k 0 _ ltac:(lia) C ltac:(lia) ltac:(lia) W
     (pad_two (n-1) n 0 v ltac:(lia) T) I).
Qed.

Lemma paid_chain : forall c n v, path (bank (2*c+3) endWord) 0 true v ->
    2<=length v -> reserve n v ->
    exists w, path (bank 3 endWord) 0 true w /\ 2<=length w /\
                  reserve (Nat.iter c omega n) w.
Proof.
  induction c as [|c IH];intros n v R L B.
  - rewrite it0. exists v. auto.
  - replace (2*S c+3) with (4+(2*c+1)) in R by lia.
    destruct (paid_advance _ _ _ R L (proj1 B)) as [u [P0 [D A]]].
    replace (2+(2*c+1)) with (2*c+3) in P0 by lia.
    rewrite itr. exact (IH _ _ P0 D A).
Qed.

Lemma final_reserve : exists w, path (bank 3 endWord) 0 true w /\ 2<=length w /\
                  reserve (Nat.iter rounds omega baseLimit) w.
Proof.
  destruct paid_restart as [u [U [L R]]].
  pose proof (paid_chain _ _ _ U L R) as A. rewrite <-itr in A.
  replace (S (rounds-1)) with rounds in A by (pose proof (proj2 source_split);pose proof stake_lb;lia).
  exact A.
Qed.
Print Assumptions final_reserve.
