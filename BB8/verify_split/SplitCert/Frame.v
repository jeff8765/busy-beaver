(** The first d+1 entries are inherited. Appended padding need not be large. *)
From SplitCert Require Export Budget.
From G12 Require Export GAdmissible.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition front (d r:nat) (v:list nat) :=
  d+1<=length v /\ margin r<=hd 0 v /\ above (margin (r+2)+2) (firstn d (tl v)).
Record frame (H:history) (k r e d:nat) (v:list nat) : Prop := {
  fbudget : budget H k r e;
  flower : front d r v;
  fupper : below (top k r) v;
  fvalid : valid v
}.
Arguments fbudget {H k r e d v} _.
Arguments flower {H k r e d v} _.
Arguments fupper {H k r e d v} _.
Arguments fvalid {H k r e d v} _.

Lemma healthy_top : forall H k r e, budget H k r e -> 12<=top k r.
Proof.
 intros H k r e B. pose proof (bsize B). pose proof (blevel B).
 pose proof (top_lb k r ltac:(lia));lia.
Qed.
Lemma front_cut : forall d c r v, c<=d -> front d r v -> front c r v.
Proof.
 intros d c r v D [L [F T]]. split;[lia|]. split;[exact F|].
 replace (firstn c (tl v)) with (firstn c (firstn d (tl v))) by (rewrite firstn_firstn,Nat.min_l;[reflexivity|lia]).
 unfold above in *. clear -T. revert c. induction T;intros [|c];constructor;auto.
Qed.
Lemma front_push : forall d r v, front d r v -> front d r (v++[4]).
Proof.
 intros d r [|a t] [L [F T]];[cbn in L;lia|].
 split;[rewrite length_app;lia|]. split;[exact F|]. cbn [app tl] in *.
 cbn [length] in L. rewrite firstn_app. replace (d-length t) with 0 by lia.
 rewrite firstn_O, app_nil_r. exact T.
Qed.
Lemma front_pop : forall d r a v, front (S d) r (a::v) -> front d r v.
Proof.
 intros d r a [|b v] [L [F T]];cbn [tl length hd firstn] in *; [lia|].
 inversion T;subst. unfold front. cbn [hd tl length]. split;[lia|]. split;[unfold margin in *;lia|assumption].
Qed.
Lemma front_second : forall d r v, 1<=d -> front d r v -> margin (r+2)+2<=hd 4 (tl v).
Proof.
 intros [|d] r [|a [|b v]] D [L [F T]];cbn [tl hd length firstn] in *;try lia.
 inversion T;assumption.
Qed.
Lemma frame_trim : forall H k r e d c v, frame H k r e d v -> c<=d -> frame H k r e c v.
Proof.
 intros H k r e d c v [B L U V] D. constructor;auto. exact (front_cut d c _ _ D L).
Qed.
Lemma frame_push : forall H k r e d v, frame H k r e d v -> frame H k r e d (v++[4]).
Proof.
 intros H k r e d v [B L U V]. pose proof (healthy_top _ _ _ _ B).
 constructor; [exact B|apply front_push;exact L| |].
 - unfold below. apply Forall_app. split;[exact U|constructor;[lia|constructor]].
 - destruct v;[contradiction|]. destruct V as [F R].
   split;[exact F|]. apply Forall_app. split;[assumption|constructor;[exact good4|constructor]].
Qed.
Lemma frame_pop : forall H k r e d a v, frame H k r e (S d) (a::v) -> frame H k r e d v.
Proof.
 intros H k r e d a v [B L U V]. pose proof (front_pop _ _ _ _ L) as D.
 constructor; [exact B|exact D|exact (below_tl _ _ U)|].
 destruct v as [|b t];[destruct D as [G _];cbn in G;lia|].
 destruct V as [_ T]; inversion T;subst. split;[apply (good_weaken 2 4);[lia|assumption]|assumption].
Qed.
Lemma frame_lift : forall H k r e d v j i,
 frame H k r e d v -> k<=j -> budget H j r i -> frame H j r i d v.
Proof.
 intros H k r e d v j i [B L U V] K A. constructor;auto.
 eapply below_cut;[|exact U]. apply top_up;pose proof (blevel B);lia.
Qed.
Definition second (v:list nat) := hd 0 (tl v).
Lemma second_cap : forall v m, below m v -> second v<=m.
Proof. intros [|x [|y v]] m T;[apply Nat.le_0_l|apply Nat.le_0_l|].
 inversion T;subst. unfold second. cbn. match goal with t:Forall _ (_::_) |- _ => inversion t;assumption end.
Qed.
Lemma f_floor : forall j r d v, 4<=j -> 1<=d -> valid v -> front d r v ->
 above (big j (margin r)+2) (tl (f j v)).
Proof.
 intros j r d v J D V [L [F T]]. eapply above_cut;[|exact (big_tail j ltac:(lia) v (valid_ok2 _ V))].
 apply Nat.add_le_mono_r. rewrite head4_same by lia.
 apply big_inc;pose proof (margin_lb r);lia.
Qed.
Lemma front_f : forall j r d v, 4<=j -> 1<=d -> valid v -> front d r v ->
 front 3 (r+2) (f j v).
Proof.
 intros j r d v J D V F.
 split;[rewrite f_length;lia|]. split.
 - rewrite first_f by lia. pose proof (front_second _ _ _ D F). lia.
 - pose proof (f_floor j r d v J D V F) as T.
   assert (B:margin (r+2+2)<=big j (margin r)).
   { pose proof (big_grows j ltac:(lia) (margin r) ltac:(pose proof (margin_lb r);lia)).
     unfold margin in *. lia. }
   eapply above_cut;[apply Nat.add_le_mono_r;exact B|].
   unfold above in *. clear -T. generalize 3. induction T;intros [|n];constructor;auto.
Qed.
Lemma f_second : forall j r d v, 4<=j -> 1<=d -> valid v -> front d r v ->
 big j (margin r)+2<=second (f j v).
Proof.
 intros j r d v J D V T. apply above_hd;[|exact (f_floor _ _ _ _ J D V T)].
 intro Z. pose proof (f_length j v). destruct (f j v);cbn [tl length] in *;[lia|].
 subst. cbn in H. lia.
Qed.
Lemma frame_f : forall H k r e d v,
 frame H k r e d v -> 1<=d ->
 frame (record_tail H e (second (f k v))) k (r+2) e 3 (f k v).
Proof.
 intros H k r e d v [B L U V] D. pose proof (blevel B) as K.
 assert (A:below (top k (r+2)) (f k v)).
 { replace (r+2) with (S (S r)) by lia. rewrite !top_s.
   apply ceiling_double;[lia|apply cap;lia|exact (healthy_top _ _ _ _ B)|exact U]. }
 constructor;[|apply front_f with d;assumption|exact A|apply f_valid;exact V].
 apply budget_record; [exact B|exact (f_second _ _ _ _ K D V L)|apply second_cap;exact A].
Qed.
