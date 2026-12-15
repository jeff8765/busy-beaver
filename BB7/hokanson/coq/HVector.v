(** Reversed vector induction, part 1. *)
From H7 Require Export HReady HGrowth.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition vec := list nat.
Definition prep (k:nat) (x:vec) := length x = S k /\ large x.
Definition pen (v:vec) := lastv (tl v).
Fixpoint pattern (v:vec) : Prop :=
  match v with
  | [] => True
  | x::t => (x+length t) mod 8 = 4 /\ pattern t
  end.
Definition high (m:nat) (v:vec) := Forall (le m) v.
Definition margin (m:nat) (v:vec) := m<=lastv v /\ high (S m) (tl v).

Definition lower (f:vec -> vec) (q:nat) (w:vec) :=
  Nat.iter (S q) f (w @+ 3).
Definition result (f:vec -> vec) (p:nat) (u:vec) :=
  if Nat.eqb p 3 then Nat.pred (lastv u) :: lower f 1 (tl u)
  else Nat.pred p :: u.
Fixpoint lev (k:nat) (v:vec) : vec :=
  match k with
  | O => [2*lastv v+4]
  | S j => result (lev j) (pen v) (lower (lev j) (lastv v) (tl (tl v)))
  end.
Lemma lev_0 : forall v, lev 0 v = [2*lastv v+4].
Proof. reflexivity. Qed.
Lemma lev_s : forall k q p w, lev (S k) (q::p::w)=result (lev k) p (lower (lev k) q w).
Proof. reflexivity. Qed.
Global Opaque lev.

Lemma ph : forall m x a, high m (x::a) -> m<=x /\ high m a.
Proof. intros m x a H. inversion H. auto. Qed.
Lemma pv : forall k v, prep k v -> v<>[] /\ 3<=lastv v /\ large v.
Proof.
  intros k [|x t] [L H];[discriminate|].
  split;[discriminate|]. split;[apply ph in H; apply H|exact H].
Qed.
Lemma pstep : forall k q p w, prep (S k) (q::p::w) ->
  3<=q /\ 3<=p /\ prep k (w @+ 3).
Proof.
  intros k q p w [L N]. apply ph in N as [H1 N]. apply ph in N as [H2 N].
  split;[exact H1|]. split;[exact H2|]. split.
  - rewrite length_app. cbn in L |- *. lia.
  - apply large_last;[assumption|lia].
Qed.
Lemma pdrop : forall k v, prep k v -> prep k (tl v @+ 3).
Proof.
  intros k [|x v] [L H];[discriminate|]. cbn [tl]. split.
  - rewrite length_app. cbn in L |- *. lia.
  - apply ph in H as [_ H]. apply large_last;[assumption|lia].
Qed.
Lemma padd : forall k v, prep k v -> prep (S k) (v @+ 3).
Proof.
  intros k v [L H]. split;[rewrite length_app;cbn;lia|apply large_last;[assumption|lia]].
Qed.
Lemma hweak : forall a b t, high a t -> b<=a -> high b t.
Proof.
  intros a b t H L. induction H;constructor;auto;lia.
Qed.
Lemma hhead : forall k m v, k>=1 -> prep k v -> high m (tl v) -> m<=pen v.
Proof.
  intros k m [|q [|p v]] L [N H] J;cbn in N;try lia.
  apply ph in J as [J _]. exact J.
Qed.
Lemma prom : forall k m v, prep k v -> high m v -> m<=lastv v.
Proof.
  intros k m [|q v] [N H] J;[discriminate|]. apply ph in J as [J _]. exact J.
Qed.
Lemma fullm : forall m v, margin m v -> high m v.
Proof.
  intros m [|x v] [H J];constructor;[exact H|eapply hweak;[exact J|lia]].
Qed.
Lemma mweak : forall m n v, margin m v -> n<=m -> margin n v.
Proof.
  intros m n v [H J] E. split;[lia|eapply hweak;[exact J|lia]].
Qed.

Record Spec (k:nat) : Prop := {
  valid : forall v, prep k v -> prep k (lev k v);
  base8 : forall v, prep k v -> high 8 (tl (lev k v));
  base9 : forall v, prep k v -> k=1 \/ 4<=pen v -> high 9 (tl (lev k v));
  long : forall v, prep k v -> 4<=pen v ->
             high (S (gain k (lastv v))) (tl (lev k v));
  residue : forall v, prep k v -> 4<=pen v -> pattern (tl (lev k v));
  desc : forall v, prep k v -> 4<=pen v -> lastv (lev k v)=Nat.pred (pen v)
}.

Section Iterates.
Variable k:nat.
Hypothesis kp:k>=1.
Hypothesis I: Spec k.
Let f := lev k.
Lemma valid_it : forall i v, prep k v -> prep k (Nat.iter i f v).
Proof. induction i;intros;[assumption|rewrite iter_s;apply (valid k I);auto]. Qed.
Lemma pnext : forall v, prep k v -> 8<=pen (f v).
Proof.
  intros v N. eapply hhead;[exact kp|apply (valid k I);exact N|apply (base8 k I);exact N].
Qed.

Lemma step_m : forall v m, prep k v -> margin m v -> 7<=m ->
   margin m (f v) /\ high (S (gain k m)) (tl (f v)).
Proof.
  intros v m P [L H] B.
  pose proof (hhead k _ v kp P H) as N.
  pose proof (long k I v P ltac:(lia)) as D.
  pose proof (desc k I v P ltac:(lia)) as J.
  pose proof (gain_mono k kp m (lastv v) ltac:(lia) L).
  pose proof (gain_grows k kp m ltac:(lia)).
  unfold f. split;[split;[lia|eapply hweak;[exact D|lia]]|eapply hweak;[exact D|lia]].
Qed.
Lemma double_m : forall v m, prep k v -> margin m v -> 7<=m ->
   margin (gain k m) (f (f v)).
Proof.
  intros v m P H B.
  destruct (step_m v m P H B) as [Hv Ht].
  pose proof (valid k I v P) as P1.
  pose proof (hhead k _ _ kp P1 Ht) as N.
  destruct (step_m _ m P1 Hv B) as [_ H2].
  split;[|exact H2]. pose proof (gain_grows k kp m ltac:(lia)).
  unfold f in *. rewrite (desc k I _ P1 ltac:(lia)). lia.
Qed.
Lemma two_first : forall v, prep k v -> margin 7 (f (f v)).
Proof.
  intros v H. pose proof (valid k I v H) as P.
  pose proof (pnext v H) as N. unfold f in *.
  split;[rewrite (desc k I _ P ltac:(lia));lia|apply (base8 k I);exact P].
Qed.
Lemma two_high : forall v, prep k v -> k=1 \/ 4<=pen v -> high 8 (f (f v)).
Proof.
  intros v H K. pose proof (valid k I v H) as P.
  pose proof (hhead k _ _ kp P (base9 k I v H K)) as N.
  pose proof (base8 k I _ P) as T.
  assert (A:8<= lastv (lev k (lev k v))) by (rewrite (desc k I _ P ltac:(lia));lia).
  unfold f. destruct (lev k (lev k v)) as [|x w];constructor;assumption.
Qed.

Lemma iter_m : forall i v, prep k v ->
   margin (Nat.iter i (gain k) 7) (Nat.iter (2*i+2) f v).
Proof.
  induction i;intros v N.
  - apply two_first;assumption.
  - replace (2*S i+2) with (S (S (2*i+2))) by lia.
    rewrite !iter_s. apply double_m;[apply valid_it;exact N|apply IHi;exact N|].
    pose proof (iter_gain _ (gain_grows k kp) i). lia.
Qed.
Lemma upper_vector : forall q w, q>=3 -> prep k (w @+ 3) ->
  high (S (gain (S k) q)) (lower f q w).
Proof.
  intros q w Qp H. unfold lower. rewrite gain_s by lia.
  pose proof (half_info _ Qp) as [J [J1 J2]].
  set (i:=(q-1)/2) in *.
  pose proof (iter_m i _ H) as V. pose proof (iter_gain _ (gain_grows k kp) i).
  replace (S (Nat.iter i (gain k) 7 - 1)) with (Nat.iter i (gain k) 7) by lia.
  destruct (Nat.eq_dec (S q) (2*i+2)) as [E|E].
  - rewrite E. apply fullm. exact V.
  - replace (S q) with (S (2*i+2)) by lia. rewrite iter_s.
    apply fullm. apply (proj1 (step_m _ _ (valid_it _ _ H) V ltac:(lia))).
Qed.

Lemma pat_pen : forall v, prep k v -> pattern (tl v) ->
  (pen v+(k-1)) mod 8 = 4.
Proof.
  intros [|a [|b w]] [L N] J;cbn in L;try lia.
  cbn [tl pattern] in J. destruct J as [J _].
  replace (k-1) with (length w) by lia. exact J.
Qed.
Lemma pat_intro : forall v, prep k v -> pattern (tl v) ->
   (lastv v+k) mod 8=4 -> pattern v.
Proof.
  intros [|a w] [L N] J M;[discriminate|]. cbn in L.
  split;[replace (length w) with k by lia;exact M|exact J].
Qed.
Lemma stable_three : forall v, prep k v -> pattern (f (f (f v))).
Proof.
  intros v P. pose proof (valid k I v P) as A1.
  pose proof (valid k I _ A1) as A2.
  pose proof (valid k I _ A2) as A3.
  pose proof (pnext _ P) as D1.
  pose proof (pnext _ A1) as D2.
  unfold f in *.
  pose proof (pat_pen _ A2 (residue k I _ A1 ltac:(lia))) as T.
  apply pat_intro; [exact A3|apply (residue k I _ A2);lia|].
  rewrite (desc k I _ A2 ltac:(lia)).
  replace (Nat.pred (pen (lev k (lev k v))) + k) with
      (pen (lev k (lev k v)) + (k-1)) by lia. exact T.
Qed.
Lemma lower_pattern : forall q w, q>=3 -> prep k (w @+ 3) -> pattern (lower f q w).
Proof.
  intros q w L P. unfold lower. replace (S q) with (S (S (S (q-2)))) by lia.
  rewrite !iter_s. apply stable_three,valid_it,P.
Qed.
End Iterates.
