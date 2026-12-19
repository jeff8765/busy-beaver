(** Repeated precision recovery during a passage.
    The entries of a bank remain affine in the original five arguments.
    Each checkpoint uses one copy of M in the divisibility condition.
    All new weights can be taken at a common centre modulo M^8. *)
From PairRound Require Export Staged.
Set Default Goal Selector "!".
Open Scope Z_scope.
Local Opaque Nat.iter f big pulse Nat.pow evalR Z.pow Q0 factorM.

Fixpoint reserve (j:nat) :=
 match j with O=>1 | S i=>reserve i * factorM end.
Lemma reserve_mono i j : (i<=j)%nat -> (reserve i|reserve j).
Proof.
 intro L. induction L as [|j L IH].
 - apply Z.divide_refl.
 - cbn [reserve]. eapply Z.divide_trans;[exact IH|apply Z.divide_factor_l].
Qed.
Lemma reserve_whole n x :
 (2^(1803*Z.of_nat n)|x) -> (3^(351*Z.of_nat n)|x) -> (5^(1051*Z.of_nat n)|x) ->
 (reserve n|x).
Proof.
 revert x. induction n as [|n IH];intros x A B C.
 - apply Z.divide_1_l.
 - rewrite Nat2Z.inj_succ in A,B,C.
   replace (1803*Z.succ (Z.of_nat n)) with (1803*Z.of_nat n+1803) in A by ring.
   replace (351*Z.succ (Z.of_nat n)) with (351*Z.of_nat n+351) in B by ring.
   replace (1051*Z.succ (Z.of_nat n)) with (1051*Z.of_nat n+1051) in C by ring.
   assert (D:(factorM|x)).
   { apply combine_full;[eapply power_lower;[|exact A] |eapply power_lower;[|exact B] |
                         eapply power_lower;[|exact C]];lia. }
   destruct D as [y ->]. rewrite (Z.mul_comm y factorM) in A,B,C.
   cbn [reserve]. apply Z.mul_divide_mono_r,IH.
   + exact (cancel_part _ _ (1803*Z.of_nat n) y part2 ltac:(lia) A).
   + exact (cancel_part _ _ (351*Z.of_nat n) y part3 ltac:(lia) B).
   + exact (cancel_part _ _ (1051*Z.of_nat n) y part5 ltac:(lia) C).
Qed.
Lemma close_eight x y :
 near 5000 x -> near 5000 y -> (reserve 8|x-y).
Proof.
 intros A B. apply reserve_whole.
 - eapply power_lower;[|exact (diff_div _ _ _ _ (at2 A) (at2 B))]. split;vm_compute;discriminate.
 - eapply power_lower;[|exact (diff_div _ _ _ _ (at3 A) (at3 B))]. split;vm_compute;discriminate.
 - eapply power_lower;[|exact (diff_div _ _ _ _ (at5 A) (at5 B))]. split;vm_compute;discriminate.
Qed.
Lemma common_eight u E G :
 long5 -> healthy E -> history u E G ->
 exists q,congr prim q Q0 /\ centered G (upto E) (reserve 8) q.
Proof.
 intros M A P.
 assert (D0:(5000<=current E)%nat).
 { eapply Nat.le_trans;[|exact (coarse_age E (upto E) A (N.le_refl _))].
   apply Nat2Z.inj_le. rewrite large_10k. vm_compute;discriminate. }
 pose proof (beyond_entry u E G 5000 M P D0) as X.
 destruct (N.lt_ge_cases (upto E) (upto G)) as [D|D].
 - exists (weight (table G) (N.succ (upto E))). split.
   + apply near_mod. apply (beyond_entry _ _ _ O M P (Nat.le_0_l _));lia.
   + intros i L. apply close_eight;apply X;lia.
 - exists Q0. split.
   + unfold congr;rewrite Z.sub_diag. apply fits_zero.
   + intros i L. exfalso;lia.
Qed.

Definition prepared u w v b n F :=
 history u (boundary_env w v b) F /\
 forall H q,(H|reserve n) -> centered F 1 (reserve 8) q ->
           cond F H (initial_values v b q).
Lemma prepare_start u w v b :
 healthy (boundary_env w v b) -> prepared u w v b 8 (boundary_env w v b).
Proof.
 intros A. split.
 - constructor;[apply ext_refl|exact A|intros;lia].
 - intros. exact (initial_position v b _).
Qed.
Lemma prepare_forward u w v b n E F :
 (n<=8)%nat -> prepared u w v b n E -> progress moving u E F ->
 prepared u w v b n F.
Proof.
 intros L [T V] P. pose proof (progress_history _ _ _ _ P) as R.
 pose proof (hist_ext R) as J. pose proof (ext_ge J) as X.
 pose proof (ext_ge (hist_ext T)) as Y. cbn [boundary_env upto] in Y.
 split;[exact (join_history _ _ _ _ T R)|].
 intros H q D C. eapply moving_input with (c:=q);[exact P| |reflexivity|].
 - apply V;[exact D|]. intros i I.
   unfold weight. rewrite <- (ext_eq J i (proj2 I)). apply C;lia.
 - intros i I. eapply Z.divide_trans;[exact D|].
   eapply Z.divide_trans;[exact (reserve_mono _ _ L)|apply C;lia].
Qed.
Lemma prepare_ready u w v b n F p :
 healthy (boundary_env w v b) -> matches p v b -> contains prim p=true ->
 (2<=n)%nat -> prepared u w v b n F -> can_refresh F p.
Proof.
 intros A B D L [T V].
 destruct (common_eight _ _ _ certified_five A T) as (q & U & C).
 exists (initial_values v b q). split;[|exact (initial_integral _ _ _ _ B D U)].
 apply V;[|exact C]. pose proof (reserve_mono _ _ L) as X.
 cbn [reserve] in X. rewrite Z.mul_1_l in X. exact X.
Qed.
Lemma prepare_again u w v b n F :
 prepared u w v b (S n) F -> prepared u w v b n (raised F).
Proof.
 intros [[X Y Z0] V]. split;[constructor;assumption|].
 intros H q D C. apply stronger. apply V;[apply Z.mul_divide_mono_r,D|exact C].
Qed.
