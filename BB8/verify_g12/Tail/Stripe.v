(** Every entry of an evaluated vector has a predictable residue.
    Distinct entries need not have the same exact power of two. *)
From G12 Require Export GResidue GEndpoint.
From GCert Require Export FinalCall.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque f Nat.iter pulse Qz Mz.

Fixpoint striped n (v:list nat) : Prop :=
  match n with
  | 0 => v=[]
  | S m => match v with [] => False | a::w => residueAt (S m) a /\ striped m w end
  end.
Lemma striped_len : forall n v, striped n v -> length v=n.
Proof.
  induction n;intros v H.
  - change (v=[]) in H. subst. reflexivity.
  - destruct v as [|a w];[contradiction|]. cbn [length]. f_equal. apply IHn,(proj2 H).
Qed.
Lemma striped_hd : forall j v, striped (S j) v -> residueAt (S j) (hd 0 v).
Proof. intros j [|a w] H;[contradiction|exact (proj1 H)]. Qed.
Lemma stripe_stitch : forall j v, length v=S j -> residueAt (S j) (hd 0 v) ->
    striped j (tl v) -> striped (S j) v.
Proof. intros j [|a w] L H T;[discriminate|exact (conj H T)]. Qed.
Lemma many2 : forall k x, 142<=k ->
    exists t:Z, (Z.of_nat (Nat.iter (S k) pulse x)=40*(Qz+Mz*t)-8)%Z.
Proof.
  intros k x K. rewrite Nat.iter_succ.
  replace k with (142+(k-142)) by lia. rewrite Nat.iter_add. apply pulse_many.
Qed.
Lemma striped_two : forall w, ginput w -> 284<=hd 0 w ->
   striped 2 (tl (f 2 w)).
Proof.
  intros w [[E A] H] K. apply Nat.even_spec in E. destruct E as [k E].
  assert (Y:hd 4 w=hd 0 w) by (destruct w;[cbn [hd] in K;lia|reflexivity]).
  assert (D:142<=k) by lia.
  rewrite f_positive by lia. rewrite (evalR_two w k E). cbn [tl striped].
  split;[|split;[|reflexivity]].
  - destruct (many2 k (hd 4 (tl (tl w))) D) as [t T]. exists t. lia.
  - destruct (many2 k (hd 4 (tl (tl (tl w)))-2) D) as [t T].
    exists t. rewrite Nat2Z.inj_add. lia.
Qed.
Lemma high_after : forall w, ginput w -> 284<=hd 0 (f 2 (prior 2 w)).
Proof.
  intros w W. unfold prior. rewrite <-Nat.iter_succ.
  eapply Nat.le_trans;[|apply high_two_input].
  - lia.
  - apply ginput_tl,ginput_tl,W.
  - lia.
Qed.
Lemma tail_expr : forall j w, ginput w ->
    tl (f (S j) w) = f j (f j (prior j w)).
Proof.
  intros j w [[_ L] _]. rewrite f_positive by lia. rewrite evalR_succ. cbn [tl].
  replace (hd 4 w+1) with (S (S (hd 4 w-1))) by lia. reflexivity.
Qed.
Lemma striped_tail : forall j w, 2<=j -> ginput w -> (j=2 -> 284<=hd 0 w) ->
    striped j (tl (f j w)).
Proof.
  induction j as [|j IH]; intros w J W A;[lia|].
  destruct (Nat.eq_dec (S j) 2) as [E|N].
  - inversion E. apply striped_two;[exact W|apply A;exact E].
  - apply stripe_stitch.
    + rewrite tail_expr by exact W. rewrite f_length. lia.
    + exact (residue_upper (S j) w ltac:(lia) W).
    + rewrite (tail_expr j w W). apply IH.
      * lia.
      * apply valid_input,f_valid,prior_valid,W.
      * intros ->. apply high_after,W.
Qed.

Lemma stripe_sum : forall n v, striped n v ->
    exists t:Z, (Z.of_nat (counterSum v)=Z.of_nat n*(40*Qz-Z.of_nat n-5)+Mz*t)%Z.
Proof.
  induction n as [|n IH];intros v V.
  - change (v=[]) in V. subst. exists 0%Z. cbn [counterSum fold_right]. ring.
  - destruct v as [|a w];[contradiction|].
    destruct (proj1 V) as [t T]. destruct (IH _ (proj2 V)) as [u U].
    exists (40*t+u)%Z. change (counterSum (a::w)) with (a+counterSum w). rewrite Nat2Z.inj_add,T,U,Nat2Z.inj_succ. ring.
Qed.

(** The invariant remembers all entries except the first. It survives
    pops at the front and addition of padding at the back. *)
Definition ordered (v:list nat) :=
  exists t p, v=t++repeat 4 p /\ (length t<=2 \/ striped (length t) t).
Lemma done_padding : forall p, ordered (repeat 4 p).
Proof. intros p. exists ([]:list nat),p. split;[reflexivity|left;cbn;lia]. Qed.
Lemma cut_one : forall w, ordered w -> ordered (tl w).
Proof.
  intros w [[|a t] [p [-> T]]].
  - destruct p;[apply (done_padding 0)|apply done_padding].
  - exists t,p. split;[reflexivity|]. cbn [length] in T. destruct T as [L|L].
    + left. lia.
    + right. exact (proj2 L).
Qed.
Lemma add_one : forall w, ordered w -> ordered (w++[4]).
Proof.
  intros w [t [p [-> T]]]. exists t,(S p). split;[|exact T].
  rewrite <-app_assoc. replace [4] with (repeat 4 1) by reflexivity.
  rewrite <-repeat_app. rewrite Nat.add_1_r. reflexivity.
Qed.
Lemma call_order : forall j v, valid v -> ordered (tl (f j v)).
Proof.
  intros j v V. exists (tl (f j v)),0. split;[rewrite app_nil_r;reflexivity|].
  assert (D:length (tl (f j v))=j).
  { pose proof (f_length j v) as L. destruct (f j v);cbn [tl length] in *;lia. }
  rewrite D.
  destruct (le_dec j 2) as [P|P];[left;assumption|right].
  apply striped_tail;[lia|apply valid_input,V|lia].
Qed.
Lemma init_order : ordered (tl commonV).
Proof.
  unfold commonV. apply call_order. apply f_valid.
  replace (tl thirdV++[4;4]) with ((tl thirdV++[4])++[4]) by (rewrite <-app_assoc;reflexivity).
  apply valid_pad_any,valid_pad. pose proof (proj1 first_fold) as V.
  destruct thirdV;[contradiction|exact (proj2 V)].
Qed.
Theorem live_order : forall l h z v, live l h z v -> ordered (tl v).
Proof.
  intros l h z v H. induction H as [|l z a v L IH N|l m x h z v L IH E U F|
    l m x h v L IH E U|l m h a v L IH E U].
  - exact init_order.
  - exact (cut_one _ IH).
  - destruct z;[|exact IH]. destruct v;[exfalso;exact (proj1 (live_sound _ _ _ _ L))|].
    exact (add_one _ IH).
  - apply call_order,(proj1 (live_sound _ _ _ _ L)).
  - rewrite Nat.add_1_r, Nat.iter_succ. apply call_order,iter_f_valid,valid_pad.
    exact (proj2 (proj1 (live_sound _ _ _ _ L))).
Qed.
Print Assumptions live_order.
