(** The blank-tape prefix produces two bare blocks. Their first fold
    leaves a single cap. Keep only the three powers which will matter
    for parity at the far end of the first countdown. *)
From Relay Require Export RLink.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque f Nat.iter big evalR omega.

Definition initial := evalR 4 (repeat 4 8) 12.
Lemma initial_path : path startBits 3 false initial.
Proof.
  assert (V:valid (repeat 4 8)) by repeat constructor.
  split;[exact (evalR_valid _ _ _ V good12)|].
  eapply evstep_trans;[exact blank_to_T|].
  exact (eval_all 4 (pl blank startBits) 4 (repeat 4 8) 12 ltac:(lia) (valid_input _ V) good12).
Qed.
Lemma two_blocks : path (bank 2 []) 0 true (Nat.iter 4 (f 4) initial).
Proof.
  pose proof (pos 4 _ _ _ _ initial_path (evalR_length _ _ _) eq_refl trim3) as J.
  pose proof (pos 4 _ _ _ _ J (f_length _ _) eq_refl trim2) as K.
  pose proof (pos 4 _ _ _ _ K (f_length _ _) eq_refl trim1) as L.
  pose proof (path_pos _ _ _ _ _ L eq_refl (increment 0)) as M.
  unfold vlevel in M. rewrite f_length,Nat.add_sub in M.
  pose proof (path_even _ _ _ _ _ _ M ltac:(lia) eq_refl (increment 1)) as N.
  rewrite !its,it0. exact N.
Qed.
Lemma first_cap : exists a b v, 2<=a /\ (exists s, b+12=40*2^s /\ aligned_exp s) /\
    valid v /\ good 4 b /\
    path (cap 1) (b-2) true (Nat.iter (a+3) (f 4) v).
Proof.
  pose proof two_blocks as R.
  destruct (seed_shape 4 initial ltac:(lia) (proj1 initial_path))
     as (a & b & c & t & r & s & w & E & L & U & V & W0 & H & I & J).
  rewrite E in R. destruct (fronts _ _ _ _ _ _ R) as [A B0].
  pose proof (bare _ _ _ _ _ R) as K.
  pose proof (joint_zero _ _ _ _ A B0 K) as Q0.
  assert (D:length ((c::t)++[4])=4) by (rewrite length_app;cbn [length];lia).
  rewrite D in Q0. exists a,b,(((c::t)++[4])++[4]).
  split;[exact (proj2 A)|]. split;[exists s;split;assumption|].
  split; [exact (valid_pad _ (proj2 (proj1 K)))|]. split;assumption.
Qed.

Lemma before_reload : exists u v c t r s w,
    path (cap 1) 0 false (u::v::c::t) /\
    u+14=40*2^r /\ length t+1=10*2^s /\ c+10=40*2^w /\
    aligned_exp r /\ aligned_exp s /\ aligned_exp w.
Proof.
  destruct first_cap as (a & b & l & A & (s & S0 & S1) & L & B0 & J).
  destruct (seed_shape (a+3) l ltac:(lia) L)
    as (u & v & c & t & r & p & w & E & D & U & V & W0 & H & I & K).
  rewrite E in J. destruct (stationary_sweep _ _ _ _ (proj1 (good_m2 _ _ B0)) J)
    as [z [q [R N]]].
  assert (F0:z=false).
  { apply bit_inj. pose proof (bit_bounds z). pose proof (proj2 B0).
    cbn [bitn] in N |- *. lia. }
  subst z. cbn [bitn] in N. exists u, v, c, (t++q). exists r, s, w.
  split;[exact R|]. split;[exact U|]. split.
  - rewrite length_app. pose proof (proj2 B0). lia.
  - split;[exact W0|]. split;[exact H|]. split;assumption.
Qed.

Lemma exponent_size : forall r, aligned_exp r -> 256<=2^r /\ exists m, 2^r=256*m.
Proof.
  intros r [m ->]. split.
  - change (2^8<=2^(16*m+8)). apply Nat.pow_le_mono_r;lia.
  - exists (2^(16*m)). rewrite Nat.pow_add_r,Nat.mul_comm. reflexivity.
Qed.
Theorem first_bank : exists p d a b r s w,
    floor_at (bank p []) (d+1) false a b /\
    p+8=20*2^r /\ d+2=10*(2^r+2^s) /\ a+12=40*2^w /\
    aligned_exp r /\ aligned_exp s /\ aligned_exp w.
Proof.
  destruct before_reload as (u & v & c & t & r & s & w & R & U & L & C0 & I & J & K).
  pose proof (exponent_size _ I) as [H _].
  pose proof (exponent_size _ J) as [M _].
  pose proof (exponent_size _ K) as [N _].
  assert (G:good 4 u) by (split;[exact (proj1 (proj1 (proj1 R)))|lia]).
  pose proof (capped _ _ _ _ _ (proj2 G) R) as T.
  pose proof (reload_pos _ _ _ (good_m2 _ _ G) T) as Q0.
  set (j:=length ((c::t)++[4;4])) in *.
  assert (D:j=10*2^s+2) by (unfold j;rewrite length_app;cbn [length];lia).
  pose proof (first_f j (v::((c::t)++[4;4])) ltac:(lia)) as F0.
  pose proof (f_length j (v::((c::t)++[4;4]))) as F1.
  destruct (f j (v::((c::t)++[4;4]))) as [|a [|b y]]; try (cbn [length] in F1;lia).
  cbn [tl hd app] in F0. cbn [length] in F1.
  pose proof (proj1 (good_m2 _ _ G)) as E. apply Nat.even_spec in E.
  destruct E as [p P0]. rewrite P0 in Q0.
  destruct (growing_sweep _ _ _ Q0) as [z [l [W B0]]].
  assert (Z0:z=false).
  { apply bit_inj. pose proof (bit_bounds z). cbn [bitn]. lia. }
  subst z. cbn [bitn] in B0.
  exists p, (j+length l), a, b. exists r, s, w. split.
  - exists (y++l). split;[exact W|rewrite length_app;lia].
  - split;[lia|]. split;[lia|]. split;[lia|]. split;[exact I|]. split;assumption.
Qed.
