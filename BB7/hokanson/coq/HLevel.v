(** Totality, size and modular pattern of the vector update. *)
From H7 Require Export HVector.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition lower_ok k :=
  forall q w, q>=3 -> prep k (w @+ 3) ->
  let u:=lower (lev k) q w in
  let t:=lower (lev k) 1 (tl u) in
  prep k u /\ high (S (gain (S k) q)) u /\ pattern u /\
  prep k t /\ high (if k=?0 then 9 else 8) t.

Lemma low_single : forall q, Nat.iter q (lev 0) [3] = [7*2^q-4].
Proof.
  induction q;[reflexivity|]. rewrite iter_s,IHq,lev_0,Nat.pow_succ_r'.
  change ([2*(7*2^q-4)+4] = [7*(2*2^q)-4]).
  pose proof (Nat.pow_nonzero 2 q ltac:(lia)). f_equal. lia.
Qed.
Lemma low_val : forall q, lower (lev 0) q [] = [S (gain 1 q)].
Proof.
  intros. unfold lower. cbn [app]. rewrite low_single,gain_one.
  replace (S q) with (q+1) by lia.
  pose proof (Nat.pow_nonzero 2 (q+1) ltac:(lia)). f_equal. lia.
Qed.
Lemma low_mod : forall q, q>=3 -> (S (gain 1 q)) mod 8 = 4.
Proof.
  intros q L. rewrite gain_one. replace (q+1) with (3+(q-2)) by lia.
  rewrite Nat.pow_add_r. change (2^3) with 8.
  pose proof (Nat.pow_nonzero 2 (q-2) ltac:(lia)).
  replace (S (7*(8*2^(q-2))-5)) with (4+(7*2^(q-2)-1)*8) by lia.
  rewrite Nat.Div0.mod_add. reflexivity.
Qed.
Lemma lower_0 : lower_ok 0.
Proof.
  intros q w L [N H]. rewrite length_app in N. cbn in N.
  assert (w=[]) by (destruct w;[reflexivity|cbn in N;lia]). subst w.
  rewrite low_val. cbv zeta. cbn [tl].
  pose proof (gain_grows 1 ltac:(lia) q L).
  assert (J:lower (lev 0) 1 []=[24]) by (unfold lower;rewrite !iter_s,!lev_0;reflexivity).
  rewrite J. split.
  - split;[reflexivity|constructor;[lia|constructor]].
  - split;[constructor;[lia|constructor]|]. split.
    + split;[rewrite Nat.add_0_r;apply low_mod,L|exact I].
    + split;[split;[reflexivity|constructor;[lia|constructor]]|].
      change (high 9 [24]). constructor;[lia|constructor].
Qed.

Lemma pen_drop : forall k u m, k>=2 -> prep k u -> high m u -> m<=pen (tl u @+ 3).
Proof.
  intros k [|x [|y [|z us]]] m L [N _] H;cbn in N;try lia.
  apply ph in H as [_ H]. apply ph in H as [_ H]. apply ph in H as [H _]. exact H.
Qed.
Lemma lower_more : forall k, k>=1 -> Spec k -> lower_ok k.
Proof.
  intros k L I q w Qp P. cbv zeta.
  pose proof (valid_it k I (S q) _ P) as U.
  pose proof (upper_vector k L I q w Qp P) as H.
  set (u:=lower (lev k) q w) in *.
  split;[exact U|]. split;[exact H|]. split;[exact (lower_pattern k L I q w Qp P)|].
  pose proof (pdrop k _ U) as D. split;[apply (valid_it k I 2 _ D)|].
  rewrite (proj2 (Nat.eqb_neq k 0) ltac:(lia)). apply (two_high k L I _ D).
  destruct (Nat.eq_dec k 1) as [K|K]; [left;exact K|right].
  pose proof (gain_grows (S k) ltac:(lia) q Qp).
  eapply Nat.le_trans; [|exact (pen_drop k u _ ltac:(lia) U H)]. lia.
Qed.

Lemma spec_step : forall k, lower_ok k -> Spec (S k).
Proof.
  intros k K.
  assert (Z:forall v, prep (S k) v ->
      let y:=lev (S k) v in
      prep (S k) y /\ high 8 (tl y) /\ (S k=1 \/ 4<=pen v -> high 9 (tl y)) /\
      (4<=pen v -> high (S (gain (S k) (lastv v))) (tl y) /\
                    pattern (tl y) /\ lastv y=Nat.pred (pen v))).
  { intros [|q [|p w]] P;try (destruct P as [N _];discriminate).
    destruct (pstep k _ _ _ P) as [Qp [Pp A]].
    specialize (K q w Qp A).
    cbv zeta in K |- *. rewrite lev_s.
    set (u:=lower (lev k) q w) in *.
    destruct K as [B [C [D [E F]]]].
    pose proof (gain_grows (S k) ltac:(lia) q Qp).
    pose proof (prom _ _ _ B C).
    unfold result. change (pen (q::p::w)) with p.
    destruct (p=?3) eqn:J.
    - apply Nat.eqb_eq in J. subst p. split.
      + destruct E as [L N]. split;[cbn [length];lia|constructor;[lia|exact N]].
      + cbn [tl]. split;[eapply hweak;[exact F|destruct k;cbn;lia]|].
        split;[|intros;lia]. intros [T|T];[|lia]. assert (k=0) by lia. subst k. exact F.
    - apply Nat.eqb_neq in J. split.
      + destruct B as [L N]. split;[cbn [length];lia|constructor;[lia|exact N]].
      + cbn [tl]. split;[eapply hweak;[exact C|lia]|].
        split;[intros;eapply hweak;[exact C|lia]|]. intros.
        split;[exact C|]. split;[exact D|reflexivity]. }
  constructor;intros v H;specialize (Z v H);cbv zeta in Z;tauto.
Qed.

Lemma all_spec : forall k, k>=1 -> Spec k.
Proof.
  induction k;intros K;[lia|]. apply spec_step.
  destruct k;[apply lower_0|apply lower_more;[lia|apply IHk;lia]].
Qed.
Lemma all_lower : forall k, lower_ok k.
Proof. intros [|k];[apply lower_0|apply lower_more;[lia|apply all_spec;lia]]. Qed.
Lemma all_valid : forall k v, prep k v -> prep k (lev k v).
Proof.
  intros [|k] v H.
  - rewrite lev_0. split;[reflexivity|constructor;[lia|constructor]].
  - exact (valid _ (all_spec (S k) ltac:(lia)) v H).
Qed.
Lemma valid_n : forall k i v, prep k v -> prep k (Nat.iter i (lev k) v).
Proof. intros k i. induction i;intros;[assumption|rewrite iter_s;apply all_valid;auto]. Qed.
Lemma lev_pen : forall k v, k>=1 -> prep k v -> 8<=pen (lev k v).
Proof. intros. apply (pnext k H (all_spec k H));assumption. Qed.
Lemma lev_strong : forall k v, k>=1 -> prep k v -> 4<=pen v ->
     S (gain k (lastv v))<=pen (lev k v).
Proof.
  intros. eapply hhead;[exact H|apply all_valid;exact H0|].
  apply (long k (all_spec _ H));assumption.
Qed.
