(** Each of the six opening stages can be paid for by one omega.
    Later, one P block pays for two such operations. *)
From Bank Require Export BRows.
From Ceiling Require Export Cap.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque f big evalR omega Nat.iter fin_fgh Nat.pow.

Lemma base_cap x z v : cap x v -> cap x (base z v).
Proof.
  intros V. destruct z;unfold base; [apply cap_tl,V|apply cap_tl,cap_tl,V].
Qed.
Lemma height_cap x z v : cap x v -> height z v <= x.
Proof.
  intros V. destruct z;unfold height,first,secondV.
  - apply cap_head,V.
  - pose proof (cap_head _ _ (cap_tl _ _ V)). lia.
Qed.
Lemma result_cap x z e v : 2<=level v -> cap x v ->
     pocket (omega x) (height z v) (result z e v).
Proof.
  intros D V. pose proof (base_cap x z _ V) as B0.
  assert (A:1<=depth z v) by (rewrite depth_level by lia;destruct z;lia).
  pose proof (height_cap _ z _ V) as H.
  pose proof (n_calls z e v) as N.
  assert (E:first v<=x) by exact (cap_head x v V).
  pose proof (cap_run x _ (depth z v) (calls z e v) (base z v)
            H eq_refl A ltac:(lia) B0) as [_ K].
  split;[pose proof (times16 _ (proj1 V));lia|exact K].
Qed.
Lemma stage_cap x z e v : 2<=level v -> cap x v ->
    cap (omega x) (stage z e v).
Proof.
  intros D V. pose proof (result_cap x z e v D V) as [_ [_ [_ C]]].
  unfold stage,finish. apply cap_finish.
  - exact (proj1 V).
  - apply height_cap,V.
  - rewrite result_length. unfold depth. pose proof (base_cap x z v V) as [_ [B0 _]]. lia.
  - exact C.
Qed.

Lemma spend_cap x h b t :
    pocket x h (b::t) -> 1<=length t ->
    cap (omega x) (finish (batch (length t) (jobs true h) t) (b-2)).
Proof.
  intros [H V] D. pose proof (cap_tl _ _ V) as T0.
  assert (B0:b<=x) by exact (cap_head _ _ V).
  destruct V as [X [L V]]. cbn [length] in L.
  assert (J:1<=jobs true h<=x+5) by (unfold jobs;lia).
  destruct (cap_run x _ _ _ t H eq_refl D J T0) as [_ [_ [_ A]]].
  unfold finish. apply cap_finish;[lia|lia| |exact A].
  rewrite batch_length by lia. lia.
Qed.
