(** Exact differences in running time and score, including the last
    write. The hypothesis ends at the first failing probe. *)
From PairFive Require Export Tables.
From G12 Require GTimes.
From Coq Require Import List. Import ListNotations.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition population (x:bits) := count1 (map tb x).
Lemma count_app : forall x y, count1 (x++y) = count1 x + count1 y.
Proof.
  induction x as [|b x I]; intro y; [reflexivity|].
  cbn [app count1]. rewrite I. lia.
Qed.
Lemma count_rev : forall x, count1 (rev x) = count1 x.
Proof.
  induction x as [|b x I]; [reflexivity|].
  cbn [rev count1]. rewrite count_app,I. cbn [count1]. lia.
Qed.
Lemma population_cat : forall x y, population (x++y) = population x + population y.
Proof. intros. unfold population. rewrite map_app. apply count_app. Qed.
Lemma population_x : forall n, population (xr n)=n.
Proof.
  induction n as [|n I]; [reflexivity|].
  cbn [rep]. rewrite population_cat,I. reflexivity.
Qed.

Definition outer_write v := match v with Ref=>S0 | Ones=>S1 end.
Definition inner_write v := match v with Ref=>S1 | Ones=>S0 end.
Definition at_failure (l r:side) := test l (S1 >> S1 >> S1 >> S0 >> r).
Definition last_tape v (l r:side) :=
  move_right (r,S1,outer_write v >> inner_write v >> outer_write v >> S1 >> l).
Definition last_ones v := match v with Ref=>3 | Ones=>4 end.
Definition total v n k := finish v + before v n k.

Lemma final_ticks : forall v l r,
    Nat.iter (finish v) (tick (program v)) (active (named v (at_failure l r))) =
    Some (None,last_tape v l r).
Proof. intros [] l r;reflexivity. Qed.

Lemma final_count : forall v x y,
    ones (A,last_tape v (pl blank x) (pr y blank))
         (population x + population y + last_ones v).
Proof.
  intros v x y. unfold last_tape,population. rewrite pl_list,pr_list.
  pose proof (GTimes.shift_r_ones A (map tb y)
    (outer_write v::inner_write v::outer_write v::S1::rev (map tb x)) S1) as H.
  cbn [count1] in H. rewrite count_rev in H.
  replace (count1 (map tb x) + count1 (map tb y) + last_ones v) with
    (count1 (map tb y)+sym_val S1+
      (sym_val (outer_write v)+(sym_val (inner_write v)+
        (sym_val (outer_write v)+(sym_val S1+count1 (map tb x)))))) by
    (destruct v;cbn [last_ones outer_write inner_write sym_val];lia).
  exact H.
Qed.
Lemma before_count : forall v x y,
    ones (named v (at_failure (pl blank x) (pr y blank)))
         (population x + population y + 3).
Proof.
  intros v x y. exists (name v A),(S1::S1::S1::S0::map tb y),(rev (map tb x)),S0.
  split; [rewrite pl_list,pr_list;reflexivity|].
  unfold population. cbn [count1 sym_val]. rewrite count_rev. lia.
Qed.
Lemma last_steps : forall v x y n k,
    c0 -[parse (program v)]->> (before v n k) /
        named v (at_failure (pl blank x) (pr y blank)) ->
    run_Z (program v) (total v n k) (population x+population y+last_ones v).
Proof.
  intros v x y n k H. exists (last_tape v (pl blank x) (pr y blank)).
  split; [|apply final_count].
  unfold total. rewrite Nat.iter_add,(steps_tick _ _ _ _ H). apply final_ticks.
Qed.

Definition comparisons k t s :=
  run_Z g97875 (t+2*k) s /\ run_Z g101474 t (s+1).

Theorem compare_runs : forall k x y,
    route mode978 k Eblank (at_failure (pl blank x) (pr y blank)) ->
    exists t s, comparisons k t s /\ population y+1<s /\ s+1<t.
Proof.
  intros k x y H. unfold at_failure in H.
  destruct (before_all _ _ _ H) as [n J].
  assert (Runs : forall v,
      run_Z (program v) (total v n k) (population x+population y+last_ones v)).
  { intro v. apply last_steps,J. }
  exists (total Ones n k),(population x+population y+3). split.
  - split.
    + replace (total Ones n k+2*k) with (total Ref n k)
        by (unfold total,before,opening,cost,finish;lia).
      exact (Runs Ref).
    + replace (population x+population y+3+1) with (population x+population y+4) by lia.
      exact (Runs Ones).
  - assert (Empty:ones c0 0).
    { exists A,([]:list Sym),([]:list Sym),S0. split;reflexivity. }
    destruct (GTimes.steps_ones _ _ _ _ _ (J Ones) Empty) as [u [U B0]].
    pose proof (ones_unique _ _ _ U (before_count Ones x y)).
    unfold total,finish. lia.
Qed.
Print Assumptions compare_runs.
