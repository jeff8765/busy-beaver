(** Symbolic starting state after the first G reset. Its retained
    variables represent commonA and the second component of commonV. *)
From G12 Require Export GPriming.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition g_wallet := raised_wallet initial_wallet 1 (lit 3) 4.
Definition g_index := Linear.lift (plusN (quotient (heat initial_wallet) 2) 2).
Definition g_table :=
  Table g_wallet g_index (offset (heat g_wallet) (-2)) false g_index 2 (twin g_index).
Lemma g_half :
    exactq (heat initial_wallet) 2 = Some (quotient (heat initial_wallet) 2).
Proof. vm_compute. reflexivity. Qed.
Local Opaque commonA commonV gexp.
Lemma half_to_nat : forall n z, (2*z)%Z=Z.of_nat (2*(n+2)) ->
    z=Z.of_nat (n+2).
Proof. intros n z H. lia. Qed.
Lemma subtract_two : forall d, large d 3 ->
    (Z.of_nat d + -2=Z.of_nat (d-2))%Z.
Proof. intros d [H _]. lia. Qed.
Lemma g_index_ok : forall l z n,
    number l (heat initial_wallet)=Z.of_nat commonA ->
    commonA=2*(n+2) ->
    number (z::l) g_index=Z.of_nat (n+2+2).
Proof.
  intros l z n A0 H. unfold g_index. rewrite lift_ok.
  eapply plusN_ok. pose proof (exactq_ok _ _ _ g_half l) as T.
  rewrite A0,H in T. exact (half_to_nat n _ T).
Qed.
Lemma g_start : exists l b, honest g_table l b /\ from_held Gblank prim8 b.
Proof.
  destruct gpad_data as [n [e [d [w [H [U [De [L0 V0]]]]]]]].
  destruct (prim_ready n e d w H U) as [O0 R0].
  pose proof (gpad_frame n) as V. rewrite U in V.
  pose proof (frame_push _ _ _ _ _ _ (frame_pop _ _ _ _ 2 _ _ V)) as P0.
  set (j:=length (w++[4])) in *.
  pose proof (frame_lift _ _ _ _ _ _ j 2 P0 ltac:(lia)
      (budget_raise _ _ _ _ j (fbudget P0) V0)) as P1.
  destruct (reset_frame _ _ _ _ 1 (e+1) d (w++[4]) P1 ltac:(lia) eq_refl O0)
    as [K [S0x [P2 [Z0 T0]]]].
  destruct first_wallet as [l [M A0]].
  pose proof (funded_sub _ _ _ _ (sub_trans _ _ _ sub_g S0x) M) as F0.
  pose proof (raised_sub _ _ _ _ _ _ S0x g_raised) as Y.
  rewrite <-De in Y.
  destruct (put_above K l initial_wallet 1 (lit 3) 3 4 d
    F0 (border (fbudget P2)) (lit_ok l 3) Y ltac:(cbn;lia)) as [z [F1 D0]].
  assert (J:number (z::l) g_index=Z.of_nat j).
  { rewrite L0. exact (g_index_ok _ _ _ A0 H). }
  exists (z::l),(State (d-2) false (resetF j (e+1) (w++[4]))).
  split.
  - exists K,j,(100+2*(e+1+1)+4). constructor.
    + exact F1.
    + change (number (z::l) (offset (heat (raised_wallet initial_wallet 1 (lit 3) 4)) (-2))=
              Z.of_nat (d-2)).
      rewrite offset_ok,D0. exact (subtract_two _ (major Y)).
    + reflexivity.
    + cbn [vec flag indexJ g_table vlevel]. rewrite reset_length,Nat.add_sub. exact J.
    + exact J.
    + exact P2.
    + exists j. exact (conj J Z0).
  - exact (stable_script (from_held Gblank) (from_one Gblank) _ _ _ _ _ prim_reset T0 R0).
Qed.
Print Assumptions g_start.
