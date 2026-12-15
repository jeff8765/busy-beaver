(** Upper bounds for the arithmetic in Q9. All growth and iteration
    functions in this module come from the original Q9 proof. *)
From Coq Require Export Lia PeanoNat List.
From Q9 Require Export Q9AbsMath Q9AbsClear.
Import ListNotations.
Set Default Goal Selector "!".
Local Open Scope nat_scope.

Lemma raise_f : forall i j x, 1<=x -> i<=j -> f i x<=f j x.
Proof.
  intros i j x X J. replace j with (j-i+i) by lia. apply f_level_mono,X.
Qed.
Lemma two_power : forall x, f 2 x = x * 2^x.
Proof.
  intro x. rewrite f_S. assert (H:forall n, iter n (f 1) x=x*2^n).
  { induction n;[simpl;lia|].
    change (f 1 (iter n (f 1) x)=x*2^(S n)).
    rewrite f1,IHn,Nat.pow_succ_r'. nia. }
  apply H.
Qed.
Local Opaque f f_omega.
Lemma big_f : forall j x, 2<=j -> 8<=x -> 30*x+100<=f j x.
Proof.
  intros j x J X. eapply Nat.le_trans; [|apply (raise_f 2);lia].
  rewrite two_power. pose proof (Nat.pow_le_mono_r 2 8 x ltac:(lia) X).
  replace (2^8) with 256 in H by reflexivity. nia.
Qed.
Lemma iter2 : forall {X:Type} (g:X->X) n t,
    iter (2*S n) g t=g (g (iter (2*n) g t)).
Proof. intros. replace (2*S n) with (S (S (2*n))) by lia. reflexivity. Qed.
Lemma pack_iters : forall k n m, 2<=k -> 8<=m -> n<=10*m ->
    iter n (f k) m <= f (S k) (f (S k) m).
Proof.
  intros k n m K M L. pose proof (big_f (S k) m ltac:(lia) M) as G.
  rewrite (f_S k (f (S k) m)).
  eapply Nat.le_trans;[|apply iter_mono_x;[apply f_mono|apply f_id]].
  apply iter_mono_n;[apply f_id|lia].
Qed.

Definition upper_g k := forall t m, 8<=m -> t<=m ->
    Gq k t <= f (k+2) (f (k+2) m).
Lemma iter_upper : forall k, upper_g k -> forall n x m, 8<=m -> x<=m ->
    iter n (Gq k) x <= iter (2*n) (f (k+2)) m.
Proof.
  intros k U n x m M X. induction n;[exact X|].
  change (Gq k (iter n (Gq k) x) <= iter (2*S n) (f (k+2)) m).
  rewrite iter2. apply U;[pose proof (iter_ge _ (f_id (k+2)) (2*n) m);lia|exact IHn].
Qed.
Lemma engine_upper : forall k, upper_g k /\
   forall m, 8<=m -> Hq k <= f (k+2) (f (k+2) m).
Proof.
  induction k as [|k [U V]].
  - split.
    + intros x m M X. rewrite Gq_0. pose proof (big_f 2 m ltac:(lia) M).
      pose proof (f_id 2 (f 2 m)). change (3*x+6<=f 2 (f 2 m)). lia.
    + intros m M. rewrite Hq_0. pose proof (f_id 2 m).
      pose proof (f_id 2 (f 2 m)). change (2<=f 2 (f 2 m)). lia.
  - assert (D:forall n m, 8<=m -> n<=3*m+6 ->
      iter n (Gq k) (Hq k)<=f (S k+2) (f (S k+2) m)).
    { intros n m M N. pose proof (f_id (k+2) m).
      pose proof (f_id (k+2) (f (k+2) m)).
      eapply Nat.le_trans; [exact (iter_upper k U n (Hq k) (f (k+2) (f (k+2) m)) ltac:(lia) (V m M))|].
      change (iter (2*n) (f (k+2)) (iter 2 (f (k+2)) m) <=
              f (S (k+2)) (f (S (k+2)) m)).
      rewrite <-iter_add. apply pack_iters;lia. }
    split.
    + intros t m M T. rewrite Gq_S. apply D;[exact M|].
      pose proof (Nat.div_le_upper_bound (3*t+6-2*S k) 2 (3*m+6) ltac:(lia) ltac:(lia)).
      assumption.
    + intros m M. rewrite Hq_S. exact (D 1 m M ltac:(lia)).
Qed.
Lemma raise_iters : forall i j m n, 1<=m -> i<=j ->
    iter n (f i) m <= iter n (f j) m.
Proof.
  intros i j m n M J. induction n;[reflexivity|].
  change (f i (iter n (f i) m)<=f j (iter n (f j) m)).
  eapply Nat.le_trans;[apply f_mono;exact IHn|].
  apply raise_f;[pose proof (iter_ge _ (f_id j) n m);lia|assumption].
Qed.
Lemma consume : forall k h m x b, 8<=m -> x<=m -> k<=h -> b<=m ->
    iter (b/2) (Gq k) x<=f (h+3) m.
Proof.
  intros k h m x b M X K B0.
  eapply Nat.le_trans;[apply (iter_upper k (proj1 (engine_upper k)) _ _ _ M X)|].
  replace (h+3) with (S (h+2)) by lia. rewrite f_S.
  eapply Nat.le_trans;[apply (raise_iters _ (h+2));lia|].
  apply iter_mono_n;[apply f_id|].
  pose proof (Nat.mul_div_le b 2 ltac:(lia)). lia.
Qed.
Definition small m bs := Forall (fun b:nat=>b<=m) bs.
Lemma small_up : forall m n bs, m<=n -> small m bs -> small n bs.
Proof. unfold small. intros m n bs M H. induction H;constructor;auto;lia. Qed.
Lemma clr_iters : forall bs p h x m, 8<=m -> p+length bs<=h -> x<=m -> small m bs ->
    clr p x bs <= iter (length bs) (f (h+3)) m.
Proof.
  induction bs as [|b bs IH];intros p h x m M H X B0;[exact X|].
  inversion B0 as [|? ? U V];subst. cbn [length] in H |- *.
  rewrite clr_cons,iter_S'. pose proof (f_id (h+3) m).
  apply IH; [lia|lia|apply consume;lia|eapply small_up;eassumption].
Qed.
Lemma clr_cap : forall bs p h x m, 8<=m -> p+length bs<=h ->
    length bs<=m -> x<=m -> small m bs -> clr p x bs <= f (h+4) m.
Proof.
  intros bs p h x m M H L X B0.
  eapply Nat.le_trans;[exact (clr_iters bs p h x m M H X B0)|].
  replace (h+4) with (S (h+3)) by lia. rewrite f_S.
  apply iter_mono_n;[apply f_id|exact L].
Qed.
Local Transparent f_omega.
Lemma omega_big : forall n, 8<=n -> 30*n+100<=f_omega n.
Proof. unfold f_omega. intros;apply big_f;lia. Qed.
Lemma omega_square : forall n, 8<=n -> n*n+100*n<=f_omega n.
Proof.
  intros n N. unfold f_omega. eapply Nat.le_trans;[|apply (raise_f 2);lia].
  rewrite two_power. assert (H:100+n<=2^n).
  { induction N as [|n N IH];[change (100+8<=256);lia|rewrite Nat.pow_succ_r';lia]. }
  nia.
Qed.
Lemma onetime : forall k x m, 8<=m -> k+3<=m -> x<=m ->
    Gq k x<=f_omega m.
Proof.
  intros k x m M K X.
  eapply Nat.le_trans;[exact (proj1 (engine_upper k) x m M X)|].
  unfold f_omega. eapply Nat.le_trans;[|apply (raise_f (S (k+2)));lia].
  rewrite f_S. change (iter 2 (f (k+2)) m<=iter m (f (k+2)) m).
  apply iter_mono_n;[apply f_id|lia].
Qed.
Lemma once : forall bs x m, 8<=m -> length bs+4<=m -> x<=m -> small m bs ->
    clr 0 x bs<=f_omega m.
Proof.
  intros bs x m M L X C. unfold f_omega.
  eapply Nat.le_trans;[apply (clr_cap _ _ (length bs) _ _ M);try lia;exact C|].
  apply raise_f;lia.
Qed.
Lemma first_bound : clr 0 8 [0;2;2;2]<=f 8 100.
Proof.
  apply (clr_cap _ _ 4);try (cbn [length];lia).
  unfold small;repeat constructor.
Qed.
Print Assumptions first_bound.
