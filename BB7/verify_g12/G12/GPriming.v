(** At the first G fold only two left words alternate. Check that
    prefix directly, then hand the updated vector to the scalar engine. *)
From G12 Require Export GHistory.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition prim1 : bits := [true;false;true;true;false;false;false;true;false;true;false;true;false;true;false;true;true;false].
Definition prim2 : bits := [true;false;true;false;false;true;false;true;false;true;false;true;true;false].
Definition prim3 : bits := [true;false;true;false;false;false;false;true;false;true;false;true;false;true;false;true;true;false].
Definition prim4 : bits := [true;false;true;false;false;true;false;true;false;true;false;true;true;false;true;true;false;true;true;false].
Definition prim5 : bits := [true;false;true;false;false;false;false;true;false;true;false;true;false;true;false;true;false;false].
Definition prim6 : bits := [true;false;true;true;false;true;false;false;false;false;false;false;false;false;false;false;true;false;false;false].
Definition prim7 : bits := [true;false;true;true;false;true;false;false;false;false;false;false;false;false;false;false;false;false].
Definition prim8 : bits := [true;false;true;true;false;true;false;false;false;false;false;false;false;true;false;true;true;false].
Local Ltac pcheck := apply (literal_turn 512); vm_compute; reflexivity.
Lemma prim01 : Turn (common 1) (prim1++xr 0).
Proof. pcheck. Qed.
Lemma prim12 : Turn prim1 (prim2++xr 2).
Proof. pcheck. Qed.
Lemma prim23 : Turn prim2 (prim3++xr 0).
Proof. pcheck. Qed.
Lemma prim32 : Turn prim3 (prim2++xr 2).
Proof. pcheck. Qed.
Lemma prim34 : Turn (prim3++W) (prim4++xr 2).
Proof. pcheck. Qed.
Lemma prim45 : Turn prim4 (prim5++xr 3).
Proof. pcheck. Qed.
Lemma prim56 : Turn prim5 (removelast (removelast prim6)).
Proof. pcheck. Qed.
Lemma prim67 : Turn prim6 (prim7++xr 1).
Proof. pcheck. Qed.
Lemma prim78 : Turn prim7 (prim8++xr 0).
Proof. pcheck. Qed.
Lemma prim_reset : plays reset prim5 prim8.
Proof.
  unfold reset.
  eapply pl_cons; [apply ss_zero,prim56|].
  eapply pl_cons; [apply ss_pos,prim67|].
  eapply pl_cons; [apply ss_pos,prim78|]. constructor.
Qed.

Local Opaque commonA commonV f evalR.
Lemma prim_even : forall k, Nat.even (2*k)=true.
Proof. intros. apply Nat.even_spec. exists k;reflexivity. Qed.
Lemma prim_loop : forall n v, from_path Gblank prim2 (2*(n+1)) false v ->
    from_path Gblank prim3 0 true (v++repeat 4 n).
Proof.
  induction n as [|n I]; intros v P0.
  - rewrite app_nil_r.
    exact (from_even _ _ _ 0 _ _ _ P0 ltac:(lia) eq_refl prim23).
  - pose proof (from_even _ _ _ 0 _ _ _ P0 ltac:(lia) (prim_even _) prim23) as P1.
    replace (2*(S n+1)-2+0) with (2*(n+1)) in P1 by lia.
    pose proof (from_even _ _ _ 2 _ _ _ P1 ltac:(lia) (prim_even _) prim32) as P2.
    replace (2*(n+1)-2+2) with (2*(n+1)) in P2 by lia.
    specialize (I _ P2). rewrite <-app_assoc in I. exact I.
Qed.
Lemma prim_first : forall n, commonA=2*(n+2) ->
    from_path Gblank prim3 0 true (gpad n).
Proof.
  intros n J. pose proof from_G as P0. rewrite J in P0.
  pose proof (from_even _ _ _ 0 _ _ _ P0 ltac:(lia) (prim_even _) prim01) as P1.
  replace (2*(n+2)-2+0) with (2*(n+1)) in P1 by lia.
  pose proof (from_even _ _ _ 2 _ _ _ P1 ltac:(lia) (prim_even _) prim12) as P2.
  replace (2*(n+1)-2+2) with (2*(n+1)) in P2 by lia.
  pose proof (prim_loop n _ P2) as R0. rewrite <-app_assoc in R0. exact R0.
Qed.
Lemma prim_ready : forall n e d w, commonA=2*(n+2) -> gpad n=e::d::w ->
    Nat.odd (e+1)=true /\
    from_path Gblank prim5 (e+1) true (d::(w++[4])).
Proof.
  intros n e d w J U. pose proof (prim_first n J) as P0. rewrite U in P0.
  destruct (proj1 (proj1 P0)) as [E0 K].
  pose proof (from_fold _ _ _ _ _ P0 ltac:(discriminate)) as P1.
  pose proof (from_even _ _ _ 2 _ _ _ P1 ltac:(lia) E0 prim34) as P2.
  replace (e-2+2) with e in P2 by lia.
  pose proof (from_even _ _ _ 3 _ _ _ P2 ltac:(lia) E0 prim45) as P3.
  replace (e-2+3) with (e+1) in P3 by lia.
  split; [|exact P3]. apply Nat.even_spec in E0. destruct E0 as [k ->].
  apply Nat.odd_spec. exists k;lia.
Qed.
Local Transparent commonA.
Lemma gpad_data : exists n e d w,
    commonA=2*(n+2) /\ gpad n=e::d::w /\
    d=gexp /\ length (w++[4])=n+2+2 /\ 4<length (w++[4]).
Proof.
  pose proof common_length as L0.
  assert (E0:Nat.even commonA=true).
  { assert (J:valid thirdV) by
      (unfold thirdV;apply f_valid,f_valid,f_valid,originalV_valid).
    change (Nat.even (hd 0 thirdV)=true).
    destruct thirdV as [|a w]; [contradiction|apply J]. }
  pose proof seed_lb. pose proof seed_large.
  apply Nat.even_spec in E0. destruct E0 as [k K].
  exists (k-2). unfold gpad,gexp. destruct commonV as [|a [|b v]];
    cbn [length] in L0;try lia.
  exists a,b,(v++repeat 4 (S (k-2))).
  split; [lia|]. split; [reflexivity|]. split; [reflexivity|].
  rewrite !length_app,repeat_length. cbn [length]. lia.
Qed.
Print Assumptions gpad_data.
