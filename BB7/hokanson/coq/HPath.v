(** Growth, rebuild and the final four preparations. *)
From H7 Require Export HPrepare.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition body k v d := phase k v (t3 d).
Definition incr k v := (lev k v) @+ 3.
Fixpoint build (k:nat) (v:vec) (i:nat) : vec :=
 match i with
 | O => v
 | S j => incr (k+j) (build k v j)
 end.
Lemma build_0 : forall k v, build k v 0=v.
Proof. reflexivity. Qed.
Lemma build_s : forall k v i, build k v (S i)=incr (k+i) (build k v i).
Proof. reflexivity. Qed.
Global Opaque build.
Definition newvec k v := lev k (tl (lev k v) @+ 3).
Definition factor k v := lastv (lev k v).
Definition endvec k v := ((lev k v @+ 3) @+ 3).
Definition endscore k v := sigma (S (S k)) (Nat.iter 4 (lev (S (S k))) (endvec k v)).

Lemma incr_valid : forall k v, prep k v -> prep (S k) (incr k v).
Proof. intros. apply padd,all_valid,H. Qed.
Lemma build_valid : forall k v i, prep k v -> prep (k+i) (build k v i).
Proof.
  intros k v i H. induction i.
  - rewrite build_0,Nat.add_0_r. exact H.
  - rewrite build_s,Nat.add_succ_r. apply incr_valid;exact IHi.
Qed.
Lemma new_valid : forall k v, prep k v -> prep k (newvec k v).
Proof. intros. apply all_valid,pdrop,all_valid,H. Qed.

Lemma grow : forall k v d, prep k v -> d>=3 ->
   body k v (2+d) -->* body (S k) (incr k v) d.
Proof.
  intros k v d P Dp. unfold body. eapply evstep_trans;[apply prep_d;[assumption|lia]|].
  destruct (pv k _ (all_valid _ _ P)) as [N [_ H]].
  replace d with (3+(d-3)) by lia. exact (ready_large_term k _ (d-3) N H).
Qed.
Lemma grow_many : forall k v i d, prep k v -> d>=3 ->
   body k v (2*i+d) -->* body (k+i) (build k v i) d.
Proof.
  intros k v i. induction i;intros d P Dp.
  - rewrite build_0,Nat.add_0_r. done_h.
  - rewrite build_s,Nat.add_succ_r. replace (2*S i+d) with (2*i+(2+d)) by lia.
    eapply evstep_trans;[exact (IHi (2+d) P ltac:(lia))|].
    apply grow;[apply build_valid;assumption|assumption].
Qed.

Lemma rebuild : forall k v, prep k v ->
   body k v 3 -->* body k (newvec k v) (factor k v).
Proof.
  intros k v V. unfold body.
  pose proof (all_valid _ _ V) as J.
  destruct (pv k _ J) as [N [P H]].
  eapply evstep_trans;[apply prep_d;[assumption|lia]|].
  eapply evstep_trans;[exact (ready_rebuild k _ N H)|].
  pose proof (pdrop _ _ J) as Qp.
  eapply evstep_trans.
  - apply prep_X;[exact Qp|]. destruct (lastv (lev k v));[lia|eexists;reflexivity].
  - destruct (pv k _ (all_valid _ _ Qp)) as [N' [_ H']].
    exact (carry_dec k _ _ (S0 >> X zz) N' H' P).
Qed.

Lemma final_four : forall j v, j>=1 -> prep j v ->
   run_score (phase j v (t1 zz)) (sigma j (Nat.iter 4 (lev j) v)).
Proof.
  intros j v L V.
  pose proof (all_valid _ _ V) as A1.
  pose proof (all_valid _ _ A1) as A2.
  pose proof (all_valid _ _ A2) as A3.
  pose proof (all_valid _ _ A3) as A4.
  eapply htrans;[apply prep_X;[exact V|unfold startsX;unfold t1;eexists;reflexivity]|].
  eapply htrans;[apply ready_t1;apply (pv _ _ A1)|].
  eapply htrans;[apply natural_preparation;[exact A1|right;pose proof (lev_pen _ _ L V);lia]|].
  eapply htrans;[apply ready_t2;apply (pv _ _ A2)|].
  eapply htrans;[apply prep_d;[assumption|lia]|].
  eapply htrans;[apply ready_two;apply (pv _ _ A3)|].
  eapply htrans;[apply prep_X;[assumption|unfold startsX,t4,t1;eexists;reflexivity]|].
  apply ready_halt;apply (pv _ _ A4).
Qed.
Lemma finish_four : forall k v, prep k v ->
   run_score (body k v 4) (endscore k v).
Proof.
  intros k v P. pose proof (all_valid _ _ P) as J.
  unfold body. eapply htrans;[apply prep_d;[exact P|lia]|].
  eapply htrans;[apply ready_four;apply (pv _ _ J)|].
  apply final_four;[lia|apply padd,padd,J].
Qed.
