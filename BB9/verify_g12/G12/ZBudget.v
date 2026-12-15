(** Keeping a reserve of finite-level applications within one diagonal.
    The argument tracks every entry as well as the length of the vector. *)
From G12 Require Export ZCeiling ZDigits GrahamNine.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Local Opaque f evalR big rounds source fin_fgh Nat.iter.

Definition allowance (h m k:nat) := Nat.iter k (fin_fgh h) m.
Definition fits (h m k:nat) (v:list nat) := below (allowance h m k) v.

Lemma room : forall h m k, 100<=m -> m<=allowance h m k.
Proof.
  intros. pose proof (it_up _ (steep_f h) k m ltac:(lia)).
  unfold allowance;lia.
Qed.
Lemma enlarge : forall h m i j v, 100<=m -> i<=j -> fits h m i v -> fits h m j v.
Proof.
  intros h m i j v M K V. eapply below_cut;[|exact V]. apply many_steps;lia.
Qed.
Lemma pad_one : forall h m i v, 100<=m -> fits h m i v -> fits h m i (v++[4]).
Proof.
  intros h m i v M V. apply Forall_app. split;[exact V|].
  constructor;[pose proof (room h m i M);lia|constructor].
Qed.
Lemma pad_two : forall h m i v, 100<=m -> fits h m i v -> fits h m i (v++[4;4]).
Proof.
  intros h m i v M V. apply Forall_app. split;[exact V|].
  pose proof (room h m i M). repeat constructor;lia.
Qed.

Lemma spend_two : forall j h m k v, 1<=j -> j<h -> 100<=m ->
    fits h m k v -> fits h m (2+k) (f j v).
Proof.
  intros j h m k v J H M V.
  pose proof (room h m k M) as R.
  eapply below_cut;[|apply (bound_all j J _ (allowance h m k) ltac:(lia) V)].
  change (fin_fgh (S j) (fin_fgh (S j) (allowance h m k)) <=
      Nat.iter (S (S k)) (fin_fgh h) m).
  rewrite !its. fold (allowance h m k).
  eapply Nat.le_trans;[apply (f_index _ h);[pose proof (steep_f (S j) (allowance h m k) ltac:(lia));lia|lia]|].
  apply f_mono; [pose proof (steep_f (S j) (allowance h m k) ltac:(lia));lia|apply f_index;lia].
Qed.

Lemma spend_ten : forall j h m k v, j+3<h -> 100<=m ->
    fits h m k v -> fits h m (10+k) (pump j v).
Proof.
  intros j h m k v J M V. unfold pump,quad,swell.
  replace (10+k) with (2+(2+(2+(2+(2+k))))) by lia.
  do 4 (apply spend_two;[lia|lia|lia|]).
  apply pad_two;[lia|apply spend_two;[lia|lia|lia|apply pad_one;assumption]].
Qed.

Lemma sum_bound : forall e v, below e v -> sumv v<=length v*e.
Proof.
  intros e v V. unfold below in V. induction V;[cbn;lia|].
  cbn [sumv length]. rewrite Nat.mul_succ_l. lia.
Qed.

Lemma square_exp : forall n, 8<=n -> 2*n*n<=2^n.
Proof.
  intros n N. induction N;[cbn;lia|]. rewrite Nat.pow_succ_r'. nia.
Qed.

Definition safe (n:nat) (v:list nat) :=
    800<=n /\ 8*length v<=n /\ below (n/8) v.
Definition reserve n v :=
    safe n v /\ 2^(1400*(sumv v+4*length v+27))<n.

Lemma big_spare : forall e, 800<=e -> 1400*(e*e+4*e+27)+2 <= fin_fgh 2 e.
Proof.
  intros e E. rewrite f2_pow. pose proof (square_exp e ltac:(lia)). nia.
Qed.
Lemma close_budget : forall n k v, 800<=n -> k+2<=n ->
    length v<=n -> fits (n-1) n k v -> reserve (omega n) v.
Proof.
  intros n k v N K L V.
  set (e:=allowance (n-1) n k) in *.
  assert (E:n<=e) by (apply room;lia).
  assert (B:below e v) by exact V.
  assert (Y:fin_fgh (n-1) (fin_fgh (n-1) e)<=omega n).
  { assert (eq:omega n=Nat.iter n (fin_fgh (n-1)) n).
    { destruct n;[lia|]. replace (S n-1) with n by lia. apply f_iter. }
    rewrite eq. unfold e,allowance.
    rewrite <-its,<-its. apply many_steps;lia. }
  pose proof (many_times (n-1) e ltac:(lia) ltac:(lia)) as T.
  pose proof (many_times (n-1) (fin_fgh (n-1) e) ltac:(lia) ltac:(lia)) as U.
  split.
  - split;[lia|]. split;[lia|]. eapply below_cut;[|exact B].
    pose proof (eighth (omega n)). lia.
  - pose proof (sum_bound _ _ B) as S.
    pose proof (big_spare e ltac:(lia)) as D.
    pose proof (f_index 2 (n-1) e ltac:(lia) ltac:(lia)) as I.
    assert (A:1400*(sumv v+4*length v+27)<fin_fgh (n-1) e) by nia.
    eapply Nat.lt_le_trans;[apply (Nat.pow_lt_mono_r 2 _ (fin_fgh (n-1) e));lia|].
    eapply Nat.le_trans;[|exact Y].
    eapply Nat.le_trans;[|apply (f_index 2);lia].
    rewrite f2_pow. nia.
Qed.

(** A full set of cycles costs two units per application, i.e. ten per
    cycle. The level increases by three at every repetition. *)
Lemma cycles_bound : forall m j n k t v,
    1<=j -> 800<=n -> j+3*m+2<=n -> t+10*m+2<=n ->
    length v=j+1 -> fits (n-1) n t v ->
    path (bank (2+k) activeWord) (2*m+2) false v ->
    exists w, path (bank (2+k) endWord) 0 true w /\ 2<=length w /\ reserve (omega n) w.
Proof.
  induction m as [|m IH];intros j n k t v I N J M L B R.
  - exists v.
    split;[apply stop_cycle;exact R|]. split;[lia|].
    apply (close_budget n t);[lia|lia|lia|exact B].
  - replace (2*S m+2) with (2*m+4) in R by lia.
    pose proof (ZLoop.cycle k m j v L R) as T.
    destruct (IH (j+3) n k (10+t) _ ltac:(lia) N ltac:(lia) ltac:(lia)
        (pump_len j v) (spend_ten j (n-1) n t _ ltac:(lia) ltac:(lia) B) T)
      as [w W]. exists w. exact W.
Qed.
