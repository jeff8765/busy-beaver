(** Counters are stored in reverse order. Index k denotes dimension k+1. *)
From H7 Require Export HRules.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition front (k:nat) v := repeat 3 k ++ rev v.
Definition phase k v t := enter (front (S k) v) t.
Definition ready k v t :=
  stk (front k (tl v)) (xs (Nat.pred (hd 0 v)) (S0 >> S0 >> t)).
Definition lastv (v:list nat) := hd 0 v.

Lemma f_succ : forall k v, front (S k) v=3::front k v.
Proof. reflexivity. Qed.
Lemma f_cons : forall k z v, front k (z::v)=front k v @+ z.
Proof. intros. unfold front. cbn [rev]. rewrite app_assoc. reflexivity. Qed.
Lemma f_more : forall k v, front k (v @+ 3)=front (S k) v.
Proof.
  intros. unfold front. rewrite rev_app_distr. change (repeat 3 k ++ [3] ++ rev v = repeat 3 (S k) ++ rev v).
  rewrite app_assoc. replace (repeat 3 k ++ [3]) with (repeat 3 (S k)); [reflexivity|].
  induction k; [reflexivity|]. cbn [repeat app] in *. f_equal. exact IHk.
Qed.
Lemma f_large : forall k v, large v -> large (front k v).
Proof.
  intros k v H. induction k; [unfold front;cbn [repeat app];apply Forall_rev;exact H|].
  apply large3. exact IHk.
Qed.

Lemma phase_split : forall k q p v r,
  phase (S k) (q::p::v) r =
  phase k (v @+ 3) (xs p (S0 >> xs q (S0 >> r))).
Proof.
  intros. unfold phase, enter. rewrite !f_cons,f_more,!word_cat. reflexivity.
Qed.

Lemma ready_step : forall k v b r, v<>[] -> large v ->
  ready k v (xs (S (S (S b))) r) -->* stk (front (S k) v) (xs (S b) r).
Proof.
  intros k v b r N H. destruct v as [|z v];[contradiction|].
  inversion H as [|? ? Z L];subst. destruct z as [|[|[|z]]];try lia.
  unfold ready. cbn [hd tl Nat.pred]. rewrite f_cons,f_succ.
  eapply evstep_trans;[apply (shift_j _ (S z) (xs (S (S b)) r));apply f_large;exact L|].
  exact (push (3::front k v) z (xs (S b) r)).
Qed.

Lemma carry_dec : forall k v p r, v<>[] -> large v -> p>=3 ->
  ready k v (xs p (S0 >> X r)) -->* phase k v (xs p (S0 >> r)).
Proof.
  intros k v p r N H Qp. destruct p as [|[|[|p]]];try lia.
  eapply evstep_trans;[apply ready_step;assumption|].
  eapply evstep_trans;[apply close_c;apply f_large;assumption|].
  unfold phase,enter. rewrite word_cat. done_h.
Qed.
Lemma carry_up : forall k v p t, v<>[] -> large v -> p>=4 ->
  ready k v (xs p (S0 >> S0 >> t)) -->* ready (S k) (Nat.pred p::v) t.
Proof.
  intros k v p t N H Qp. destruct p as [|[|[|[|p]]]];try lia.
  exact (ready_step k v (S p) (S0 >> S0 >> t) N H).
Qed.
Lemma carry_three : forall k v r, v<>[] -> large v ->
  ready k v (xs 3 (S0 >> S0 >> X r)) -->* phase (S k) (1::v) (X r).
Proof.
  intros. eapply evstep_trans; [apply ready_step;assumption|].
  eapply evstep_trans; [apply (shift_j _ 0 r);apply f_large;assumption|].
  unfold phase. rewrite f_cons. exact (quick_c _ r (f_large (S (S k)) v H0)).
Qed.

Lemma base_moves : forall y x t,
  enter [S (S (S x));y] t -->* enter [S (S (S (2*y+x)));0] t.
Proof.
  induction y;intros x t;[done_h|].
  eapply evstep_trans; [apply (close_c [] (S (S x)) (xs y (S0 >> t)));constructor|].
  replace (2*S y+x) with (2*y+S (S x)) by lia.
  exact (IHy (S (S x)) t).
Qed.
Lemma carry_one : forall q t,
  phase 0 [q] t -->* ready 0 [2*q+4] t.
Proof.
  intros. eapply evstep_trans;[exact (base_moves q 0 t)|].
  unfold ready. cbn [tl hd].
  replace (Nat.pred (2*q+4)) with (S (S (S (2*q+0)))) by lia.
  done_h.
Qed.

(** Terminal rules with the true blank right background. *)
Lemma zz_cons : S0 >> zz = zz.
Proof. symmetry. apply const_unfold. Qed.

Lemma close_blank : forall v, large v -> stk v zz -->* enter (v @+ 1) (X zz).
Proof. intros. pose proof (quick_c v zz H) as Z. rewrite !zz_cons in Z. exact Z. Qed.

Lemma ready_large_term : forall k v d, v<>[] -> large v ->
  ready k v (t3 (5+d)) -->* phase (S k) (v @+ 3) (t3 (3+d)).
Proof.
  intros k v d N H.
  eapply evstep_trans; [exact (ready_step k v (2+d) (S0 >> S0 >> X zz) N H)|].
  eapply evstep_trans; [apply (shift_j _ (2+d) zz);repeat apply large3;apply f_large;exact H|].
  rewrite !zz_cons.
  eapply evstep_trans; [apply (term7 _ (1+d));repeat apply large3;apply f_large;exact H|].
  eapply evstep_trans; [apply (close_c _ d (S0 >> X zz));repeat apply large3;apply f_large;exact H|].
  unfold phase,enter. rewrite word_cat,f_more. done_h.
Qed.

Lemma ready_rebuild : forall k v, v<>[] -> large v ->
  ready k v (t3 3) -->*
    phase k (tl v @+ 3) (xs (lastv v) (S0 >> X (S0 >> X zz))).
Proof.
  intros k v N H.
  eapply evstep_trans; [exact (ready_step k v 0 (S0 >> S0 >> X zz) N H)|].
  eapply evstep_trans;[apply (shift_j _ 0 zz);repeat apply large3;apply f_large;exact H|].
  try rewrite !zz_cons.
  eapply evstep_trans; [apply close_blank;repeat apply large3;apply f_large;exact H|].
  destruct v as [|z v];[contradiction|].
  unfold phase,enter,lastv. cbn [tl hd]. rewrite f_more, <- f_succ,f_cons,!word_cat. done_h.
Qed.

Lemma ready_four : forall k v, v<>[] -> large v ->
  ready k v (t3 4) -->* phase (S (S k)) ((v @+ 3) @+ 3) (t1 zz).
Proof.
  intros k v N H.
  eapply evstep_trans; [exact (ready_step k v 1 (S0 >> S0 >> X zz) N H)|].
  eapply evstep_trans; [apply (shift_j _ 1 zz);repeat apply large3;apply f_large;exact H|].
  rewrite !zz_cons.
  eapply evstep_trans; [apply (term7 _ 0);repeat apply large3;apply f_large;exact H|].
  eapply evstep_trans; [apply (quick_j _ (S0 >> X zz));repeat apply large3;apply f_large;exact H|].
  eapply evstep_trans; [apply (quick_j _ zz);repeat apply large3;apply f_large;exact H|].
  try rewrite !zz_cons.
  eapply evstep_trans; [apply close_blank;repeat apply large3;apply f_large;exact H|].
  unfold phase,enter. rewrite word_cat,!f_more. done_h.
Qed.

Lemma ready_two : forall k v, v<>[] -> large v ->
  ready k v (t3 2) -->* phase k v t4.
Proof.
  intros k v N H.
  destruct v as [|z v];[contradiction|]. inversion H as [|? ? Hz Hv];subst.
  destruct z as [|[|[|z]]];try lia.
  unfold ready,t3. cbn [hd tl Nat.pred].
  (* With d=2 there is just enough tape for the first separator push. *)
  eapply evstep_trans; [apply (shift_j _ (S z) (X (S0 >> S0 >> X zz)));apply f_large;exact Hv|].
  eapply evstep_trans; [apply (push _ z (S0 >> S0 >> X zz))|].
  rewrite <- f_succ, <- f_cons.
  eapply evstep_trans; [apply (quick_c _ (S1 >> zz));repeat apply large3;apply f_large;exact H|].
  unfold phase,enter. rewrite word_cat. done_h.
Qed.

Lemma ready_t1 : forall k v, v<>[] -> large v ->
  ready k v (t1 zz) -->* phase k v t2.
Proof.
  intros k v N H. destruct v as [|z v];[contradiction|]. inversion H as [|? ? Hz Hv];subst.
  destruct z as [|[|[|z]]];try lia.
  unfold ready,t1. cbn [hd tl Nat.pred].
  eapply evstep_trans; [apply (shift_j _ (S z) (S0 >> X zz));apply f_large;exact Hv|].
  unfold phase. rewrite f_cons,f_succ. apply term13. apply large3,f_large,Hv.
Qed.

Lemma ready_t2 : forall k v, v<>[] -> large v ->
  ready k v t2 -->* phase k v (t3 2).
Proof.
  intros k v N H. destruct v as [|z v];[contradiction|]. inversion H as [|? ? Hz Hv];subst.
  destruct z as [|[|[|z]]];try lia.
  unfold ready. cbn [hd tl Nat.pred].
  eapply evstep_trans; [apply term12;apply f_large;exact Hv|].
  eapply evstep_trans; [apply (close_c _ z (t3 2));apply large3,f_large,Hv|].
  unfold phase. rewrite f_cons. done_h.
Qed.

Lemma total_front : forall k v, total (front k v) = 3*k+total v.
Proof.
  intros k v. induction k.
  - induction v;[reflexivity|]. rewrite f_cons,total_cat. cbn [total]. lia.
  - rewrite f_succ. cbn [total]. lia.
Qed.
Definition sigma k v := 6*S k + 2*total v + 2.

Lemma ready_halt : forall k v, v<>[] -> large v ->
  run_score (ready k v t4) (sigma k v).
Proof.
  intros k v N H. destruct v as [|z v];[contradiction|]. inversion H as [|? ? Hz Hv];subst.
  destruct z as [|[|[|z]]];try lia.
  unfold ready,t4,t1. cbn [hd tl Nat.pred].
  eapply htrans; [apply (shift_j _ (S z) (S0 >> X (S1 >> zz)));apply f_large;exact Hv|].
  rewrite <- f_succ. unfold sigma. cbn [total].
  replace (6*S k+2*(S (S (S z))+total v)+2) with
     (2*total (front (S k) v)+2*S z+6) by (rewrite total_front;lia).
  apply term_halt.
Qed.
