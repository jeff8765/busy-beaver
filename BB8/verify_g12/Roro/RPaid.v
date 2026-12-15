(** A compositional time bound using the mass of the block list. The
    unprocessed right suffix may be arbitrary, with a specified weight d. *)
From Roro Require Export RSweep RMath.
From Coq Require Export Wf_nat.
Import ListNotations.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Definition node := ((Q*tape)*nat)%type.
Definition budget (x:nat) := x*x*1000.
Definition paid (a b:node) := exists k, multistep tm k (fst a) (fst b) /\
   k + budget (snd a) <= budget (snd b).
Notation "a '==p>' b" := (paid a b) (at level 40).
Definition snap r d l : node := (frame l r,3+list_sum l+d).
Definition view := snap (const S0) 0.
Definition start : node := (c0,0).

Lemma paid_refl : forall a, a ==p> a.
Proof. intros. exists 0. split;constructor. Qed.
Lemma paid_trans : forall a b c, a ==p> b -> b ==p> c -> a ==p> c.
Proof.
  intros a b c [k [R P]] [l [S U]]. exists (k+l).
  split;[eapply multistep_trans;eassumption|lia].
Qed.
Lemma pay_for : forall a b x, fst a ==[pulse x]=> fst b ->
  snd a+(x+1)<=snd b -> a ==p> b.
Proof.
  intros a b x [k [R P]] H. exists k. split;[exact R|].
  pose proof (Nat.mul_le_mono _ _ _ _ H H). unfold budget,pulse in *. nia.
Qed.

Lemma sum_rep : forall x n, list_sum (repeat x n)=x*n.
Proof. intros x n. induction n;[simpl;lia|]. change (x+list_sum (repeat x n)=x*S n). lia. Qed.
Lemma sum_cons : forall x l, list_sum (x::l)=x+list_sum l.
Proof. reflexivity. Qed.
Ltac addmass :=
  repeat first [rewrite sum_cons|rewrite list_sum_app|rewrite sum_rep];
  change (list_sum []) with 0;lia.

Section Tail.
Variable right : side.
Variable weight : nat.
Local Notation nodeL := (snap right weight).
Definition paid_R0 : Prop := forall i x d R, i<=x ->
  nodeL (x :: repeat 0 i ++ (d+2) :: R) ==p> nodeL (repeat 2 i ++ (3*x+6-2*i) :: d :: R).
Theorem pay_R0 : paid_R0.
Proof.
  intros i x d R H. eapply pay_for with (x:=x).
  - apply time_R0,H.
  - cbn [snap snd]. addmass.
Qed.

Definition p_Gok_prop (n : nat) : Prop := forall X d rest, n <= X -> Nat.Even X ->
  nodeL (X :: repeat 0 n ++ (d + 2) :: rest) ==p> nodeL (Gq n X :: repeat 0 n ++ d :: rest).

Lemma p_iterG : forall n, p_Gok_prop n -> forall k X rest, n <= X -> Nat.Even X ->
  nodeL (X :: repeat 0 n ++ (2 * k) :: rest) ==p> nodeL (iter k (Gq n) X :: repeat 0 n ++ 0 :: rest).
Proof.
  intros n Hn. induction k as [| k IH]; intros X rest HX HE.
  - rewrite Nat.mul_0_r. apply paid_refl.
  - replace (2 * S k) with (2 * k + 2) by lia.
    eapply paid_trans; [apply Hn; assumption |].
    rewrite iter_S'. apply IH.
    + pose proof (Gq_id n X). lia.
    + apply Gq_even. exact HE.
Qed.

Lemma p_Clear_gen : forall n, (forall k, k < n -> p_Gok_prop k) ->
  forall bs p acc rest, p + length bs <= n -> Forall Nat.Even bs -> Nat.Even acc -> okF p acc bs ->
  nodeL (acc :: repeat 0 p ++ bs ++ rest) ==p> nodeL (clr p acc bs :: repeat 0 (p + length bs) ++ rest).
Proof.
  intros n Hn. induction bs as [| b bs IH]; intros p acc rest Hlen Hev Ha Hok.
  - rewrite app_nil_l, Nat.add_0_r. apply paid_refl.
  - inversion Hev as [| ? ? [k Hk] Hev']. subst b.
    destruct Hok as [Hside Hok]. rewrite clr_cons, half2. rewrite half2 in Hok.
    replace (p + length (2 * k :: bs)) with (S p + length bs) by (simpl; lia).
    simpl in Hlen. rewrite <- app_comm_cons.
    destruct k as [| k'].
    + simpl iter. rewrite Nat.mul_0_r, repeat_S_app. apply IH; auto. lia.
    + eapply paid_trans.
      { apply p_iterG; [apply Hn; lia | apply Hside; lia | exact Ha]. }
      rewrite repeat_S_app. apply IH; auto.
      * lia.
      * apply iter_pres; [apply Gq_even | exact Ha].
Qed.

Lemma p_Gok_all : paid_R0 -> forall n, p_Gok_prop n.
Proof.
  intros HR0. induction n as [n IHn] using lt_wf_ind.
  destruct n as [| n'].
  - intros X d rest HX HE. pose proof (HR0 0 X d rest (Nat.le_0_l X)) as R.
    rewrite Gq_0. replace (3 * X + 6 - 2 * 0) with (3 * X + 6) in R by lia. exact R.
  - intros X d rest HX HE. pose proof (HR0 (S n') X d rest HX) as R.
    set (V := 3 * X + 6 - 2 * S n') in R.
    eapply paid_trans; [exact R |].
    assert (Hc := p_Clear_gen (S n') IHn (repeat 2 n' ++ [V]) 0 2 (d :: rest)).
    rewrite <- app_assoc in Hc. simpl app in Hc.
    rewrite length_app, repeat_length in Hc. simpl length in Hc.
    rewrite clr_app_last, clr_rep2, repeat_length in Hc. simpl in Hc.
    rewrite Gq_S. replace (S (n' + 1)) with (S (S n')) in Hc by lia.
    replace (n' + 1) with (S n') in Hc by lia.
    apply Hc.
    + lia.
    + apply Forall_app. split.
      * apply Forall_forall. intros y Hy. apply repeat_spec in Hy. subst y. exists 1. reflexivity.
      * constructor; [| constructor]. destruct HE as [a Ha]. exists (3 * a + 3 - S n'). unfold V. lia.
    + exists 1. reflexivity.
    + apply okF_app_last; [apply okF_rep2 |]. intros _.
      rewrite clr_rep2, repeat_length. pose proof (Hq_ge n'). simpl. lia.
Qed.

Theorem p_Clear : paid_R0 -> forall x bs rest, Nat.Even x -> Forall Nat.Even bs -> NZ bs ->
  (hd 1 bs = 0 -> 1 <= x) ->
  nodeL (x :: bs ++ rest) ==p> nodeL (clr 0 x bs :: repeat 0 (length bs) ++ rest) /\
  length bs <= clr 0 x bs /\ Nat.Even (clr 0 x bs).
Proof.
  intros HR0 x bs rest Hx Hev HNZ Hh.
  destruct (okF_NZ bs 0 x Hev HNZ (Nat.le_0_l x) Hh) as [Hok Hlen].
  split; [| split; [exact Hlen | apply clr_even; exact Hx]].
  apply (p_Clear_gen (length bs) (fun k _ => p_Gok_all HR0 k) bs 0 x rest (le_n _) Hev Hx Hok).
Qed.

Theorem p_Clear_top : paid_R0 -> forall x pre rest, Nat.Even x -> Forall Nat.Even pre -> NZ (pre ++ [2]) ->
  (hd 1 (pre ++ [2]) = 0 -> 1 <= x) ->
  exists z, length pre <= z /\
  nodeL (x :: (pre ++ [2]) ++ rest) ==p> nodeL (Gq (length pre) z :: repeat 0 (S (length pre)) ++ rest).
Proof.
  intros HR0 x pre rest Hx Hev HNZ Hh.
  assert (Hev2 : Forall Nat.Even (pre ++ [2])).
  { apply Forall_app. split; [exact Hev | constructor; [exists 1; reflexivity | constructor]]. }
  destruct (p_Clear HR0 x (pre ++ [2]) rest Hx Hev2 HNZ Hh) as [Hrun _].
  rewrite clr_app_last, length_app in Hrun. simpl in Hrun.
  assert (Hpre : length pre <= clr 0 x pre).
  { destruct pre as [| b pre'].
    - simpl. lia.
    - apply (okF_NZ (b :: pre') 0 x Hev (NZ_app_l _ _ HNZ) (Nat.le_0_l x)).
      intros E. apply Hh. simpl in *. exact E. }
  exists (clr 0 x pre). split; [exact Hpre |].
  replace (length pre + 1) with (S (length pre)) in Hrun by lia. exact Hrun.
Qed.

Lemma p_R0_iter : paid_R0 -> forall k x c rest,
  nodeL (x :: (c + 2 * k) :: rest) ==p> nodeL (iter k (Gq 0) x :: c :: rest).
Proof.
  intros HR0. induction k as [| k IH]; intros x c rest.
  - rewrite Nat.mul_0_r, Nat.add_0_r. apply paid_refl.
  - replace (c + 2 * S k) with ((c + 2 * k) + 2) by lia.
    pose proof (HR0 0 x (c + 2 * k) rest (Nat.le_0_l x)) as R.
    replace (3 * x + 6 - 2 * 0) with (Gq 0 x) in R by (rewrite Gq_0; lia).
    eapply paid_trans; [apply R |].
    rewrite iter_S'. apply IH.
Qed.

End Tail.
