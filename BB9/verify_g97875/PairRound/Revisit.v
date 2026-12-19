(** A second precision recovery. The first one retains the derivative
    rows and reserves an extra factor of M in the common modulus. *)
From PairRound Require Export Entrance.
Set Default Goal Selector "!".
Open Scope Z_scope.
Local Opaque Nat.iter f big pulse Nat.pow evalR Z.pow Q0 factorM.

Lemma combine_triple x :
 (2^5409|x) -> (3^1053|x) -> (5^3153|x) ->
 (factorM*factorM*factorM|x).
Proof.
 intros A B C.
 assert (L:(factorM|x)).
 { apply combine_full;[eapply power_lower;[|exact A] |eapply power_lower;[|exact B] |
                       eapply power_lower;[|exact C]];split;vm_compute;discriminate. }
 destruct L as [y ->]. rewrite Z.mul_comm in A,B,C.
 apply Z.mul_divide_mono_r,combine_double.
 - apply (cancel_part _ _ 3606 y part2 ltac:(vm_compute;discriminate) A).
 - apply (cancel_part _ _ 702 y part3 ltac:(vm_compute;discriminate) B).
 - apply (cancel_part _ _ 2102 y part5 ltac:(vm_compute;discriminate) C).
Qed.
Lemma close_triple x y :
 near 256 x -> near 256 y -> (factorM*factorM*factorM|x-y).
Proof.
 intros A B. apply combine_triple.
 - eapply power_lower;[|exact (diff_div _ _ _ _ (at2 A) (at2 B))]. split;vm_compute;discriminate.
 - eapply power_lower;[|exact (diff_div _ _ _ _ (at3 A) (at3 B))]. split;vm_compute;discriminate.
 - eapply power_lower;[|exact (diff_div _ _ _ _ (at5 A) (at5 B))]. split;vm_compute;discriminate.
Qed.
Lemma triple_center u E G :
 long5 -> healthy E -> history u E G ->
 exists q,congr prim q Q0 /\ centered G (upto E) (factorM*factorM*factorM) q.
Proof.
 intros M A P.
 assert (D0:(256<=current E)%nat).
 { eapply Nat.le_trans;[|exact (coarse_age E (upto E) A (N.le_refl _))]. apply Nat2Z.inj_le. rewrite large_10k. vm_compute;discriminate. }
 pose proof (beyond_entry u E G 256 M P D0) as X.
 destruct (N.lt_ge_cases (upto E) (upto G)) as [D|D].
 - exists (weight (table G) (N.succ (upto E))). split.
   + apply near_mod. apply (beyond_entry _ _ _ O M P (Nat.le_0_l _));lia.
   + intros i L. apply close_triple;apply X;lia.
 - exists Q0. split.
   + unfold congr;rewrite Z.sub_diag. apply fits_zero.
   + intros i L. exfalso;lia.
Qed.

Lemma cat_raised u E F G : history u E F -> history u (raised F) G -> history u E G.
Proof.
 intros A [X Y Z0]. apply (combine_history _ _ _ O (fun _=>0) _ A). constructor;assumption.
Qed.
Lemma stronger F H y : cond F (H*factorM) y -> cond (raised F) H y.
Proof. intro L. exact L. Qed.
Lemma second_ready u w v b F G p :
 long5 -> healthy (boundary_env w v b) -> matches p v b -> contains prim p=true ->
 progress moving u (boundary_env w v b) F -> progress moving u (raised F) G ->
 can_refresh G p.
Proof.
 intros M A B D X Y. pose proof (progress_history _ _ _ _ X) as P.
 pose proof (progress_history _ _ _ _ Y) as T.
 pose proof (hist_ext P) as J. pose proof (hist_ext T) as L.
 cbn [raised upto table] in L.
 destruct (triple_center _ _ _ M A (cat_raised _ _ _ _ P T)) as (q & U & C).
 exists (initial_values v b q). split;[|exact (initial_integral _ _ _ _ B D U)].
 eapply moving_input with (c:=q);[exact Y| |reflexivity|].
 - apply stronger.
   apply (moving_values _ _ _ _ _ _ _ X).
   intros i I. unfold weight. rewrite <- (ext_eq L i (proj2 I)).
   apply C. pose proof (ext_ge L). cbn [boundary_env upto]. lia.
 - intros i I. cbn [raised upto] in I.
   eapply Z.divide_trans;[apply Z.divide_factor_l|apply C].
   pose proof (ext_ge J);lia.
Qed.
Print Assumptions second_ready.
