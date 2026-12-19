(** Every nonrecursive left turn has bounded symbolic fuel. The
    cost includes a charge for clearing the last XY even if there
    is no mark farther left. All other evaluator traversals after
    the turn use the zero-cost, backwards width invariant. *)
From UMeter Require Export Compute Debit.
From UReturn Require Export Word.
From Coq Require Import List.
Import ListNotations.
Set Default Goal Selector "!".
Open Scope nat_scope.
Lemma last_xy l k :
 compact_turns (match k with 0=>32|S _=>0 end)
 (pl l (xr (S k) ++ Y)) (pl (pl l (xr k)) (Y++X)).
Proof.
 destruct k as [|k].
 - intro r. apply xy.
 - apply compact_turn_SX,compact_marked_x. lia.
Qed.
Lemma consume j l k h v :
 Nat.odd h=true -> valid v -> length v=j+1 ->
 way 32 (DD (pl l (xr k++Y)) h false v)
   (DD (pl l Y) h false (Nat.iter k (f j) v)).
Proof.
 revert h v. induction k as [|k IH];intros h v H V L;[constructor|].
 pose proof (compact_positive_pass j _ _ _ _ _ H V L (last_xy l k)) as P.
 rewrite (pl_cat Y X) in P.
 change (pl (pl (pl l (xr k)) Y) X) with (pl (pl (pl l (xr k)) Y) (xr 1)) in P.
 rewrite DD_shift,<- (pl_cat (xr k) Y) in P.
 replace (h-1+1) with h in P by (destruct (odd_minus _ H);lia).
 rewrite Nat.iter_succ_r. destruct k as [|k].
 - exact P.
 - eapply prepend;[exact P|]. apply IH; [exact H|apply f_valid,V|apply f_length].
Qed.
Lemma zero_price b l m h a v :
 Nat.odd h=true -> valid (a::v) -> compact_turns b l m ->
 way (b+32) (DD l h true (a::v))
   (DD (pl m Y) (a-1) false (Nat.iter (h+1) (f (length v)) (v++[4]))).
Proof.
 intros H [A0 V] T. eapply join.
 - apply compact_odd_interior; [exact H|exact A0| |exact T].
   split;[exact (good_forall 2 4 _ ltac:(lia) V)|intros _;reflexivity].
 - cbn [incV negb]. apply consume.
   + apply odd_of_even,A0.
   + apply valid_pad,V.
   + rewrite length_app. reflexivity.
Qed.
Local Opaque per sweepBound evalR f.
Definition action_fee s := sweepBound*per s+32.
Lemma price_seek s fuel v out c k w :
 within s v -> seek_count fuel mode140 c=Some (k,w) ->
 way (fuel*per s) (readCursor v out c) (pl blank (render v w) {{F}}> out).
Proof.
 revert c k w. induction fuel as [|n IH]; intros c k w V H; [discriminate|].
 cbn [seek_count] in H. destruct (exitWord c) as [a|] eqn:L.
 - injection H as <- <-. rewrite (exit_ok v out _ _ L). constructor.
 - rewrite Nat.mul_succ_l,Nat.add_comm. destruct (cross c) as [d|] eqn:U.
   + eapply join;[apply cross_price; eassumption|eapply IH;eassumption].
   + destruct (on_gate mode140 c) as [d|] eqn:J; [|discriminate].
     destruct (seek_count n mode140 d) as [[j t]|] eqn:E0; [|discriminate].
     injection H as <- <-. eapply join.
     * eapply way_more;[|apply per_large]. apply single_hop,hop_gate,gate_ok,J.
     * eapply IH;eassumption.
Qed.
Definition turn s x y :=
 compact_turns (sweepBound*per s) (pl blank x) (pl blank y).
Lemma price_sweep s v x k y : within s v ->
 sweep_count mode140 x=Some (k,y) -> turn s (render v x) (render v y).
Proof.
 intros V H out. unfold sweep_count in H.
 pose proof (price_seek _ _ _ out _ _ _ V H) as J.
 cbn [readCursor rightStack tq] in J. rewrite left_render in J.
 unfold rev' in J. rewrite <-rev_alt,rev_involutive in J. exact J.
Qed.
Inductive action (s:nat) : op -> bits -> bits -> Prop :=
| a_ov : forall x y b, turn s x (y++xr b) -> action s (ov b) x y
| a_op : forall x y b, turn s x (y++xr b) -> action s (op1 b) x y
| a_oz : forall x y, turn s x y -> action s oz x (y++Y)
| a_ow : forall x, action s ow x (x++W).
Lemma single_price : forall s v a w k t, within s v -> single_word mode140 a w=Some (k,t) ->
    action s a (render v w) (render v t).
Proof.
  intros s v [n|n| |] w k t V H; cbn [single_word] in H.
  - destruct (sweep_count mode140 w) as [[i b]|] eqn:E0; [|discriminate].
    cbn [pop_count] in H. destruct (popX n b) as [r|] eqn:J; [|discriminate].
    injection H as <- <-. apply popX_ok in J. subst b.
    pose proof (price_sweep s v _ _ _ V E0) as U. rewrite w_render_more in U.
    constructor. exact U.
  - destruct (sweep_count mode140 w) as [[i b]|] eqn:E0; [|discriminate].
    cbn [pop_count] in H. destruct (popX n b) as [r|] eqn:J; [|discriminate].
    injection H as <- <-. apply popX_ok in J. subst b.
    pose proof (price_sweep s v _ _ _ V E0) as U. rewrite w_render_more in U.
    constructor. exact U.
  - destruct (sweep_count mode140 w) as [[i b]|] eqn:E0; [|discriminate].
    injection H as <- <-. rewrite w_render_cat.
    exact (a_oz s _ _ (price_sweep s v _ _ _ V E0)).
  - injection H as <- <-. rewrite w_render_cat. exact (a_ow s (render v w)).
Qed.

Lemma retry_price : forall s v a w k t, within s v -> retry mode140 a w=Some (k,t) ->
    action s a (render v w) (render v t).
Proof.
  intros s v a w k t V H. unfold retry in H.
  destruct (single_word mode140 a w) as [p|] eqn:E0.
  - inversion H;subst. eapply single_price;eassumption.
  - rewrite <- (center_ok v w). eapply single_price;eassumption.
Qed.
Theorem action_price : forall s a x y c d,
    action s a x y -> pulse_step a c d -> valid (vec c) ->
    valid (vec d) /\ way (action_fee s) (dd x c) (dd y d).
Proof.
  intros s a x y c d J U V. destruct U as
    [z a v H | b h z v H E0 | b h v H | h a v H];
    inversion J; subst; unfold dd; cbn [remH vec flag] in *.
  - destruct V as [K V]. split.
    + destruct v as [|u t]; [contradiction|].
      inversion V as [|u' t' L M]; subst.
      split; [exact (good_weaken 2 4 _ ltac:(lia) L)|exact M].
    + rewrite DD_cons by (intros T;contradiction). rewrite !pl_cat. constructor.
  - split.
    + destruct z; [apply valid_pad_any,V|exact V].
    + assert (K : good 2 h).
      { split; [exact E0|]. apply Nat.even_spec in E0. destruct E0 as [t J0]. lia. }
      eapply way_more;[|unfold action_fee;apply Nat.le_add_r].
      match goal with T:turn _ _ _ |- _ => unfold turn in T; rewrite pl_cat in T end.
      rewrite <- DD_shift. apply compact_even_pass; [exact K|apply valid_ready,V|assumption].
  - split;[apply f_valid,V|].
    eapply way_more;[|unfold action_fee;apply Nat.le_add_r].
    match goal with T:turn _ _ _ |- _ => unfold turn in T;rewrite pl_cat in T end.
    rewrite <- DD_shift. apply compact_positive_pass;[exact H|exact V| |assumption].
    unfold vlevel. destruct v; [contradiction|cbn [length];lia].
  - split.
    + apply (iter_invariant valid);[apply f_valid|apply valid_pad,V].
    + rewrite pl_cat. apply zero_price;assumption.
Qed.
Lemma walk_bill b s w k t v c d :
 within b v -> walk_count mode140 s w=Some (k,t) -> follows s c d -> valid (vec c) ->
 valid (vec d) /\ way (length s * action_fee b)
   (dd (render v w) c) (dd (render v t) d).
Proof.
 revert w k c. induction s as [|a u IH];intros w k c V H U Z0.
 - injection H as <- <-. inversion U;subst. split;[assumption|constructor].
 - cbn [walk_count] in H.
   destruct (retry mode140 a w) as [[i p]|] eqn:E0; [|discriminate].
   destruct (walk_count mode140 u p) as [[j r]|] eqn:E1; [|discriminate].
   injection H as <- <-. inversion U;subst.
   match goal with F0:pulse_step _ _ _, Y:follows _ _ _ |- _ =>
     destruct (action_price _ _ _ _ _ _ (retry_price b v _ _ _ _ V E0) F0 Z0) as [A0 B0];
     destruct (IH _ _ _ V E1 Y A0) as [A1 B1];
     split;[exact A1|cbn [length]; rewrite Nat.mul_succ_l,Nat.add_comm; eapply join; eassumption]
   end.
Qed.
Print Assumptions walk_bill.
