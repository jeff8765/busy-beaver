(** Connection between the tape and the parity calculation. The
    half-integer at a fold is encoded by twice the length plus one bit. *)
From Relay Require Export RSweep RPhases.
From Coq Require Import ZArith.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque f Nat.iter big evalR omega.

Record row := Row { prev : nat; width : nat; flag : bool; front : nat; next : nat }.
Definition position k m :=
    4<=prev m /\ prev m+1<=width m /\
    floor_at (cap k) (width m) (flag m) (front m) (next m) /\
    source (prev m) (front m) (next m).
Definition state m :=
    Point (Z.of_nat (width m+bitn (flag m)+1)) (Z.of_nat (prev m+2))
          (Z.of_nat (bitn (flag m))).
Definition predict n m := forecast n (state m).

Lemma match_turn : forall m r e, prev r=width m ->
    2*width r+bitn (flag r)+prev m+2 =
      2*(width m+bitn (flag m))+20*2^e ->
    state r=move (turn (state m)) (10*pulse e) 0.
Proof.
  intros m r e D E. pose proof (bit_bounds (flag r)).
  apply (f_equal Z.of_nat) in E.
  rewrite !Nat2Z.inj_add,!Nat2Z.inj_mul,Nat2Z.inj_pow in E.
  unfold state,move,turn,pulse. cbn [px py pz].
  rewrite !Nat2Z.inj_add. change (Z.of_nat 2) with 2%Z in *.
  change (Z.of_nat 20) with 20%Z in *.
  pose proof (Z.div_mod (Z.of_nat (prev m)+2) 2 ltac:(lia)).
  pose proof (Z.mod_pos_bound (Z.of_nat (prev m)+2) 2 ltac:(lia)).
  f_equal;lia.
Qed.
Lemma terminal_prediction : forall m, predict 0 m -> exists u, prev m=2*u+1.
Proof.
  intros m H. change ((Z.of_nat (prev m+2) mod 2)%Z = 1%Z) in H.
  pose proof (Z.div_mod (Z.of_nat (prev m+2)) 2 ltac:(lia)). exists (prev m/2).
  pose proof (Nat.div_mod (prev m) 2 ltac:(lia)).
  pose proof (Nat.div_mod (prev m+2) 2 ltac:(lia)).
  pose proof (Nat.mod_upper_bound (prev m) 2 ltac:(lia)). lia.
Qed.
Definition link m r :=
  prev r=width m /\
  (forall x, 2<=x -> x+2<=prev m -> omega x+2<=width r) /\
  (forall n, S n+2<=prev m -> predict (S n) m -> predict n r).
Lemma arithmetic : forall m r, 4<=prev m -> prev r=width m ->
    source (prev m) (front m) (next m) ->
    4*width r+2*bitn (flag r)=4*(width m+1)+
        height (flag m) (front m-2) (next m)+2*bitn (flag m) ->
    link m r.
Proof.
  intros m r A D U E.
  split;[exact D|]. split.
  - intros x X L. destruct (source_growth _ _ _ _ U X L) as [K T].
    pose proof (bit_bounds (flag r)). destruct (flag m);cbn [height bitn] in E;lia.
  - intros n N V.
    assert (W:exists e, S n<=e /\
       2*width r+bitn (flag r)+prev m+2=2*(width m+bitn (flag m))+20*2^e).
    { destruct U as [K [T [a [b [J L]]]]].
      assert (F:2<=Nat.max 2 (S n)) by lia.
      assert (G:Nat.max 2 (S n)+2<=prev m) by lia.
      pose proof (big_grows (prev m) ltac:(lia) 2 ltac:(lia)).
      destruct (flag m);cbn [height bitn] in E |- *.
      - exists b. pose proof (enough_bits _ _ b F G ltac:(lia)). lia.
      - exists a. pose proof (enough_bits _ _ a F G ltac:(lia)). lia. }
    destruct W as [e [J K]]. unfold predict. rewrite (match_turn _ _ _ D K).
    exact (advance _ _ _ J V).
Qed.

(** A regular round uses one capped fold and removes exactly two Ps.
    The last such fold enters cap zero before the next attempted turn. *)
Lemma use_cap : forall k m, position (S (S k)) m ->
    good 2 (height (flag m) (front m-2) (next m)) /\
    charged k (height (flag m) (front m-2) (next m)) (flag m) (width m).
Proof.
  intros k m [A [B0 [[t [R L]] [F0 _]]]].
  pose proof (big_grows (prev m) ltac:(lia) 2 ltac:(lia)).
  destruct (fronts _ _ _ _ _ _ R) as [J K].
  assert (U:good 4 (front m)) by (split;[exact (proj1 J)|lia]).
  split;[apply height_good;[exact (good_m2 _ _ U)|exact K]|].
  pose proof (capped _ _ _ _ _ (proj2 U) R) as T.
  assert (E:length (t++[4;4])=width m) by (rewrite length_app;exact L).
  pose proof (spend k _ (flag m) _ (t++[4;4]) (good_m2 _ _ U) K ltac:(rewrite E;lia) T) as W.
  rewrite E in W. exact W.
Qed.
Lemma regular : forall k m, 1<=k -> position (k+2) m ->
    exists r, position k r /\ link m r.
Proof.
  intros [|k] m K P0; [lia|].
  replace (S k+2) with (S (S (S k))) in P0 by lia.
  destruct (use_cap _ _ P0) as [H U].
  destruct (rest _ _ _ _ H U) as [D [w [a [b [R [V E]]]]]].
  destruct P0 as [A [B0 [_ C0]]].
  exists (Row (width m) D w a b). split.
  - unfold position. cbn [prev width flag front next].
    split;[lia|]. split;[|split;assumption]. pose proof (bit_bounds w).
    destruct H. lia.
  - apply arithmetic;[exact A|reflexivity|exact C0|exact E].
Qed.
