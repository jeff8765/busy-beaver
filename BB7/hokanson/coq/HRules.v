(** Derived tape rules. n and b in the statements are zero-based offsets. *)
From H7 Require Export HMask.
Set Default Goal Selector "!".
Open Scope nat_scope.
Definition large := Forall (le 3).
Notation "v @+ k" := (v ++ [k]) (at level 59, left associativity).

Lemma large_last : forall u k, large u -> 3<=k -> large (u @+ k).
Proof. unfold large. intros. apply Forall_app. split; [assumption|constructor;auto]. Qed.
Lemma large3 : forall u, large u -> large (3::u).
Proof. intros. constructor;auto. Qed.

Lemma push : forall v n r, stk v (xs (S n) (S0 >> S0 >> S0 >> X r)) -->*
   stk (v @+ S (S (S n))) r.
Proof. intros. unfold stk. rewrite mask_last. apply put_mask. Qed.

Lemma close_c : forall v n r, large v ->
   stk v (xs (S n) (S0 >> X r)) -->* enter (v @+ S (S (S n))) r.
Proof.
  intros. unfold stk. eapply evstep_trans; [apply a_cross|].
  do 5 hs. eapply evstep_trans; [exact (c_cross (S n) (mask v zz) (X (S0 >> r)))|].
  eapply evstep_trans; [apply c_all;exact H|]. unfold enter. rewrite word_cat,xs_snoc. done_h.
Qed.

Lemma shift_j : forall v n r, large v ->
   stk v (xs (S n) (S0 >> S0 >> X r)) -->*
   stk (3::v) (xs n (S0 >> S0 >> S0 >> r)).
Proof.
  intros. unfold stk at 1. eapply evstep_trans; [apply a_cross|].
  do 7 hs. eapply evstep_trans; [exact (j_cross (S n) (mask v zz) (S0 >> S0 >> S0 >> r))|].
  apply (j_all v (xs n (S0 >> S0 >> S0 >> r))). exact H.
Qed.

Lemma quick_c : forall v r, large v ->
   stk v (S0 >> S0 >> S0 >> r) -->* enter (v @+ 1) (X r).
Proof.
  intros. unfold stk. do 5 hs.
  eapply evstep_trans; [exact (c_all v (S0 >> X r) H)|].
  unfold enter. rewrite word_cat. done_h.
Qed.

Lemma quick_j : forall v r, large v ->
  stk v (S0 >> X r) -->* stk (3::v) r.
Proof. intros. unfold stk at 1. do 5 hs. exact (j_all v r H). Qed.

Definition t1 (r:side) := X (S0 >> X r).
Definition t2 := S0 >> S0 >> X (S0 >> X (S0 >> X zz)).
Definition t3 (n:nat) := xs n (S0 >> S0 >> X zz).
Definition t4 := t1 (S1 >> zz).

Lemma term7 : forall v n, large v ->
  stk v (xs (S n) zz) -->* stk (3::v) (xs n (S0 >> X (S0 >> X zz))).
Proof.
  intros. unfold stk at 1. eapply evstep_trans; [apply a_cross|].
  do 13 hs.
  eapply evstep_trans; [exact (j_cross (S n) (mask v zz) (S0 >> X (S0 >> X zz)))|].
  exact (j_all v (xs n (S0 >> X (S0 >> X zz))) H).
Qed.

Lemma term13 : forall v n, large v ->
  stk v (xs (S n) (S0 >> S0 >> S0 >> S0 >> X zz)) -->*
  enter (v @+ S (S (S n))) t2.
Proof.
  intros. unfold stk. eapply evstep_trans; [apply a_cross|].
  do 27 hs.
  eapply evstep_trans; [exact (c_cross (S n) (mask v zz) (X (S0 >> t2)))|].
  eapply evstep_trans; [apply c_all;exact H|]. unfold enter. rewrite word_cat,xs_snoc. done_h.
Qed.

Lemma term12 : forall v n, large v ->
  stk v (xs (S n) (S0 >> S0 >> t2)) -->*
  stk (3::v) (xs n (S0 >> t3 3)).
Proof.
  intros. unfold stk at 1. eapply evstep_trans; [apply a_cross|].
  do 17 hs.
  eapply evstep_trans; [exact (j_cross (S n) (mask v zz) (S0 >> t3 3))|].
  exact (j_all v (xs n (S0 >> t3 3)) H).
Qed.

Definition run_score (c:cfg) n := exists u, c -->* u /\ halted tmH u /\ ones u n.

Lemma htrans : forall c d n, c -->* d -> run_score d n -> run_score c n.
Proof. intros c d n H [u [J K]]. exists u. split; [eapply evstep_trans;eassumption|exact K]. Qed.

Fixpoint total (v:list nat) :=
  match v with [] => O | a::b => a + total b end.
Lemma total_cat : forall u v, total (u++v)=total u+total v.
Proof. induction u; intros; cbn [total app]; [reflexivity|rewrite IHu;lia]. Qed.

Definition side_counted (l:side) n :=
  exists w, l = w *> zz /\ count1 w = n.

Lemma ys_count : forall k l n, side_counted l n -> side_counted (ys k l) (2*k+n).
Proof.
  induction k; intros l n H.
  - exact H.
  - destruct (IHk l n H) as [w [H1 H2]].
    exists (S1::S1::w). cbn [ys Str_app count1 sym_val]. rewrite H1. split;[reflexivity|lia].
Qed.

Lemma mask_count : forall v l n, side_counted l n ->
  side_counted (mask v l) (2*total v+n).
Proof.
  induction v as [|k v IH]; intros l n H.
  - exact H.
  - destruct (ys_count k l n H) as [w [H1 H2]].
    cbn [total mask]. replace (2*(k+total v)+n) with (2*total v+(2*k+n)) by lia.
    apply IH. exists (S0::w). cbn [Str_app count1 sym_val]. rewrite H1. auto.
Qed.

Lemma term_halt : forall v n,
  run_score (stk v (xs (S n) (S0 >> S0 >> S0 >> S0 >> X (S1 >> zz))))
            (2*total v + 2*S n + 6).
Proof.
  intros. unfold stk.
  eapply htrans; [apply a_cross|].
  exists ((S1 >> S1 >> S0 >> S1 >> S1 >> S1 >> ys (S n) (mask v zz)) {{E}}> (S1 >> zz)).
  split; [do 6 hs;done_h|].
  split; [reflexivity|].
  assert (Z : side_counted zz 0) by (exists (@nil Sym);split;reflexivity).
  destruct (ys_count (S n) _ _ (mask_count v _ _ Z)) as [w [H1 H2]].
  exists E, (S1::S1::S0::S1::S1::S1::w), (@nil Sym), S1.
  rewrite H1. split; [reflexivity|cbn [count1 sym_val];lia].
Qed.
