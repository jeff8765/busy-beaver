(** Compare both literal tables, including the final transition to Z. *)
From Detour Require Export DTrace DCredit.
Set Default Goal Selector "!".
Local Open Scope nat_scope.

Lemma detour_link : exists t s u, run_Z champion t s /\ run_Z detour u s /\
    21*t + 2*s + 15 <= 19*u /\ u <= 3*t.
Proof.
  destruct at_halt as [n [l [r T]]].
  assert (M:marked_side Eblank) by (split; exact I).
  assert (W:sides Eblank 0 0) by (split; exists ([]:list Sym);split;reflexivity).
  destruct (counted_simulation _ _ _ T 0 0 M W)
    as (i & j & k & [L0 R0] & K & V & U).
  change (n+4*i+j<=0+4*0+0+19*k) in V.
  destruct (count_pop _ _ L0) as [h [L1 Eq]].
  change (i=0+h) in Eq.
  destruct L0 as [Ls [EL CL]], R0 as [Rs [ER CR]], L1 as [X [EX CX]].
  change (l=X *> blank) in EX.
  assert (N:ones (stH,(S0 >> l,S1,r)) (i+1+j)).
  { exists stH,Ls,Rs,S1. split;[rewrite EL,ER;reflexivity|].
    cbn [sym_val]. lia. }
  destruct (Split.GEndpoint.literal_end _ _ _ (normalized_run _ _ T)
    ltac:(reflexivity) (normalize_ones _ _ N)) as [Old Later].
  assert (A0:Eblank -[dm]->> (n+2*k+1) / (A,(l,S0,S0 >> r))).
  { eapply multistep_trans; [exact U|].
    eapply multistep_S;[apply @step_left;reflexivity|constructor]. }
  assert (Z0:ones (E,(S0 >> r,S1,l)) (i+1+j)).
  { exists E,(S0::Rs),X,S1. split;[rewrite ER,EX;reflexivity|].
    cbn [sym_val count1]. lia. }
  exists (S n),(i+1+j),(S (n+2*k+1)). split;[exact Old|]. split.
  - exists (move_right (S0 >> r,S1,l)). split.
    + rewrite Nat.iter_succ,(G12.GEndpoint.steps_tick _ _ _ _ (normalize_detour _ _ A0)).
      reflexivity.
    + apply (G12.GEndpoint.ones_state E),G12.GTimes.write_right_ones,Z0.
  - split;lia.
Qed.

(** Even the coarse factor of three fits inside the old interval. *)
From Split Require Digits.
Local Opaque fin_fgh Nat.iter Graham.A Graham.g.

Lemma room : forall x y, 2<=x -> x<y -> 3*omega x < omega y.
Proof.
  intros x y L M. unfold omega.
  pose proof (f_mono x x y L ltac:(lia)).
  pose proof (steep_f x x L).
  pose proof (Graham.twice_f x (fin_fgh x y) ltac:(lia) ltac:(lia)).
  pose proof (Graham.twice_f x (fin_fgh x (fin_fgh x y)) ltac:(lia) ltac:(lia)).
  pose proof (it_mono _ (steep_f x) 3 y y ltac:(lia) ltac:(lia)) as T.
  rewrite !its,it0 in T.
  pose proof (f_index (S x) y y ltac:(lia) ltac:(lia)) as V.
  rewrite f_iter in V. lia.
Qed.
Lemma room_iter : forall n x y, 2<=x -> x<y ->
    3*Nat.iter (S n) omega x < Nat.iter (S n) omega y.
Proof.
  induction n;intros x y X Y.
  - rewrite !its,!it0. apply room;assumption.
  - pose proof (IHn x y X Y). pose proof (it_up _ omega_steep (S n) x X).
    rewrite (its omega (S n) x),(its omega (S n) y). apply room;lia.
Qed.
Lemma room_fgh : 3*ceiling172<F_omega_plus_one 173.
Proof.
  unfold F_omega_plus_one,ceiling172. rewrite (itr omega 172).
  apply room_iter;[pose proof (steep_f 20 100 ltac:(lia));lia|].
  change (fin_fgh 20 100 < fin_fgh 173 173).
  pose proof (strict_f 20 100 173 ltac:(lia) ltac:(lia)).
  pose proof (f_index 20 173 173 ltac:(lia) ltac:(lia)). lia.
Qed.
Lemma arrow_step : forall x y, 2<=x -> x<y -> 3*omega x<Graham.A y 3.
Proof.
  intros [|x] y X Y;[lia|].
  pose proof (Graham.arrows_lower (S x) (S x) X).
  pose proof (Graham.arrow_rises (S x) (S (2*S x)) (Graham.A (S x) 3)
    ltac:(pose proof (Graham.A3_lower (S x));lia)) as K.
  pose proof (Graham.rank_rises (S (S x)) y Y) as H1. rewrite (Graham.A3 (S x)) in H1.
  assert (J:3*Graham.A (S x) (2*S x)<=Graham.A (S x) (S (2*S x))).
  { rewrite (Graham.power x (2*S x)),(Graham.power x (S (2*S x))),(its _ (2*S x)). apply Graham.triple. }
  unfold omega. pose proof (steep_f (S x) (S x) X). lia.
Qed.
Lemma room_graham : 3*ceiling172<Graham.g 174.
Proof.
  unfold ceiling172. rewrite its,Graham.next. apply arrow_step.
  - pose proof (steep_f 20 100 ltac:(lia)).
    pose proof (it_up _ omega_steep 171 (fin_fgh 20 100) ltac:(lia)). lia.
  - exact (Graham.ceilings 171).
Qed.

Local Opaque F_omega_plus_one anchor_bound ceiling172.
Theorem detour_result : exists t s u,
    run_Z champion t s /\ run_Z detour u s /\
    F_omega_plus_one 172 < s /\ s < t /\ t < u /\ u < F_omega_plus_one 173 /\
    21*t + 2*s + 15 <= 19*u /\ u <= 3*t /\
    Graham.g 173 < s /\ u < Graham.g 174 /\
    (Z.of_nat s mod 1000000000000=297662721693)%Z.
Proof.
  destruct detour_link as (t & s & u & P & Q & H & J).
  destruct measured as [n [v [R [L [G [U [_ V]]]]]]].
  destruct (G12.GEndpoint.run_Z_unique _ _ _ _ _ R P) as [-> ->].
  pose proof lower172. pose proof extra_level. pose proof room_fgh. pose proof room_graham.
  exists t,s,u. split;[exact P|]. split;[exact Q|].
  repeat split; first [exact (Digits.final_digits s V)|lia].
Qed.
