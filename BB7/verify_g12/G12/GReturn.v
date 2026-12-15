(** A permanent return for the G start. We remove the first literal
    transition of the return in order to prove positive progress. *)
From G12 Require Export GShared.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition g0 := X++X++Y++[false]++X++X++Zb.
Definition g1 := X++X++[false]++X++rep Zb 3.
Definition g2 := X++X++Y++[false]++rep X 3++[false].
Definition g3 := P++X++Y++Y++[false]++X++Y.
Definition g4 := P++X++Y++Y++Y++[false].
Definition g5 := P++X++Y++X++Zb.
Definition g6 := P++Y++X++X++Zb.
Definition g7 := X++X++[false]++X++Zb.
Local Ltac gcheck := apply (literal_turn 512); vm_compute; reflexivity.
Lemma g01 : Turn (g0++W) (g1++xr 2).
Proof. gcheck. Qed.
Lemma g12 : Turn g1 (g2++xr 3).
Proof. gcheck. Qed.
Lemma g23 : Turn g2 (P++X++Y++Y++[false]++X).
Proof. gcheck. Qed.
Lemma g34 : Turn g3 (g4++xr 1).
Proof. gcheck. Qed.
Lemma g45 : Turn g4 (g5++xr 0).
Proof. gcheck. Qed.
Lemma g56 : Turn g5 (g6++xr 0).
Proof. gcheck. Qed.
Lemma g67 : Turn g6 (g7++xr 2).
Proof. gcheck. Qed.
Lemma g70 : Turn g7 (g0++xr 0).
Proof. gcheck. Qed.
Lemma g07 : Turn g0 (g7++xr 2).
Proof. gcheck. Qed.

Definition gsafe v := valid v /\ 5<=length v /\ 4<=hd 0 v /\ 8<=hd 0 (tl v).
Lemma gsafe_pad : forall v, gsafe v -> gsafe (v++[4]).
Proof.
  intros v [V [L0 D0]]. split; [apply valid_pad_any,V|].
  split; [rewrite length_app;lia|].
  destruct v as [|a [|b v]]; try (cbn [length] in L0;lia); exact D0.
Qed.
Lemma gsecond : forall j v, 1<=j -> valid v -> 10<=hd 0 (tl (f j v)).
Proof.
  intros j v J V. pose proof (valid_ok2 _ V) as A0.
  pose proof (big_grows j J (hd 4 v) (proj1 A0)).
  assert (N:tl (f j v)<>[]).
  { pose proof (f_length j v). destruct (f j v) as [|a [|b u]]; [| |discriminate];
      cbn [length] in *;lia. }
  pose proof (above_hd _ _ N (big_tail j J v A0)). lia.
Qed.
Lemma gsafe_after : forall j v, 4<=j -> valid v -> gsafe (f j (f j v)).
Proof.
  intros j v J V. split; [apply f_valid,f_valid,V|].
  split; [rewrite f_length;lia|]. split.
  - rewrite f_head by (try rewrite f_length;lia).
    unfold GTwo.second. pose proof (gsecond j v ltac:(lia) V). lia.
  - pose proof (gsecond j _ ltac:(lia) (f_valid j v V)). lia.
Qed.

Definition post_entry e v : config :=
  (D,(S1 >> pl (pl blank (g0++W)) (dword e true v),S0,blank)).
Lemma post_bounce : forall l, (D,(S1 >> l,S0,blank)) ==> l <{{B}} pr Jb blank.
Proof. execute. Qed.
Lemma post_path : forall e v, good 2 e -> valid v ->
    from_path (post_entry e v) g1 e false (v++[4]).
Proof.
  intros e v E0 V. split; [apply valid_pad_any,V|].
  pose proof (Turn_ok _ _ g01) as T. rewrite (pl_cat g1 (xr 2)) in T.
  assert (R0 : post_entry e v ==> prepared (pl (pl blank g1) (xr 2)) e true v).
  { unfold post_entry,dword,prepared. rewrite app_assoc,pl_cat.
    eapply evstep_trans; [apply post_bounce|].
    eapply evstep_trans; [apply back_body,(valid_ready true _ V)|].
    eapply evstep_trans; [apply back_block;destruct E0;lia|]. apply T. }
  eapply evstep_trans; [exact R0|].
  eapply evstep_trans; [apply even_prepared;[exact E0|apply valid_ready,V]|].
  rewrite DD_shift. replace (e-2+2) with e by (destruct E0;lia). constructor.
Qed.

Lemma repeat_g : forall n c v, from_path c g0 (2*n) true v -> gsafe v ->
    exists w, from_path c g0 0 true w /\ gsafe w.
Proof.
  induction n as [|n I]; intros c v R0 S0x; [exists v;auto|].
  assert (E0:Nat.even (2*S n)=true) by (apply Nat.even_spec;exists (S n);reflexivity).
  pose proof (from_even c _ _ 2 _ _ _ R0 ltac:(lia) E0 g07) as R1.
  replace (2*S n-2+2) with (2*S n) in R1 by lia.
  pose proof (from_even c _ _ 0 _ _ _ R1 ltac:(lia) E0 g70) as R2.
  replace (2*S n-2+0) with (2*n) in R2 by lia.
  exact (I c _ R2 (gsafe_pad _ S0x)).
Qed.
Lemma shrink_g : forall c d v, from_path c g5 (d-2) false v ->
    Nat.even d=true -> 8<=d -> gsafe v ->
    exists w, from_path c g0 0 true w /\ gsafe w.
Proof.
  intros c d v P0 E0 D0 U. apply Nat.even_spec in E0. destruct E0 as [k K].
  assert (E2:Nat.even (d-2)=true) by (apply Nat.even_spec;exists (k-1);lia).
  assert (E4:Nat.even (d-4)=true) by (apply Nat.even_spec;exists (k-2);lia).
  pose proof (from_even c _ _ 0 _ _ _ P0 ltac:(lia) E2 g56) as P1.
  replace (d-2-2+0) with (d-4) in P1 by lia.
  pose proof (from_even c _ _ 2 _ _ _ P1 ltac:(lia) E4 g67) as P2.
  replace (d-4-2+2) with (d-4) in P2 by lia.
  pose proof (from_even c _ _ 0 _ _ _ P2 ltac:(lia) E4 g70) as P3.
  replace (d-4-2+0) with (2*(k-3)) in P3 by lia.
  exact (repeat_g (k-3) c _ P3 (gsafe_pad _ U)).
Qed.
Lemma advance_g : forall c d v, from_path c g3 (d-1) false v ->
    Nat.even d=true -> 8<=d -> 5<=length v ->
    exists w, from_path c g0 0 true w /\ gsafe w.
Proof.
  intros c d v P0 E0 D0 L0.
  assert (G0:good 2 d) by (split; [exact E0|lia]).
  pose proof (odd_of_even d G0) as H.
  pose proof (from_pos c _ _ 1 _ _ P0 H g34) as P1.
  replace (d-1-1+1) with (d-1) in P1 by lia.
  pose proof (from_pos c _ _ 0 _ _ P1 H g45) as P2.
  replace (d-1-1+0) with (d-2) in P2 by lia.
  unfold vlevel in P2. rewrite f_length in P2.
  replace (length v-1+1-1) with (length v-1) in P2 by lia.
  exact (shrink_g c _ _ P2 E0 D0 (gsafe_after (length v-1) v ltac:(lia) (proj1 P0))).
Qed.
Lemma start_g : forall e d v, gsafe (e::d::v) ->
    exists w, from_path (post_entry e (d::v)) g0 0 true w /\ gsafe w.
Proof.
  intros e d v [V [L0 [E0 D0]]]. cbn [hd tl length] in E0,D0,L0.
  destruct V as [A0 B0]. inversion B0 as [|? ? [Ed D1] V0]; subst.
  assert (G0:valid (d::v)) by (split;[split;[exact Ed|lia]|exact V0]).
  pose proof (post_path e (d::v) A0 G0) as P1.
  pose proof (from_even _ _ _ 3 _ _ _ P1 ltac:(lia) (proj1 A0) g12) as P2.
  replace (e-2+3) with (e+1) in P2 by lia.
  assert (O0:Nat.odd (e+1)=true).
  { destruct A0 as [Ev _]. apply Nat.even_spec in Ev. destruct Ev as [k ->].
    apply Nat.odd_spec. exists k;lia. }
  change (from_path (post_entry e (d::v)) g2 (e+1) true (d::(v++[4]))) in P2.
  pose proof (from_zero _ _ _ _ _ _ P2 O0 g23) as P3.
  eapply (advance_g _ d _); [exact P3|exact Ed|exact D0|].
  apply Nat.le_trans with (length (v++[4])+1).
  - rewrite length_app. cbn [length]. lia.
  - rewrite iter_f_length; [lia|rewrite length_app;reflexivity].
Qed.

Definition recurrent v := DD (pl blank g0) 0 true v.
Theorem g_permanent : forall v, gsafe v -> ~ halts gm (recurrent v).
Proof.
  intros v H. apply (progress_nonhalt_cond gm (list nat) v recurrent gsafe); [|exact H].
  intros [|e [|d w]] S0x; try (destruct S0x as [_ [L0 _]];cbn [length] in L0;lia).
  destruct (start_g _ _ _ S0x) as [u [[_ T] V]].
  exists u. split; [|exact V].
  unfold recurrent. rewrite DD_cons by (intro;discriminate). unfold post_entry in T. rewrite pl_cat in T.
  eapply progress_intro; [|exact T]. apply @step_right. reflexivity.
Qed.
Print Assumptions g_permanent.
