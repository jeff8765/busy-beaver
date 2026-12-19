(** The terminal turn of the 140-fold machine. An arbitrarily long
    X-run is crossed unchanged before the final nineteen instructions. *)
From Five Require Export Entry.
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


Definition ending := [true;false;false;false;true;true;false;true;true;false;true;false;true;false;true;false;true;true;false].
Definition last_word x n := x ++ ending ++ xr n ++ P.
Definition at_failure (x y:bits) :=
  pl blank (x++ending) <{{B}} pr y blank.
Definition last_tape l r :=
  move_right (pr [false;false;true;true;false;true;true;true;false;true;false;true;false;false;true;true;true;false] r,S1,l).

Lemma final_ticks : forall x y,
    Nat.iter 19 (tick b19027) (active (named (at_failure x y))) =
    Some (None,last_tape (pl blank x) (pr y blank)).
Proof. intros x y. unfold at_failure. rewrite pl_cat. reflexivity. Qed.

Lemma final_count : forall x y,
    ones (A,last_tape (pl blank x) (pr y blank)) (population x+population y+11).
Proof.
  intros x y. unfold last_tape,population. rewrite pl_list,(pr_list blank y).
  pose proof (GTimes.shift_r_ones A (S0::S0::S1::S1::S0::S1::S1::S1::S0::S1::S0::S1::S0::S0::S1::S1::S1::S0::map tb y)
    (rev (map tb x)) S1) as H.
  cbn [count1 sym_val] in H. rewrite count_rev in H.
  replace (count1 (map tb x)+count1 (map tb y)+11) with
    (S (S (S (S (S (S (S (S (S (S (count1 (map tb y)))))))))))+1+count1 (map tb x)) by lia.
  exact H.
Qed.

Lemma before_count : forall x y,
    ones (named (at_failure x y)) (population x+population y+10).
Proof.
  intros x y. exists F,(map tb y),(S1::S1::S0::S1::S0::S1::S0::S1::S0::S1::S1::S0::S1::S1::S0::S0::S0::S1::rev (map tb x)),S0.
  split.
  - unfold at_failure. rewrite pl_cat,(pl_list blank x),(pr_list blank y). reflexivity.
  - unfold population. cbn [count1 sym_val]. rewrite count_rev. lia.
Qed.
Theorem complete_turn : forall k x y,
    route mode140 k checkpoint (at_failure x y) ->
    exists t s, run_Z b19027 t s /\ population y+1<s /\ s+1<t.
Proof.
  intros k x y H. destruct (before_all _ _ H) as [n J].
  exists (19+n),(population x+population y+11). split.
  - exists (last_tape (pl blank x) (pr y blank)).
    split; [|apply final_count].
    rewrite Nat.iter_add,(steps_tick _ _ _ _ J). apply final_ticks.
  - assert (Empty:ones c0 0).
    { exists A,([]:list Sym),([]:list Sym),S0. split;reflexivity. }
    destruct (GTimes.steps_ones _ _ _ _ _ J Empty) as [u [U B0]].
    pose proof (ones_unique _ _ _ U (before_count x y)). lia.
Qed.

Definition preserved n h z v := xr n ++ midBits BP ++ xr (h-1) ++ Vb ++ swept z v ++ Jb.
Lemma preserved_size : forall n h z v, h+4<=population (preserved n h z v).
Proof.
  intros. unfold preserved. rewrite !population_cat,!population_x.
  change (population Vb) with 5. change (population Jb) with 1. lia.
Qed.
Theorem terminal : forall k p n h z v, 2<=h -> valid v ->
    route mode140 k checkpoint (DD (pl blank (last_word p n)) h z v) ->
    exists t s, run_Z b19027 t s /\ h+1<s /\ s+1<t.
Proof.
  intros k p n h z v H V R0.
  assert (T : route mode140 k checkpoint (at_failure p (preserved n h z v))).
  { unfold DD,dword in R0. rewrite app_assoc,pl_cat in R0.
    eapply rt_post; [exact R0|].
    eapply evstep_trans; [apply bounce|].
    eapply evstep_trans; [apply back_body,(valid_ready z v V)|].
    eapply evstep_trans; [apply back_block;lia|].
    unfold last_word,at_failure,preserved.
    rewrite (app_assoc p ending),pl_cat.
    rewrite !pr_cat. rewrite <- (pr_cat (xr n) (midBits BP)).
    apply (back_cat B _ _ _ _ (back_rep B X X back_X n) back_P). }
  destruct (complete_turn _ _ _ T) as [t [s [J [L0 D0]]]].
  exists t,s. split; [exact J|]. pose proof (preserved_size n h z v). lia.
Qed.
Print Assumptions terminal.
