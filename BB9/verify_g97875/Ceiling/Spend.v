(** The number of real P blocks is a decreasing counter. The upper
    vector and height bound passes through omega twice per block. *)
From Ceiling Require Export Stages.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque f big evalR omega Nat.iter fin_fgh Nat.pow.
Definition station k x :=
  exists h b t, path (bank k W) h false (b::t) /\
      good 2 h /\ good 8 b /\ 5<=length t /\ pocket x h (b::t).

Lemma forward_height z v : valid v -> 2<=level v -> good 2 (height z v).
Proof.
  intros V L. destruct z;unfold height.
  - exact (first_good _ V).
  - exact (good_m2 4 _ (second_good v ltac:(lia) V)).
Qed.

Lemma next_row x k z v :
    path (bank k signal) 0 z v -> 6<=level v -> cap x v ->
    station k (omega x).
Proof.
  intros R L B0.
  assert (T:row z true (bank k signal) (bank k W)).
  { destruct z;[apply signal_one|apply signal_zero]. }
  pose proof (fold_row z true (bank k signal) (bank k W) v ltac:(lia) R T) as A.
  assert (D:5<=depth z v).
  { rewrite depth_level by lia. destruct z;lia. }
  pose proof (batch_high (depth z v) (calls z true v) (base z v)
    ltac:(lia) (proj1 (n_calls z true v)) (base_ok _ _ (proj1 R))) as K.
  fold (result z true v) in K.
  pose proof (high_growth _ _ _ 2 K ltac:(lia) ltac:(lia)) as [J _].
  pose proof (result_cap x z true v ltac:(lia) B0) as C0.
  pose proof (result_length z true v) as N.
  destruct (result z true v) as [|b t]; cbn [length] in N; [lia|].
  exists (height z v),b,t. split; [exact A|].
  split; [apply forward_height;[exact (proj1 R)|lia]|].
  split.
  - split; [exact (proj1 (proj1 (proj1 A)))|]. change (64*omega 2+64<=b) in J. lia.
  - split; [lia|exact C0].
Qed.

Lemma spend_station k x : station (S k) x -> station k (omega (omega x)).
Proof.
  intros (h & b & t & R & E & B0 & D & V).
  pose proof (good_weaken 4 8 b ltac:(lia) B0) as B4.
  pose proof (use_zero true (bank (S k) W) (bank k signal) h b t ltac:(lia)
     R E B4 (spend k)) as U.
  destruct (split_even (b-2) (fewer _ B4)) as [z Z].
  pose proof (spend_cap x h b t V ltac:(lia)) as M0.
  refine (next_row _ k z _ _ _ M0).
  - unfold finish. apply sweep_all; [apply same_signal|]. rewrite <-Z. exact U.
  - rewrite batch_level by (unfold jobs;lia).
    pose proof (quarters (b-2)). pose proof (proj2 B0). lia.
Qed.

Lemma empty_station k x : station k x -> station 0 (Nat.iter (2*k) omega x).
Proof.
  revert x. induction k as [|k IH];intros x R.
  - exact R.
  - replace (2*S k) with (S (S (2*k))) by lia. rewrite !itr.
    apply IH,spend_station,R.
Qed.
