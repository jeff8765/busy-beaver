(** A five-column reserve for powers. The third column of every possible
    next call controls its depth, even after two pops. *)
From PairRound Require Export Age.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque Nat.iter f big pulse Nat.pow evalR.

Lemma length_tl (v:list nat) : length (tl v)=length v-1.
Proof. destruct v;cbn;lia. Qed.
Definition room (u:nat) (v:list nat) : Prop :=
  3<=length v /\ base<=hd 4 v /\ base+2<=col2 v /\ u<=2*col3 v.
Fixpoint reserve (d u:nat) (v:list nat) : Prop :=
  room u v /\ match d with 0=>True | S n=>reserve n u (tl v) end.

Lemma first_room d u v : reserve d u v -> room u v.
Proof. destruct d;intros [A B];exact A. Qed.
Lemma room_len d u v : reserve d u v -> 3<=length v.
Proof. intro H. exact (proj1 (first_room _ _ _ H)). Qed.
Lemma reserve_low d u y v : y<=u -> reserve d u v -> reserve d y v.
Proof.
  intros L. revert v. induction d;intros v [[A [B [C D]]] H].
  - split;[unfold room;repeat split;try assumption;lia|exact I].
  - split;[unfold room;repeat split;try assumption;lia|apply IHd,H].
Qed.
Lemma room_push u v : room u v -> room u (v++[4]).
Proof.
  destruct v as [|a [|b [|c w]]];intros [L R]; cbn [length] in L;try lia.
  split;[rewrite length_app;cbn [length];lia|exact R].
Qed.
Lemma reserve_push d u v : reserve d u v -> reserve d u (v++[4]).
Proof.
  revert v. induction d as [|d I];intros v [A B].
  - split;[apply room_push,A|exact I].
  - split;[apply room_push,A|]. destruct v as [|a v].
    + destruct A as [L _]. cbn in L. lia.
    + apply I,B.
Qed.
Lemma valid_pad v : valid v -> valid (v++[4]).
Proof.
  destruct v as [|a v]; [intro H;contradiction|].
  intros [H V]. split;[exact H|]. apply Forall_app. split;[exact V|].
  constructor;[exact good4|constructor].
Qed.
Lemma valid_pop x v : valid (x::v) -> 3<=length v -> valid v.
Proof.
  intros [_ F] L. destruct v as [|a v];[cbn in L;lia|].
  inversion F;subst. split;[apply good_weaken with 4;[lia|assumption]|assumption].
Qed.
Lemma reserve_new d u j v : 5<=j -> base<=u -> valid v -> reserve d u v -> source u j v.
Proof.
  intros J B V H. destruct (first_room _ _ _ H) as [_ [A [_ T]]].
  constructor; [exact J|apply valid_input,V|exact A|].
  apply depth_new; [exact J|apply valid_input,V|exact B|exact T].
Qed.

Lemma col2_eq v : 2<=length v -> col2 v=GTwo.second v.
Proof. destruct v as [|a [|b w]];cbn [length]; [lia|lia|reflexivity]. Qed.
Lemma raw_convert j v : 1<=j -> raw j v = col2 (f j v)+2*j+4.
Proof.
  intro J. unfold raw. rewrite col2_eq by (rewrite f_length;lia). reflexivity.
Qed.
Lemma raw_small j v : 5<=j -> ginput v -> raw j v<=2*col2 (f j v).
Proof.
  intros J V. rewrite raw_convert by lia.
  pose proof (col2_floor j v ltac:(lia) V).
  pose proof (big_head j ltac:(lia)).
  pose proof (big_inc j ltac:(lia) 2 (hd 4 v) ltac:(lia) (proj2 (proj1 V))). lia.
Qed.
Lemma reserve_f j d u v : 5<=j -> valid v -> reserve d u v ->
 reserve 2 (raw j v) (f j v).
Proof.
  intros J V B. destruct (first_room _ _ _ B) as [_ [A [C _]]].
  pose proof (valid_input _ V) as T. pose proof (ordered_five _ _ J T) as [W [X Y]].
  pose proof (col2_floor j v ltac:(lia) T).
  pose proof (big_grows j ltac:(lia) _ (proj2 (proj1 T))).
  pose proof (raw_small j v J T).
  pose proof (head_rule j v ltac:(lia)) as E. pose proof (f_length j v) as L.
  unfold col5,col4,col3,col2 in *.
  cbn [reserve]. unfold room,col3,col2.
  rewrite !length_tl. repeat split;lia.
Qed.

(** Initial reserve. The head of the third level-two result is bounded
    by its second entry. A later level-three result propagates this
    lower bound to its own second and third entries. *)
Definition R0 := commonA+10.
Lemma common_room : base<=commonA.
Proof.
  eapply Nat.le_trans;[exact base_le|]. apply Nat2Z.inj_le.
  rewrite Nat2Z.inj_pow. pose proof common_large. change (2^4096<=Z.of_nat commonA)%Z. lia.
Qed.
Lemma third_above : commonA<=col2 thirdV.
Proof.
  assert (V:valid originalV).
  { unfold originalV. apply evalR_valid;[|apply good12].
    split;[split;[reflexivity|lia]|]. repeat (constructor;[apply good4|]);constructor. }
  assert (L:length originalV=3) by reflexivity.
  pose proof (two_rise (f 2 originalV) (f_valid 2 _ V) (f_length 2 originalV)
      (two_lowers _ V L)) as H.
  unfold commonA. rewrite <-head4_same by (unfold thirdV;rewrite f_length;lia). exact H.
Qed.
Lemma first_reserve : reserve 0 R0 commonV.
Proof.
  set (u:=tl thirdV++[4;4]).
  assert (P:commonA<=hd 4 u).
  { pose proof third_above as H. unfold u. unfold col2 in H.
    assert (L:length thirdV=3) by (unfold thirdV;rewrite f_length;reflexivity).
    destruct (tl thirdV) as [|a v] eqn:K;[pose proof (length_tl thirdV); rewrite K in H0;cbn in H0;lia|exact H]. }
  pose proof (valid_input _ (proj2 prep_ok)) as T. fold u in T.
  pose proof (valid_input _ (f_valid 3 _ (proj2 prep_ok))) as W. fold u in W.
  pose proof (col2_floor 3 u ltac:(lia) T) as A.
  pose proof (big_grows 3 ltac:(lia) _ (proj2 (proj1 T))) as C.
  pose proof (ordered 3 u ltac:(lia) T) as D.
  pose proof (col3_floor 2 (f 3 u) ltac:(lia) W) as F.
  pose proof (big_grows 2 ltac:(lia) (col3 (f 3 u)) ltac:(lia)) as G.
  pose proof (ordered 3 (f 3 u) ltac:(lia) W) as I0.
  pose proof (head_rule 3 (f 3 u) ltac:(lia)) as R.
  pose proof common_room as L.
  change (reserve 0 (commonA+10) (f 3 (f 3 u))).
  split;[unfold room;rewrite f_length;repeat split;lia|exact I].
Qed.
Print Assumptions first_reserve.
Print Assumptions reserve_f.
