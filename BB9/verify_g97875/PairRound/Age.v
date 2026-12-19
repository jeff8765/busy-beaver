(** Consecutive raw powers are separated by their depths.
    The estimate follows the third input column down one level before
    using the monotonicity of the descent. *)
From G12 Require Export GResidue GRegular.
From GCert Require Export Origin.
From PairFour Require Export Columns Stable.
From PairReturn Require Export Growth Pulses.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque Nat.iter f big pulse Nat.pow evalR.

Definition space (x:nat) := 2^depth * (x+1).
Definition base := margin 0.

Lemma space_mono x y : x<=y -> space x<=space y.
Proof. intro H. unfold space. apply Nat.mul_le_mono_l. lia. Qed.
Lemma space_lb x : 64*(x+1)<=space x.
Proof.
  unfold space. apply Nat.mul_le_mono_r.
  change (2^6<=2^depth). apply Nat.pow_le_mono_r;[lia|pose proof depth_bounds;lia].
Qed.
Lemma base_lb : 16*depth<=2*base /\ 128<=base.
Proof. unfold base,margin. lia. Qed.
Lemma base_le : base<=2^4096.
Proof.
  eapply Nat.le_trans with (2^15); [|apply Nat.pow_le_mono_r;lia].
  unfold base,margin. rewrite depth_value. apply Nat.leb_le. vm_compute. reflexivity.
Qed.
Lemma space_pulse x y : base<=x -> x<=2*y -> space x<=pulse y.
Proof.
  intros H L. pose proof base_lb.
  assert (Y:2*depth<=y) by lia.
  pose proof (Nat.pow_gt_lin_r 2 (y-depth) ltac:(lia)) as G.
  assert (A:1<=2^depth) by (pose proof (Nat.pow_nonzero 2 depth ltac:(lia));lia).
  unfold space. change (2^depth*(x+1)<=40*2^y-8). replace (2^y) with (2^depth*2^(y-depth)) by
      (rewrite <- Nat.pow_add_r;f_equal;lia).
  nia.
Qed.
Lemma depth_column j v : 3<=j -> ginput v -> big (j-1) (col3 v)<=K j v.
Proof.
  intros J V. unfold K. replace (j-2) with (S (j-3)) by lia.
  cbn [descend]. replace (j-3+2) with (j-1) by lia.
  eapply Nat.le_trans;[|apply descend_mono,valid_input,prior_valid,V].
  unfold prior. rewrite <- fpos by lia.
  destruct (proj1 V) as [E T]. apply Nat.even_spec in E. destruct E as [a E].
  replace (hd 4 v-1) with (2*(a-1)+1) by lia.
  apply odd_lower; [lia|apply ginput_tl,ginput_tl,V].
Qed.
Lemma depth_new x j v : 5<=j -> ginput v -> base<=x ->
  x<=2*col3 v -> space x<=K j v.
Proof.
  intros J V X L. eapply Nat.le_trans;[exact (space_pulse _ _ X L)|].
  eapply Nat.le_trans;[|exact (depth_column j v ltac:(lia) V)].
  change (big 1 (col3 v)<=big (j-1) (col3 v)).
  apply big_level; pose proof base_lb; lia.
Qed.

Record source (x j:nat) (v:list nat) : Prop := Source {
  src_level:5<=j;
  src_input:ginput v;
  src_head:base<=hd 4 v;
  src_space:space x<=K j v
}.
Arguments src_level {_ _ _} _.
Arguments src_input {_ _ _} _.
Arguments src_head {_ _ _} _.
Arguments src_space {_ _ _} _.
Lemma earlier x y j v : x<=y -> source y j v -> source x j v.
Proof.
  intros L [J V A B]. constructor;try assumption.
  eapply Nat.le_trans;[apply space_mono,L|exact B].
Qed.
Lemma src_bound x j v : source x j v -> K j v<=raw j v.
Proof.
  intros [J V A B]. unfold raw. pose proof (seed_ceiling j 0 v ltac:(lia) V A). lia.
Qed.
Lemma src_lt x j v : source x j v -> x<raw j v.
Proof.
  intro S. pose proof (space_lb x). pose proof (src_space S). pose proof (src_bound _ _ _ S). lia.
Qed.
Lemma src_size x j v : source x j v -> big j 2 <= raw j v.
Proof. intros [J V _ _]. apply raw_lower;[lia|exact V]. Qed.
Print Assumptions depth_new.
