(** Bounds inside an epoch. A block emitted by an S-round depends on
    j but not on earlier emissions. Thus the same bound works for every
    S-round of the same epoch. *)
From Compare Require Export Cap.
From Q9 Require Export Q9Defs Q9AbsEpoch.
From BB8 Require Export Individual92.
Import ListNotations.
Set Default Goal Selector "!".
Local Open Scope nat_scope.

Definition cap (n r:nat) := iter r f_omega n.
Lemma cap0 : forall n, cap n 0=n.
Proof. reflexivity. Qed.
Lemma capS : forall n r, cap n (S r)=f_omega (cap n r).
Proof. reflexivity. Qed.
Lemma cap_add : forall n r s, cap (cap n r) s=cap n (s+r).
Proof. intros. unfold cap. rewrite iter_add. reflexivity. Qed.
Lemma cap_mono : forall n m r s, n<=m -> r<=s -> cap n r<=cap m s.
Proof.
  intros n m r s X Y. unfold cap.
  eapply Nat.le_trans;[apply iter_mono_x;[apply f_omega_mono|exact X]|].
  apply iter_mono_n;[apply f_omega_id|exact Y].
Qed.
Lemma cap_ge : forall n r, n<=cap n r.
Proof. intros. apply iter_ge,f_omega_id. Qed.
Local Opaque cap f iter.
Lemma cap_gain : forall n r, 8<=n -> 30*cap n r+100<=cap n (S r).
Proof.
  intros. rewrite capS. apply omega_big. pose proof (cap_ge n r). lia.
Qed.
Lemma cap_ge1 : forall n r, 8<=n -> 1<=r -> 30*n+100<=cap n r.
Proof.
  intros. pose proof (cap_gain n 0 H). rewrite cap0 in H1.
  eapply Nat.le_trans;[exact H1|apply cap_mono;lia].
Qed.
Lemma safe_x : forall n x, 8<=n -> x<=8 ->
   9*iter 21 (Gq 0) x+26 <= cap n 3.
Proof.
  intros n x N X. pose proof (cap_ge1 n 1 N ltac:(lia)) as B0.
  pose proof (consume 0 0 (cap n 1) x 42 ltac:(lia) ltac:(lia) ltac:(lia) ltac:(lia)) as U.
  change (iter 21 (Gq 0) x<=f 3 (cap n 1)) in U.
  assert (K:f 3 (cap n 1)<=cap n 2).
  { change (f 3 (cap n 1)<=cap n (S 1)). rewrite (capS n 1).
    unfold f_omega. apply raise_f;lia. }
  pose proof (cap_gain n 2 N). change (S 2) with 3 in H. lia.
Qed.
Lemma x1_fit : forall n, 8<=n -> 3*x1+11<=cap n 3.
Proof. intros. unfold x1. pose proof (safe_x n 2 H ltac:(lia)). lia. Qed.
Lemma x2_fit : forall n, 8<=n -> 9*x2+26<=cap n 3.
Proof. intros. apply safe_x;lia. Qed.
Lemma lane : forall n j bs, 8<=n -> j<=n -> length bs<=n ->
    small (cap n 3) bs ->
    3*Gq j (clr 0 8 bs)+6<=cap n 6.
Proof.
  intros n j bs N J L T.
  pose proof (cap_ge1 n 3 N ltac:(lia)) as B0.
  pose proof (cap_ge1 n 4 N ltac:(lia)) as B1.
  assert (V:clr 0 8 bs<=cap n 4).
  { rewrite (capS n 3). apply once;try lia. exact T. }
  assert (G:Gq j (clr 0 8 bs)<=cap n 5).
  { rewrite (capS n 4). apply onetime;lia. }
  pose proof (cap_gain n 5 N) as W0. change (S 5) with 6 in W0. lia.
Qed.
Lemma rep_fit : forall n k, 2<=n -> small n (repeat 2 k).
Proof.
  intros. unfold small. apply Forall_forall. intros y H0.
  apply repeat_spec in H0. subst. assumption.
Qed.
Lemma new_block : forall n j, 8<=n -> j+3<=n ->
  3*Gq (j+3) (clr 0 8 ((3*x1+4) :: 0 :: repeat 2 (S j)))+6-2*(j+3)<=cap n 6.
Proof.
  intros n j N J. eapply Nat.le_trans;[apply Nat.le_sub_l|].
  apply lane;[lia|lia|cbn [length];rewrite repeat_length;lia|].
  pose proof (x1_fit n N) as U. constructor;[lia|]. constructor;[lia|apply rep_fit;lia].
Qed.
Lemma lower_front : forall m a b l, a<=b -> small m (b::l) -> small m (a::l).
Proof. intros m a b l K H. inversion H;subst. constructor;[lia|assumption]. Qed.
Lemma start_list : forall n y K, 8<=n ->
    small (cap n 6) (repeat 2 (3*y+1-K)).
Proof. intros. apply rep_fit. pose proof (cap_ge n 6). lia. Qed.

(** Strengthening of S_round from the original Q9AbsEpoch.v. *)

Lemma round_upper : all_rules -> forall j T s n, TI T s -> 8<=n -> j+3<=n -> small (cap n 6) T ->
  exists T', blk (S_l (j + 3) T) -->* blk (S_l j T') /\ TI T' s /\ length T' = S (length T) /\ small (cap n 6) T'.
Proof.
  intros Hall j T s n HT N K Kt. destruct Hall as (HR0 & HR1 & HR2 & HK2 & HR3 & HX1 & HT0 & HH & HS).
  destruct HT as (t0 & R' & ET & Hev & HNZ & [u Hu] & Hs).
  set (E := 3 * x1 + 4). assert (HE : Nat.Even E) by apply even3p4, x1_even.
  set (L := T ++ [1]).
  assert (S1 : blk (S_l (j + 3) T) -->* blk (8 :: E :: 0 :: 2 :: repeat 2 j ++ 3 :: 0 :: L)).
  { unfold S_l. fold L. replace (j + 3) with (S (S (S j))) by lia.
    eapply evstep_trans; [apply (P0 HR0 0) |].
    apply progress_evstep. exact (HR1 x1 0 (2 :: repeat 2 j ++ 3 :: 0 :: L)). }
  set (bs := E :: 0 :: repeat 2 (S j)).
  assert (Hbs : Forall Nat.Even bs).
  { unfold bs. constructor; [exact HE |]. constructor; [exists 0; reflexivity |].
    apply Forall_forall. intros y Hy. apply repeat_spec in Hy. subst y. exists 1. reflexivity. }
  assert (HNZb : NZ bs).
  { unfold bs. apply NZ_cons; [apply NZ_cons; [apply NZ_rep2 | simpl; lia] | unfold E; lia]. }
  destruct (Clear HR0 8 bs (3 :: 0 :: L) ltac:(exists 4; reflexivity) Hbs HNZb ltac:(unfold bs, E; simpl; lia))
    as [C1 [Z1 Z2]].
  set (Z := clr 0 8 bs) in *.
  assert (Lbs : length bs = j + 3) by (unfold bs; simpl; rewrite repeat_length; lia).
  rewrite Lbs in C1, Z1.
  pose proof (Gok_all HR0 (j + 3) Z 1 (0 :: L) Z1 Z2) as G1.
  set (Z' := Gq (j + 3) Z) in G1.
  assert (HZ' : j + 5 <= Z') by (pose proof (Gq_ge_k2 (j + 3) Z); unfold Z'; lia).
  assert (HZ'e : Nat.Even Z') by (apply Gq_even; exact Z2).
  pose proof (HR3 (j + 3) Z' t0 (R' ++ [1]) ltac:(lia) ltac:(lia)) as R3.
  replace (j + 3 - 3) with j in R3 by lia.
  set (W := 3 * Z' + 6 - 2 * (j + 3)) in R3.
  exists (W :: t0 :: R'). split; [| split].
  - eapply evstep_trans; [exact S1 |].
    eapply evstep_trans; [exact C1 |].
    eapply evstep_trans; [apply progress_evstep; exact G1 |].
    unfold L. rewrite ET. apply progress_evstep. exact R3.
  - exists (W - 2), (t0 :: R'). split; [unfold W; f_equal; lia |].
    split; [| split; [| split; [exists ((W - 2) :: u); rewrite Hu; reflexivity | exact Hs]]].
    + constructor; [| rewrite ET in Hev; inversion Hev as [| ? ? [a Ha] Hev']; constructor; auto].
      * destruct HZ'e as [a Ha]. exists (3 * a + 3 - (j + 3)). unfold W. lia.
      * exists (a - 1). lia.
    + apply NZ_cons; [exact HNZ | unfold W; lia].
  - split; [rewrite ET;reflexivity|].
    constructor;[apply new_block;lia|].
    rewrite ET in Kt. eapply lower_front;[|exact Kt]. lia.
Qed.

Lemma rounds_upper : all_rules -> forall r j0 T s n, TI T s -> 8<=n -> 3*r+j0<=n -> small (cap n 6) T ->
  exists T', blk (S_l (3 * r + j0) T) -->* blk (S_l j0 T') /\ TI T' s /\ length T' = length T + r /\ small (cap n 6) T'.
Proof.
  intros Hall. induction r as [| r IH]; intros j0 T s n HT N K Kt.
  - exists T. split; [apply evstep_refl | split; [exact HT | split;[lia|exact Kt]]].
  - replace (3 * S r + j0) with ((3 * r + j0) + 3) by lia.
    destruct (round_upper Hall (3 * r + j0) T s n HT N ltac:(lia) Kt) as [T1 [R1 [HT1 [L1 U1]]]].
    destruct (IH j0 T1 s n HT1 N ltac:(lia) U1) as [T2 [R2 [HT2 [L2 U2]]]].
    exists T2. split; [eapply evstep_trans; eassumption | split; [exact HT2 | split;[lia|exact U2]]].
Qed.


Print Assumptions rounds_upper.
