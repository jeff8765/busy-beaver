(** The pure part of Q9AbsClear with the finite-level bounds. *)
From Roro Require Export Q9AbsMath.
From Coq Require Import Lia PeanoNat List Wf_nat.
Import ListNotations.
Set Default Goal Selector "!".
Local Open Scope nat_scope.

Fixpoint clr (p acc : nat) (bs : list nat) : nat :=
  match bs with
  | [] => acc
  | b :: bs' => clr (S p) (iter (b / 2) (Gq p) acc) bs'
  end.

Fixpoint okF (p acc : nat) (bs : list nat) : Prop :=
  match bs with
  | [] => True
  | b :: bs' => (2 <= b -> p <= acc) /\ okF (S p) (iter (b / 2) (Gq p) acc) bs'
  end.

Lemma clr_cons : forall p acc b bs, clr p acc (b :: bs) = clr (S p) (iter (b / 2) (Gq p) acc) bs.
Proof. reflexivity. Qed.

Lemma okF_cons : forall p acc b bs,
  okF p acc (b :: bs) = ((2 <= b -> p <= acc) /\ okF (S p) (iter (b / 2) (Gq p) acc) bs).
Proof. reflexivity. Qed.

Lemma half2 : forall m, (2 * m) / 2 = m.
Proof. intros m. rewrite Nat.mul_comm. apply Nat.div_mul. lia. Qed.

Lemma repeat_S_app : forall {A} (a : A) p l, repeat a p ++ a :: l = repeat a (S p) ++ l.
Proof. intros A a p l. induction p; simpl. - reflexivity. - rewrite IHp. reflexivity. Qed.

Lemma repeat_snoc : forall {A} (a : A) k, repeat a (S k) = repeat a k ++ [a].
Proof. intros. rewrite <- repeat_cons. reflexivity. Qed.

Lemma clr_app_last : forall bs p acc b,
  clr p acc (bs ++ [b]) = iter (b / 2) (Gq (p + length bs)) (clr p acc bs).
Proof.
  induction bs as [| b0 bs IH]; intros p acc b; simpl.
  - rewrite Nat.add_0_r. reflexivity.
  - rewrite IH. rewrite Nat.add_succ_r. reflexivity.
Qed.

Lemma okF_app_last : forall bs p acc b,
  okF p acc bs -> (2 <= b -> p + length bs <= clr p acc bs) -> okF p acc (bs ++ [b]).
Proof.
  induction bs as [| b0 bs IH]; intros p acc b Hok Hb; simpl in *.
  - split; [rewrite Nat.add_0_r in Hb; exact Hb | exact Logic.I].
  - destruct Hok as [H1 H2]. split; [exact H1 |]. apply IH; [exact H2 |].
    rewrite Nat.add_succ_r in Hb. exact Hb.
Qed.

Lemma clr_even : forall bs p acc, Nat.Even acc -> Nat.Even (clr p acc bs).
Proof.
  induction bs as [| b bs IH]; intros p acc Ha; simpl. - exact Ha.
  - apply IH. apply iter_pres; [apply Gq_even | exact Ha].
Qed.

Lemma clr_ge : forall bs p acc, acc <= clr p acc bs.
Proof.
  induction bs as [| b bs IH]; intros p acc. - simpl. lia.
  - rewrite clr_cons. pose proof (iter_ge (Gq p) (Gq_id p) (b / 2) acc). specialize (IH (S p) (iter (b / 2) (Gq p) acc)). lia.
Qed.

Lemma clr_rep2 : forall k, clr 0 2 (repeat 2 k) = Hq k.
Proof.
  induction k. - rewrite Hq_0. reflexivity.
  - rewrite repeat_snoc, clr_app_last, IHk, repeat_length, Hq_S. reflexivity.
Qed.

Lemma okF_rep2 : forall k, okF 0 2 (repeat 2 k).
Proof.
  induction k. - exact Logic.I.
  - rewrite repeat_snoc. apply okF_app_last; [exact IHk |].
    intros _. rewrite clr_rep2, repeat_length. pose proof (Hq_ge k). lia.
Qed.

Fixpoint NZ (l : list nat) : Prop :=
  match l with
  | b :: ((b' :: _) as l') => (b = 0 -> b' <> 0) /\ NZ l'
  | _ => True
  end.

Lemma NZ_tl : forall b l, NZ (b :: l) -> NZ l.
Proof. intros b [| b' l] H; simpl in *; [exact Logic.I | tauto]. Qed.

Lemma NZ_hd : forall l, NZ (0 :: l) -> hd 1 l <> 0.
Proof. intros [| b' l] H; simpl in *; [lia | tauto]. Qed.

Lemma NZ_cons : forall b l, NZ l -> (b = 0 -> hd 1 l <> 0) -> NZ (b :: l).
Proof. intros b [| b' l] H1 H2; simpl in *; [exact Logic.I | tauto]. Qed.

Lemma NZ_app_l : forall l1 l2, NZ (l1 ++ l2) -> NZ l1.
Proof.
  induction l1 as [| b l1 IH]; intros l2 H; simpl in *; [exact Logic.I |].
  destruct l1 as [| b' l1']; [exact Logic.I |]. simpl in H. destruct H as [H1 H2]. split; [exact H1 |].
  apply (IH l2). exact H2.
Qed.

Lemma NZ_rep2 : forall k, NZ (repeat 2 k).
Proof.
  induction k; [exact Logic.I |]. simpl. destruct k; [exact Logic.I |]. split; [lia | exact IHk].
Qed.

Lemma okF_NZ : forall bs p acc, Forall Nat.Even bs -> NZ bs -> p <= acc -> (hd 1 bs = 0 -> S p <= acc) ->
  okF p acc bs /\ p + length bs <= clr p acc bs.
Proof.
  induction bs as [| b bs IH]; intros p acc Hev HNZ Hp Hh.
  - simpl. split; [exact Logic.I | lia].
  - inversion Hev as [| ? ? [k Hk] Hev']. subst b. simpl in Hh.
    rewrite clr_cons, okF_cons, half2.
    destruct k as [| k'].
    + simpl iter. specialize (Hh eq_refl).
      assert (hd 1 bs <> 0) by (apply NZ_hd; exact HNZ).
      destruct (IH (S p) acc Hev' (NZ_tl _ _ HNZ) Hh ltac:(lia)) as [I1 I2].
      split; [split; [lia | exact I1] |]. simpl. lia.
    + pose proof (Gq_ge_k2 p (iter k' (Gq p) acc)).
      change (iter (S k') (Gq p) acc) with (Gq p (iter k' (Gq p) acc)).
      destruct (IH (S p) (Gq p (iter k' (Gq p) acc)) Hev' (NZ_tl _ _ HNZ) ltac:(lia) ltac:(lia)) as [I1 I2].
      split; [split; [lia | exact I1] |]. simpl. lia.
Qed.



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
