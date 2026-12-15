(** Bounds for all earlier exponents, including intervening transfer calls.
    r counts two units per f call. It may be increased at a large reset. *)
From GCert Require Export Cap Fgh.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition depth := 2560.
Lemma depth_bounds : 16<=depth /\ depth<=2560.
Proof. unfold depth; split;lia. Qed.
Lemma depth_value : depth=2560.
Proof. reflexivity. Qed.
Global Opaque depth.
Definition margin r := 16*r + 8*depth + 128.
Definition gap x := 2^depth * (x+1).
Definition top j r := Nat.iter r (big j) 6.
Lemma margin_lb : forall r, 128<=margin r.
Proof. unfold margin. intros. lia. Qed.
Lemma margin_up : forall r s, r<=s -> margin r<=margin s.
Proof. unfold margin. intros. lia. Qed.
Lemma gap_inc : forall x y, x<=y -> gap x<=gap y.
Proof. intros. unfold gap. apply Nat.mul_le_mono_l. lia. Qed.
Lemma gap_large : forall x, 64*(x+1)<=gap x.
Proof.
 intros. unfold gap. apply Nat.mul_le_mono_r.
 change (2^6 <= 2^depth). apply Nat.pow_le_mono_r; [lia|pose proof depth_bounds;lia].
Qed.


Lemma top_lb : forall j r, 1<=j -> 6+150*r<=top j r.
Proof. intros. exact (it6 _ (big_grows j H) r). Qed.
Lemma top_s : forall j r, top j (S r)=big j (top j r).
Proof. reflexivity. Qed.
Lemma top_up : forall j k r s, 1<=j -> j<=k -> r<=s -> top j r<=top k s.
Proof.
 intros j k r s J K R.
 assert (C:top j r<=top k r).
 { clear s R. induction r;[apply Nat.le_refl|]. rewrite !top_s.
   pose proof (top_lb _ r J). eapply Nat.le_trans.
   - apply (big_level j k);lia.
   - apply big_inc;lia. }
 eapply Nat.le_trans;[exact C|]. unfold top.
 apply iter_both; [apply big_grows |apply big_inc| | | ]; lia.
Qed.
Lemma gap_top : forall j r s, 1<=j -> r+depth+2<=s ->
  gap (top j r)+2<=top j s.
Proof.
 intros j r s J S0. eapply Nat.le_trans; [|apply (top_up j j (S depth+r) s J ltac:(lia) ltac:(lia))].
 change (gap (top j r)+2<=Nat.iter (S depth+r) (big j) 6).
 rewrite itplus. fold (top j r).
 pose proof (top_lb _ r J).
 pose proof (iter_double _ (big_grows j J) (S depth) (top j r) ltac:(lia)).
 rewrite Nat.pow_succ_r' in H0.
 pose proof (Nat.pow_nonzero 2 depth ltac:(lia)).
 unfold gap. nia.
Qed.
Global Opaque gap.
Lemma up_gap : forall j k r, 1<=j -> j<k ->
 gap (top j r)<=big k (margin r).
Proof.
 intros j k r J K. pose proof (margin_lb r).
 eapply Nat.le_trans;[|exact (big_level (S j) k (margin r) ltac:(lia) K ltac:(lia))].
 rewrite bigS by lia.
 pose proof (half (margin r)).
 pose proof (gap_top j r (margin r/2) J ltac:(unfold margin in *;lia)).
 fold (top j (margin r/2)). lia.
Qed.
Lemma up_floor : forall j k r s, 1<=j -> j<=k -> r<=s ->
 big j (margin r)<=big k (margin s).
Proof.
 intros. pose proof (margin_lb r). eapply Nat.le_trans;[apply (big_level j k);lia|].
 apply big_inc;try lia. apply margin_up;assumption.
Qed.

Definition history := nat->nat->Prop.
Definition sub (H K:history) := forall e x, H e x -> K e x.
Lemma sub_refl : forall H, sub H H.
Proof. intros H e x h. exact h. Qed.
Lemma sub_trans : forall H K L, sub H K -> sub K L -> sub H L.
Proof. unfold sub;auto. Qed.
Definition ordered (H:history) := forall i x j y, H i x -> H j y -> i<j -> gap x<=y.
Record budget (H:history) (j r e:nat) : Prop := {
  blevel : 4<=j;
  bsize : 1<=r;
  border : ordered H;
  brank : forall i x, H i x -> i<=e;
  btop : forall i x, H i x -> x<=top j r;
  bgap : forall i x, H i x -> i<e -> gap x<=big j (margin r)
}.
Arguments blevel {H j r e} _.
Arguments bsize {H j r e} _.
Arguments border {H j r e} _.
Arguments brank {H j r e} _ {i x} _.
Arguments btop {H j r e} _ {i x} _.
Arguments bgap {H j r e} _ {i x} _ _.
Lemma budget_enlarge : forall H j r e k s, budget H j r e -> j<=k -> r<=s ->
 budget H k s e.
Proof.
 intros H j r e k s B J R. pose proof (blevel B). constructor.
 - lia.
 - pose proof (bsize B);lia.
 - exact (border B).
 - intros i x X. exact (brank B X).
 - intros i x X. eapply Nat.le_trans;[exact (btop B X)|]. apply top_up;lia.
 - intros i x X T. eapply Nat.le_trans; [exact (bgap B X T)|]. apply up_floor;lia.
Qed.
Lemma budget_raise : forall H j r e k, budget H j r e -> j<k ->
 budget H k r (S e).
Proof.
 intros H j r e k B J. pose proof (blevel B). constructor.
 - lia.
 - exact (bsize B).
 - exact (border B).
 - intros i x X. pose proof (brank B X). lia.
 - intros i x X. eapply Nat.le_trans;[exact (btop B X)|]. apply top_up;lia.
 - intros i x X _. eapply Nat.le_trans;[apply gap_inc;exact (btop B X)|]. apply up_gap;lia.
Qed.
Definition record_tail (H:history) (e a:nat) : history :=
 fun i x => H i x \/ (i=e /\ (x=a \/ x=a-2)).
Lemma sub_record : forall H e a, sub H (record_tail H e a).
Proof. intros H e a i x X. left. assumption. Qed.
Lemma budget_record : forall H j r e a, budget H j r e ->
 big j (margin r)+2<=a -> a<=top j (r+2) ->
 budget (record_tail H e a) j (r+2) e.
Proof.
 intros H j r e a B A U. pose proof (budget_enlarge H _ _ _ j (r+2) B ltac:(lia) ltac:(lia)) as C.
 constructor;[apply (blevel B)|lia| | | |].
 - intros i x k y X Y T. destruct X as [X|[-> _]].
   + destruct Y as [Y|[-> [-> | ->]]].
     * exact (border B i x k y X Y T).
     * pose proof (bgap B X T);lia.
     * pose proof (bgap B X T);lia.
   + destruct Y as [Y|[-> _]]; [pose proof (brank B Y);lia|lia].
 - intros i x [X|[-> _]];[exact (brank B X)|lia].
 - intros i x [X|[_ [-> | ->]]];[exact (btop C X)|lia|lia].
 - intros i x [X|[-> _]] T;[exact (bgap C X T)|lia].
Qed.
