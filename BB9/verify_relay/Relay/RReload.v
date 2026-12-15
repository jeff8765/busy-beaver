(** At a single remaining cap the next fold builds a new bare row,
    one P per return. A bare row spends just one P on its first fold,
    then two at a time. An odd reload therefore suffices. *)
From Relay Require Export RCount RTerminal.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque f Nat.iter big evalR omega.

Lemma bare_start : forall k d z a b, 4<=d ->
    floor_at (bank (S (S k)) []) (d+1) z a b ->
    exists r, position (S k) r /\ prev r=d /\
      4*width r+2*bitn (flag r)=4*(d+1)+height z a b+2*bitn z.
Proof.
  intros k d z a b D [t [R L]].
  destruct (fronts _ _ _ _ _ _ R) as [A B0].
  pose proof (bare _ _ _ _ _ R) as J.
  assert (E:length (t++[4])=d) by (rewrite length_app;cbn [length];lia).
  pose proof (spend _ _ _ _ (t++[4]) A B0 ltac:(rewrite E;lia) J) as U.
  rewrite E in U. pose proof (height_good z a b A B0) as H.
  destruct (rest _ _ _ _ H U) as [w [q [u [v [T [M F0]]]]]].
  exists (Row d w q u v). split;[|split;[reflexivity|exact F0]].
  unfold position. cbn [prev width front next flag]. split;[exact D|].
  split;[|split;assumption]. pose proof (bit_bounds q). destruct H. lia.
Qed.
Lemma odd_bank : forall p z v d x, length v=d+1 -> x+2<=d ->
    2<=x -> 4*x+3<=p -> (exists q, p=2*q+1) ->
    path (bank p []) 0 z v -> champion_above (diagonal x).
Proof.
  intros p z v d x L W X H [q P0] R.
  destruct v as [|a [|b t]]; try (cbn [length] in L;lia).
  replace p with (S (S (1+2*(q-1)))) in R by lia.
  assert (J:floor_at (bank (S (S (1+2*(q-1)))) []) (d+1) z a b).
  { exists t. split;[exact R|cbn [length] in L;lia]. }
  destruct (bare_start _ d _ _ _ ltac:(lia) J) as [m [M [D _]]].
  replace (S (1+2*(q-1))) with (2+2*(q-1)) in M by lia.
  destruct (countdown x (q-1) 2 m x ltac:(lia) ltac:(lia) X ltac:(lia) M)
    as [r [T [K _]]].
  unfold diagonal. apply (final_bound _ r T); [pose proof (it_up _ omega_steep x x X);lia|exact K].
Qed.

Lemma make_bank : forall i n d v, length v=d+1 -> path (bank i []) (2*n) false v ->
    exists z u e, path (bank (i+n) []) 0 z u /\ length u=e+1 /\ d<=e.
Proof.
  intros i n d v L R. destruct (growing_sweep _ _ _ R) as [z [t [J U]]].
  exists z,(v++t),(d+length t). split;[exact J|]. rewrite length_app. lia.
Qed.

Theorem finish_odd : forall m x, 2<=x -> x+2<=prev m ->
    position 1 m -> predict 0 m -> champion_above (diagonal x).
Proof.
  intros [d D z a b] x X W P0 T.
  destruct (terminal_prediction _ T) as [i I].
  destruct P0 as [A [B0 [[t [R L]] U]]].
  cbn [prev width flag front next] in *.
  destruct (source_growth _ _ _ x U X W) as [V V0].
  pose proof (omega_steep _ X) as O.
  destruct U as [_ [_ [r [s [E F0]]]]].
  destruct (fronts _ _ _ _ _ _ R) as [G G0].
  assert (H:good 4 a) by (split;[exact (proj1 G)|lia]).
  pose proof (capped _ _ _ _ _ (proj2 H) R) as J.
  assert (M:length (t++[4;4])=D) by (rewrite length_app;exact L).
  destruct z.
  - pose proof (reload_zero _ _ _ (good_m2 _ _ H) G0 J) as K.
    rewrite M in K. pose proof (proj1 (good_m2 _ _ G0)) as HH.
    apply Nat.even_spec in HH. destruct HH as [n N]. rewrite N in K.
    assert (Q:length (Nat.iter (a-2+3) (f D) ((t++[4;4])++[4]))=D+1).
    { replace (a-2+3) with (S (a-2+2)) by lia. rewrite its. apply f_length. }
    destruct (make_bank _ _ _ _ Q K) as [w [v [e [Y0 [Y1 Y2]]]]].
    refine (odd_bank _ _ _ _ x Y1 ltac:(lia) X _ _ Y0);[lia|].
    exists (n/2). pose proof (Nat.div_mod n 2 ltac:(lia)).
    pose proof (Nat.mod_upper_bound n 2 ltac:(lia)). lia.
  - pose proof (reload_pos _ _ _ (good_m2 _ _ H) J) as K.
    rewrite M in K. pose proof (proj1 (good_m2 _ _ H)) as HH.
    apply Nat.even_spec in HH. destruct HH as [n N]. rewrite N in K.
    destruct (make_bank _ _ _ _ (f_length _ _) K) as [w [v [e [Y0 [Y1 Y2]]]]].
    refine (odd_bank _ _ _ _ x Y1 ltac:(lia) X _ _ Y0);[lia|].
    exists (n/2). pose proof (Nat.div_mod n 2 ltac:(lia)).
    pose proof (Nat.mod_upper_bound n 2 ltac:(lia)). lia.
Qed.
