(** Bounds on both sides of the final turn. Only the lengths of
    the symbolic stacks are evaluated, never their expansions. *)
From Budget Require Export Blocks.
From Five Require Export Passage.
Set Default Goal Selector "!".
Open Scope nat_scope.

Lemma population_length x : population x<=length x.
Proof.
 induction x as [|a x IH];[reflexivity|].
 change (sym_val (tb a)+population x<=S (length x)).
 destruct a;cbn [tb sym_val];lia.
Qed.
Lemma rep_length x n : length (rep x n)=length x*n.
Proof.
 induction n as [|n IH];[rewrite Nat.mul_0_r;reflexivity|].
 cbn [rep]. rewrite length_app, IH, Nat.mul_succ_r. lia.
Qed.
Lemma render_length b v t :
 (forall i, v i<=b+9) -> length (render v t)<=5*(b+9)*length t.
Proof.
 intro H. induction t as [|[a|k i] t IH].
 - rewrite Nat.mul_0_r. reflexivity.
 - cbn [render expand length]. rewrite length_app. change (length [a]) with 1. rewrite Nat.mul_succ_r. lia.
 - cbn [render expand]. rewrite length_app,rep_length.
   cbn [length]. rewrite Nat.mul_succ_r. specialize (H i).
   assert (K:length (unitBits k)<=5) by (destruct k;vm_compute;lia). nia.
Qed.
Lemma right_length b v t :
 (forall i, v i<=b+9) ->
 exists w, length w<=5*(b+9)*length t /\
     forall out, rightStack v t out = pr w out.
Proof.
 intro H. induction t as [|[a|k i] t (w & L & J)].
 - exists ([]:bits). split;[cbn;lia|reflexivity].
 - exists (a::w). split.
   + cbn [length]. rewrite Nat.mul_succ_r. lia.
   + intro out. cbn [rightStack pr]. rewrite J. reflexivity.
 - exists (rep (midBits k) (v i)++w). split.
   + rewrite length_app,rep_length. cbn [length]. rewrite Nat.mul_succ_r.
     specialize (H i). assert (K:length (midBits k)<=5) by (destruct k;vm_compute;lia). nia.
   + intro out. rewrite pr_cat,<-J. reflexivity.
Qed.
Lemma short_walk : exists l r, walk 90 last_start =
    Some (Cursor (bit false::bit false::bit true::l) r false gA) /\
    length l+length r<=160.
Proof. vm_compute. eexists;eexists. split;[reflexivity|cbn;lia]. Qed.
Lemma short_core b v :
 (forall i, v i<=b+9) ->
 exists x y, length x+length y<=5*(b+9)*160 /\
    forall out, pl blank (last_word v) <{{B}} out ==>
                test S1 (pl blank x) (pr y out).
Proof.
  intro G. destruct short_walk as (l & r & H & T).
  destruct (right_length b v r G) as (w & V & J).
  exists (render v (rev l)),w. split.
  - pose proof (render_length b v (rev l) G). rewrite length_rev in *. nia.
  - intro out.
  pose proof (walk_ok _ v out _ _ H) as U.
  unfold last_start in U. cbn [readCursor tq] in U.
  rewrite (left_render v (rev' final_tokens)) in U. unfold rev' in U.
  rewrite <- rev_alt,rev_involutive in U.
  cbn [leftStack expand pl tb] in U. rewrite (left_render v l),J in U.
  exact U.
Qed.


Lemma sweep_length b z v : below b v ->
  length (swept z v)<=(2*b+8)*length v.
Proof.
 intro H. induction H as [|a v A D IH].
 - rewrite Nat.mul_0_r. reflexivity.
 - cbn [swept length]. rewrite Nat.mul_succ_r. destruct (endV z v).
   + rewrite rep_length. change (length X) with 2. lia.
   + rewrite !length_app, rep_length. change (length X) with 2.
     change (length Vb) with 8. lia.
Qed.
Lemma compact b h z v :
 h<=b -> length v<=b -> below b v ->
 length (preserved h z v)<=2*b+10+(2*b+8)*b.
Proof.
 intros A B C. unfold preserved. rewrite !length_app,rep_length.
 change (length X) with 2. change (length Vb) with 8.
 change (length Jb) with 2. pose proof (sweep_length b z v C). nia.
Qed.
Print Assumptions short_core.
