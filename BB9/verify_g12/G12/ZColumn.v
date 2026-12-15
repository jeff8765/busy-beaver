(** Exact residue of the length at each countdown fold. The transition
    count is enormous, but the index follows an affine recurrence. *)
From G12 Require Export ZResidue.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque f Nat.iter pulse Qz Mz rounds.

Definition b0 := (10*Qz-6)%Z.
Definition offset := (60*Qz-8)%Z.
Fixpoint levels (n:nat) : Z :=
   match n with
   | 0 => (b0+60*Qz-29)%Z
   | S k => (offset-2*levels k)%Z
   end.
Definition matched (i n:nat) := exists t:Z, (Z.of_nat i=levels n+Mz*t)%Z.

Lemma seed_long : exists v, length v=8 /\ at_fold 2 source v.
Proof.
  pose proof origin as R. pose proof (pump_len 5 (pump 2 loaded)) as L.
  unfold source. destruct (pump 5 (pump 2 loaded)) as [|a [|d v]];
    try (cbn [length] in L;lia).
  exists (d::v). split;[cbn [length] in *;lia|]. split;[exact R|discriminate].
Qed.
Lemma round_res : exists t:Z, (Z.of_nat rounds=b0+Mz*t)%Z.
Proof.
  pose proof (striped_pump 5 _ (proj1 (ZLoop.cycle 0 1 2 _
      (f_length _ _) enter_cycle))) as V.
  destruct (striped_hd _ _ V) as [t T]. change (Z.of_nat source=40*(Qz+Mz*t)-2*9-4)%Z in T.
  pose proof (proj1 source_split). exists (10*t)%Z. unfold b0.
  replace (Mz*(10*t))%Z with (10*(Mz*t))%Z by ring. lia.
Qed.

Lemma load_eleven : forall a v, length v=8 -> at_fold 2 a v ->
    exists w, path (bank 1 []) a false w /\ striped 11 w.
Proof.
  intros a v Len [R N]. destruct (proj1 (proj1 R)) as [E A].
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
  eexists. split;[exact R4|]. rewrite Len.
  apply (striped_pair 10);[lia|exact (proj1 R2)].
Qed.

(** Two even passes append two copies of P and one entry to the vector. *)
Lemma build_exact : forall b k v, 0<length v -> path (bank k []) (4*b+2) false v ->
    exists w, path (bank (k+2*b+1) []) 0 true w /\ length w=length v+b /\ hd 0 w=hd 0 v.
Proof.
  induction b as [|b IH];intros k v V R.
  - exists v. replace (k+2*0+1) with (1+k) by lia. split;[|lia].
    exact (ZLoop.go_even _ _ _ _ _ R ltac:(lia) eq_refl (t_many k)).
  - pose proof (ZLoop.go_even _ _ _ _ _ R ltac:(lia)
       ltac:(apply Nat.even_spec;exists (2*b+3);lia) (t_many k)) as H.
    pose proof (ZLoop.go_tail _ _ _ _ _ H ltac:(lia)
       ltac:(apply Nat.even_spec;exists (2*b+2);lia) (t_many (1+k))) as J.
    replace (4*S b+2-2+0-2+0) with (4*b+2) in J by lia.
    destruct (IH (1+(1+k)) (v++[4]) ltac:(rewrite length_app;lia) J) as [w [T [L E]]].
    exists w. rewrite length_app in L. cbn [length] in L.
    replace (k+2*S b+1) with (1+(1+k)+2*b+1) by lia. split;[exact T|]. split;[lia|]. rewrite E. destruct v;[cbn in V;lia|reflexivity].
Qed.

Lemma cycles_exact : forall k m j v, 1<=m -> length v=j+1 ->
    path (bank (2+k) activeWord) (2*m+2) false v ->
    exists w, path (bank (2+k) endWord) 0 true w /\ striped (S (j+3*m)) w.
Proof.
  intros k m. induction m as [|m IH];intros j v M L R;[lia|].
  replace (2*S m+2) with (2*m+4) in R by lia.
  pose proof (ZLoop.cycle k _ j v L R) as P0.
  destruct m as [|m].
  - exists (pump j v). split;[apply stop_cycle;exact P0|].
    replace (3*1) with 3 by reflexivity. apply (striped_pump j v (proj1 R)).
  - replace (j+3*S (S m)) with (j+3+3*S m) by lia.
    exact (IH _ _ ltac:(lia) (pump_len j v) P0).
Qed.

Definition column (n j:nat) :=
   exists v, path (bank n endWord) 0 true v /\ striped (S j) v /\ 1<=j.

Lemma first_column : exists i, column (2*(rounds-1)+3) i /\ matched i 0.
Proof.
  pose proof stake_lb. pose proof (proj2 source_split) as U.
  destruct seed_long as [v [L V]]. destruct (load_eleven _ _ L V) as [w [W S0]].
  pose proof (striped_len _ _ S0) as Len.
  rewrite (proj1 source_split) in W.
  destruct (build_exact rounds 1 w ltac:(lia) W) as [[|a z] [R [A D]]]; [cbn [length] in A;lia|].
  cbn [length] in A. assert (N:z<>[]) by (intro E;rewrite E in A;cbn in A;lia).
  destruct (proj1 (proj1 R)) as [E B].
  replace (1+2*rounds+1) with (1+(2+(2*rounds-1))) in R by lia.
  pose proof (restart _ _ _ N R) as T.
  apply Nat.even_spec in E. destruct E as [m E]. subst a.
  destruct (cycles_exact (2*rounds-1) m _ _ ltac:(lia) (f_length (length z) (z++[4])) T)
    as [q [P0 Q]].
  exists (length z+3*m). split.
  - exists q. replace (2*(rounds-1)+3) with (2+(2*rounds-1)) by lia. split;[exact P0|].
    split;[exact Q|lia].
  - destruct (striped_hd 10 _ S0) as [u M]. cbn [hd] in D.
    destruct round_res as [t J]. change (Z.of_nat (hd 0%nat w)=40*(Qz+Mz*u)-2*11-4)%Z in M. exists (t+60*u)%Z. cbn [levels].
    replace (Mz*(t+60*u))%Z with (Mz*t+60*(Mz*u))%Z by ring. lia.
Qed.

Lemma advance : forall k i n, column (4+k) i -> matched i n ->
   exists j, column (2+k) j /\ matched j (S n).
Proof.
  intros k i n [[|a v] [R [S0 I]]] [t T];[contradiction|].
  pose proof (striped_len _ _ S0) as V. cbn [length] in V.
  assert (N:v<>[]) by (intro E;rewrite E in V;cbn in V;lia).
  destruct (proj1 (proj1 R)) as [E A].
  pose proof (expose (2+k) _ _ N R) as H.
  apply Nat.even_spec in E. destruct E as [m E]. subst a.
  assert (L:length (v++[4;4])=i+1+1) by (rewrite length_app;cbn [length];lia).
  destruct (cycles_exact _ m _ _ ltac:(lia) L H) as [w [J D]].
  exists (i+1+3*m). split.
  - exists w. split;[exact J|]. split;[exact D|lia].
  - destruct (proj1 S0) as [u M]. exists (60*u-2*t)%Z. cbn [levels]. unfold offset.
    replace (Mz*(60*u-2*t))%Z with (60*(Mz*u)-2*(Mz*t))%Z by ring. lia.
Qed.
Lemma close_columns : forall c i n, column (2*c+3) i -> matched i n ->
   exists j, column 3 j /\ matched j (c+n).
Proof.
  induction c as [|c IH];intros i n H V; [exists i;split;assumption|].
  replace (2*S c+3) with (4+(2*c+1)) in H by lia.
  destruct (advance _ _ _ H V) as [k [K W]].
  replace (2+(2*c+1)) with (2*c+3) in K by lia.
  replace (S c+n) with (c+S n) by lia. exact (IH _ _ K W).
Qed.
Theorem last_column : exists j, column 3 j /\ matched j (rounds-1).
Proof.
  destruct first_column as [i [H V]].
  pose proof (close_columns _ _ _ H V) as D. rewrite Nat.add_0_r in D. exact D.
Qed.
Print Assumptions last_column.
