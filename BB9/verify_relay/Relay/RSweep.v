(** A sweep stops at height zero. The quantity 2*length v + bitn z
    increases by exactly one on each pair of Xs removed. This works
    at both a stationary cap and a growing row of bare P blocks. *)
From Relay Require Export RPaths.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque f Nat.iter big evalR omega.

Definition bitn (z:bool) := if z then 1 else 0.
Lemma bit_bounds : forall z, bitn z <= 1.
Proof. intros [];unfold bitn;lia. Qed.
Lemma bit_inj : forall z w, bitn z=bitn w -> z=w.
Proof. intros [] [] H;try discriminate;reflexivity. Qed.
Lemma settle : forall n (p:nat->bits), (forall i, Turn (p i) (p (S i)++xr 0)) ->
    forall k z v, path (p k) (2*n) z v ->
    exists w t, path (p (k+n)) 0 w (v++t) /\ 2*length t+bitn w=n+bitn z.
Proof.
  induction n as [|n IH];intros p U k z v R.
  - exists z, ([]:list nat). rewrite app_nil_r,Nat.add_0_r. split; [exact R|reflexivity].
  - assert (E:Nat.even (2*S n)=true) by (apply Nat.even_spec; exists (S n);reflexivity).
    pose proof (path_even _ _ _ _ _ _ R ltac:(lia) E (U k)) as J.
    replace (2*S n-2+0) with (2*n) in J by lia.
    destruct (IH p U (S k) _ _ J) as [w [t [K L]]].
    replace (k+S n) with (S k+n) by lia. destruct z.
    + exists w, (4::t). cbn [negb bitn] in L. split;[|cbn [length bitn];lia].
      cbn [app] in K |- *; rewrite <-app_assoc in K. exact K.
    + exists w,t. split;[exact K|cbn [negb bitn] in L |- *;lia].
Qed.
Lemma stationary_sweep : forall k h z v, Nat.even h=true ->
    path (cap (S k)) h z v ->
    exists w t, path (cap (S k)) 0 w (v++t) /\ 4*length t+2*bitn w=h+2*bitn z.
Proof.
  intros k h z v H R. apply Nat.even_spec in H. destruct H as [n ->].
  destruct (settle n (fun _=>cap (S k)) (fun _=>stationary k) 0 _ _ R)
    as [w [t [K L]]]. exists w,t. split;[exact K|lia].
Qed.
Lemma growing_sweep : forall n k v, path (bank k []) (2*n) false v ->
    exists w t, path (bank (k+n) []) 0 w (v++t) /\ 2*length t+bitn w=n.
Proof.
  intros n k v R.
  destruct (settle n (fun j=>bank j []) increment k _ _ R)
     as [w [t [K L]]]. exists w,t. split;[exact K|cbn [bitn] in L;lia].
Qed.

(** At a joint with at least one block left, either branch makes a
    vector from two or more calls at the same level. *)
Definition height (z:bool) h b := if z then b-2 else h.
Definition charged k h z d :=
  exists a b t, path (cap k) h z (a::b::t) /\ length t+1=d /\ source d a b.
Lemma spend : forall k h z b t, good 2 h -> good 4 b -> 1<=length t ->
    path (bank (S k) joint) h z (b::t) ->
    charged k (height z h b) z (length t).
Proof.
  intros k h z b t H B0 L R. destruct z.
  - pose proof (joint_zero k h b t H B0 R) as J.
    destruct (many_pow _ (h+3) _ L ltac:(lia) (valid_pad _ (proj2 (proj1 R))))
      as [a [c [u [E [F G]]]]]. rewrite E in J.
    exists a,c,u. split; [exact J|]. split;assumption.
  - pose proof (joint_pos k h b t H R) as J.
    destruct (twice_pow _ _ L (proj1 R)) as [a [c [u [E [F G]]]]]. rewrite E in J.
    exists a,c,u. split; [exact J|]. split;assumption.
Qed.
Lemma height_good : forall z h b, good 2 h -> good 4 b -> good 2 (height z h b).
Proof. intros [] h b H B0;[exact (good_m2 _ _ B0)|assumption]. Qed.

Definition floor_at l D z a b :=
    exists t, path l 0 z (a::b::t) /\ length t+2=D.
Lemma rest : forall k h d z, good 2 h -> charged (S k) h z d ->
    exists D w a b, floor_at (cap (S k)) D w a b /\ source d a b /\
      4*D+2*bitn w = 4*(d+1)+h+2*bitn z.
Proof.
  intros k h d z H [a [b [t [R [L U]]]]].
  destruct (stationary_sweep _ _ _ _ (proj1 H) R) as [w [u [K J]]].
  exists (length (t++u)+2),w,a,b. split;[exists (t++u);split;[exact K|reflexivity]|].
  split; [exact U|rewrite length_app;lia].
Qed.
