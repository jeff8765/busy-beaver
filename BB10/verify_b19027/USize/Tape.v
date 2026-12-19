(** Bounds on both sides of the final turn. Only the lengths of
    the symbolic stacks are evaluated, never their expansions. *)
From UBudget Require Export Path.
From UCross Require Export Conventions.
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
Lemma compact b n h z v :
 n<=2*b+29 -> h<=b -> length v<=b -> below b v ->
 length (preserved n h z v)<=6*b+80+(2*b+8)*b.
Proof.
 intros N A B C. unfold preserved,xr. rewrite !length_app,!rep_length.
 change (length X) with 2. change (length Vb) with 8.
 change (length Jb) with 2. assert (L:length (midBits BP)<=5) by (vm_compute;lia).
 pose proof (sweep_length b z v C). nia.
Qed.

Lemma light_val b ns : light b ns -> forall i, valAt ns i <= b.
Proof.
 intros D. induction D as [|w ns W D IH];intros [|i];unfold valAt;cbn [nth];try lia.
 exact (IH i).
Qed.
Lemma light_power b ns : light b ns -> length (endpowers ns)<=5*(b+9)*160.
Proof.
 intros D. unfold endpowers.
 assert (X : length prefix_end<=160) by (vm_compute;lia).
 eapply Nat.le_trans;[|exact (Nat.mul_le_mono_l _ _ _ X)].
 apply render_length. intro i. pose proof (light_val _ _ D i). lia.
Qed.
Lemma light_tail b ns : light b ns -> tailcount ns <=2*b+29.
Proof. intro D. unfold tailcount. pose proof (light_val _ _ D 1). lia. Qed.
Print Assumptions light_power.
Print Assumptions light_tail.
