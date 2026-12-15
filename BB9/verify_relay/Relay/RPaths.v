(** Capped and bare prefixes meet at the same three-bit word 100.
    Moving a single X across the cut handles the turns which first
    return in state G. *)
From Relay Require Export RTurns RPower.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque f Nat.iter evalR.

Lemma shift : forall l h z v, path l h z v -> 0<h -> path (l++X) (h-1) z v.
Proof.
  intros l h z v [V R] H. split;[exact V|].
  rewrite pl_cat. change X with (xr 1). rewrite DD_shift.
  replace (h-1+1) with h by lia. exact R.
Qed.
Lemma first_pair : forall l m r a z v, good 2 a -> path l a z v ->
    Turn l (m++xr 3) -> Turn (m++X) (r++xr 2) ->
    path r a z (v++[4]).
Proof.
  intros l m r a z v [E H] R T U.
  pose proof (path_even _ _ _ _ _ _ R ltac:(lia) E T) as J.
  pose proof (shift _ _ _ _ J ltac:(lia)) as K.
  replace (a-2+3-1) with a in K by lia.
  pose proof (path_even _ _ _ _ _ _ K ltac:(lia) E U) as V.
  replace (a-2+2) with a in V by lia. destruct z;exact V.
Qed.
Lemma next_pair : forall l m r a z v, good 4 a -> path l a z v ->
    Turn l (m++xr 1) -> Turn (m++X) (r++xr 2) ->
    path r (a-2) z (v++[4]).
Proof.
  intros l m r a z v [E H] R T U.
  pose proof (path_even _ _ _ _ _ _ R ltac:(lia) E T) as J.
  pose proof (shift _ _ _ _ J ltac:(lia)) as K.
  replace (a-2+1-1) with (a-2) in K by lia.
  assert (E2:Nat.even (a-2)=true) by (apply even_minus;split;[exact E|lia]).
  pose proof (path_even _ _ _ _ _ _ K ltac:(lia) E2 U) as V.
  replace (a-2-2+2) with (a-2) in V by lia. destruct z;exact V.
Qed.
Lemma fronts : forall l h z a b t, path l h z (a::b::t) ->
    good 2 a /\ good 4 b.
Proof. intros l h z a b t [[A J] R]. inversion J. split;assumption. Qed.
Lemma bare : forall k z a b t, path (bank (S k) []) 0 z (a::b::t) ->
    path (bank (S k) joint) a z (b::(t++[4])).
Proof.
  intros k z a b t R.
  exact (first_pair _ _ _ _ _ _ (proj1 (fronts _ _ _ _ _ _ R))
    (path_fold _ _ _ _ R ltac:(discriminate)) (bare_turn k) (to_joint _)).
Qed.
Lemma capped : forall k z a b t, 4<=a -> path (cap (S k)) 0 z (a::b::t) ->
    path (bank k joint) (a-2) z (b::(t++[4;4])).
Proof.
  intros k z a b t H R. pose proof (proj1 (fronts _ _ _ _ _ _ R)) as A0.
  pose proof (first_pair _ _ _ _ _ _ A0 (path_fold _ _ _ _ R ltac:(discriminate))
    (cap_open k) (cap_lower k)) as J.
  assert (A4:good 4 a) by (split;[exact (proj1 A0)|assumption]).
  pose proof (next_pair _ _ _ _ _ _ A4 J (cap_spend k) (to_joint _)) as K.
  rewrite <-app_assoc in K. exact K.
Qed.

Lemma pos : forall j l m h v,
    path l h false v -> length v=j+1 -> Nat.odd h=true -> Turn l (m++xr 1) ->
    path m h false (f j v).
Proof.
  intros j l m h v R L H T. pose proof (path_pos _ _ _ _ _ R H T) as K.
  unfold vlevel in K. rewrite L,Nat.add_sub in K.
  replace (h-1+1) with h in K by (apply Nat.odd_spec in H;destruct H;lia). exact K.
Qed.
Lemma pos_shift : forall j l m h v,
    path l h false v -> length v=j+1 -> good 2 h -> Turn (l++X) (m++xr 2) ->
    path m h false (f j v).
Proof.
  intros j l m h v R L H T. pose proof (proj2 H) as A.
  pose proof (shift _ _ _ _ R ltac:(lia)) as J.
  pose proof (path_pos _ _ _ _ _ J (odd_of_even _ H) T) as K.
  unfold vlevel in K. rewrite L,Nat.add_sub in K.
  replace (h-1-1+2) with h in K by lia. exact K.
Qed.
Lemma zero_shift : forall l m h a v, path l h true (a::v) -> good 2 h ->
    Turn (l++X) (m++xr 2) ->
    path ((m++xr 2)++Y) (a-1) false (Nat.iter h (f (length v)) (v++[4])).
Proof.
  intros l m h a v R H T. pose proof (proj2 H) as A.
  pose proof (shift _ _ _ _ R ltac:(lia)) as J.
  pose proof (path_zero _ _ _ _ _ J (odd_of_even _ H) T) as K.
  replace (h-1+1) with h in K by lia. exact K.
Qed.
Lemma joint_pos : forall k h b t, good 2 h ->
    path (bank (S k) joint) h false (b::t) ->
    path (cap k) h false (f (length t) (f (length t) (b::t))).
Proof.
  intros k h b t H R.
  pose proof (pos_shift (length t) _ _ _ _ R ltac:(cbn [length];lia) H (branch k)) as J.
  exact (pos_shift _ _ _ _ _ J (f_length _ _) H (last_dot k)).
Qed.
Lemma joint_zero : forall k h b t, good 2 h -> good 4 b ->
    path (bank (S k) joint) h true (b::t) ->
    path (cap k) (b-2) true (Nat.iter (h+3) (f (length t)) (t++[4])).
Proof.
  intros k h b t H B0 R. pose proof (proj2 B0) as B4.
  pose proof (zero_shift _ _ _ _ _ R H (branch k)) as J.
  assert (L:length (Nat.iter h (f (length t)) (t++[4]))=length t+1).
  { destruct h; [destruct H;lia|]. rewrite its. apply f_length. }
  pose proof (odd_of_even _ (good_weaken 2 4 b ltac:(lia) B0)) as O.
  pose proof (pos _ _ _ _ _ J L O (upper k)) as U.
  pose proof (pos _ _ _ _ _ U (f_length _ _) O (middle k)) as M.
  pose proof (pos _ _ _ _ _ M (f_length _ _) O (lower k)) as N.
  pose proof (shift _ _ _ _ N ltac:(lia)) as J0.
  replace (b-1-1) with (b-2) in J0 by lia.
  pose proof (path_even _ _ _ _ _ _ J0 ltac:(lia) (proj1 (good_m2 _ _ B0)) (last_dot k)) as K.
  replace (b-2-2+2) with (b-2) in K by lia.
  replace (h+3) with (S (S (S h))) by lia. rewrite !its. exact K.
Qed.

Lemma reload_pos : forall h b t, good 2 h ->
    path (bank 0 joint) h false (b::t) ->
    path (bank 0 []) h false (f (length t) (b::t)).
Proof.
  intros h b t H R. exact (pos_shift (length t) _ _ _ _ R ltac:(cbn [length];lia) H reload_turn).
Qed.
Lemma reload_zero : forall h b t, good 2 h -> good 4 b ->
    path (bank 0 joint) h true (b::t) ->
    path (bank 1 []) (b-2) false (Nat.iter (h+3) (f (length t)) (t++[4])).
Proof.
  intros h b t H B0 R.
  pose proof (zero_shift _ _ _ _ _ R H reload_turn) as J.
  assert (L:length (Nat.iter h (f (length t)) (t++[4]))=length t+1).
  { destruct h; [destruct H;lia|]. rewrite its. apply f_length. }
  pose proof (odd_of_even _ (good_weaken 2 4 b ltac:(lia) B0)) as O.
  pose proof (pos _ _ _ _ _ J L O restart1) as U.
  pose proof (pos _ _ _ _ _ U (f_length _ _) O trim1) as M.
  pose proof (path_pos _ _ _ _ _ M O (increment 0)) as K.
  unfold vlevel in K. rewrite f_length,Nat.add_sub in K.
  replace (b-1-1+0) with (b-2) in K by lia.
  replace (h+3) with (S (S (S h))) by lia. rewrite !its. exact K.
Qed.
