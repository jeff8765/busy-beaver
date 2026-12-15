(** Every entry of the countdown vector has a predictable residue.
    Distinct entries need not have the same exact power of two. *)
From G12 Require Export GResidue ZResult.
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
Lemma many2 : forall k x, 14<=k ->
    exists t:Z, (Z.of_nat (Nat.iter (S k) pulse x)=40*(Qz+Mz*t)-8)%Z.
Proof.
  intros k x K. rewrite Nat.iter_succ.
  replace k with (14+(k-14)) by lia. rewrite Nat.iter_add. apply pulse_many.
Qed.
Lemma striped_two : forall w, ginput w -> 284<=hd 0 w ->
   striped 2 (tl (f 2 w)).
Proof.
  intros w [[E A] H] K. apply Nat.even_spec in E. destruct E as [k E].
  assert (Y:hd 4 w=hd 0 w) by (destruct w;[cbn [hd] in K;lia|reflexivity]).
  assert (D:14<=k) by lia.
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
Theorem striped_pair : forall j w, 3<=j -> valid w ->
    striped (S j) (f j (f j w)).
Proof.
  intros j w J W. apply stripe_stitch.
  - rewrite f_length. lia.
  - rewrite f_head by (try rewrite f_length;lia).
    apply residue_dec.
    + pose proof (second_min _ _ ltac:(exact (Nat.lt_le_trans 0 3 j ltac:(lia) J)) W). lia.
    + apply residue_upper;[exact J|apply valid_input,W].
  - apply striped_tail;[lia|apply valid_input,f_valid,W|lia].
Qed.
Lemma striped_pump : forall j v, valid v -> striped (S (j+3)) (pump j v).
Proof.
  intros j v V. apply striped_pair;[lia|apply f_valid,f_valid,swell_valid,V].
Qed.
Fixpoint sumv (v:list nat) :=
    match v with []=>0 | a::w=>a+sumv w end.
Lemma stripe_sum : forall n v, striped n v ->
    exists t:Z, (Z.of_nat (sumv v)=Z.of_nat n*(40*Qz-Z.of_nat n-5)+Mz*t)%Z.
Proof.
  induction n as [|n IH];intros v V.
  - change (v=[]) in V. subst. exists 0%Z. cbn [sumv]. ring.
  - destruct v as [|a w];[contradiction|].
    destruct (proj1 V) as [t T]. destruct (IH _ (proj2 V)) as [u U].
    exists (40*t+u)%Z. cbn [sumv]. rewrite Nat2Z.inj_add,T,U,Nat2Z.inj_succ. ring.
Qed.
Print Assumptions stripe_sum.
Print Assumptions striped_pair.
