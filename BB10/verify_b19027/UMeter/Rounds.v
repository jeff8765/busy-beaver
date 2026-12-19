(** The same pivot bounds the number of traversals and the total
    number of plans that need a tape-width allowance. *)
From UMeter Require Export Lists.
From UBudget Require Import Itinerary.
From UReturn Require Import Growth.
From Coq Require Import List.
Import ListNotations.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque f big pulse Nat.iter evalR fin_fgh omega Nat.pow action_fee plan_fee.

Lemma room_delta n x : 2<=x -> n<=x ->
 Nat.iter n omega x<=diagonal x.
Proof.
 intros X N. unfold diagonal.
 eapply Nat.le_trans;[apply Nat.le_add_r|].
 exact (it_mono _ omega_steep n x x X N).
Qed.
Lemma grows_delta x : 2<=x -> x<=diagonal x.
Proof.
 intro H. unfold diagonal. pose proof (it_up _ omega_steep x x H). lia.
Qed.
Local Transparent coins.
Lemma open_bound k (ns:list nat) : length ns+k<=600 ->
 Nat.iter (length ns) omega (coins k)<=diagonal 600.
Proof. intro L. unfold coins. rewrite <-itplus. apply room_delta;lia. Qed.
Local Opaque diagonal coins.
Definition opening_fee M := (536*batchBound)*plan_fee M.
Definition phase_fee M := M*plan_fee M.

Lemma first_bill M ps j w t c :
 diagonal 600<=M -> partition_ok groups ps=true ->
 checked mode140 j w ps t -> executes ps blank_state c ->
 register_ok c /\ way (opening_fee M) (instantiate w Passage.initial) (instantiate t c).
Proof.
 intros L P H E.
 pose proof (open_bound 7 groups ltac:(rewrite groups_length;lia)) as B.
 destruct (split_groups M _ _ _ _ _ P initial_pay E ltac:(lia)) as [Y U].
 destruct (use_bill _ _ _ _ _ _ _ H Y initial_ok) as [V W].
 split;[exact V|]. eapply way_more;[exact W|]. unfold opening_fee.
 rewrite groups_length in U. apply Nat.mul_le_mono_r,U.
Qed.
Lemma phase_bill M x ps qs q c d e i j w t :
 diagonal x<=M -> route_ok ps=true -> route_ok qs=true ->
 affordable q c -> times (executes ps) q c d -> executes qs d e -> paid x c ->
 checked mode140 i w ps w -> checked mode140 j w qs t -> register_ok c ->
 register_ok e /\ way (phase_fee M) (instantiate w c) (instantiate t e).
Proof.
 unfold route_ok. rewrite !andb_true_iff.
 intros X0 [P0 A] [Q0 B] L R E H HW HT V.
 apply smallN_ok in P0,Q0.
 pose proof (copies_budget _ _ _ _ _ A H R) as K.
 destruct (paid_whole _ _ H) as [H0 _].
 assert (D:length qs + q*length ps<=x).
 { destruct H as (s & S0 & X & W). pose proof (L _ S0 W) as U.
   pose proof batchMin as BM. pose proof (square_budget s ltac:(lia)) as F.
   pose proof (pad_f 2 4 s ltac:(lia) ltac:(lia)).
   pose proof (Nat.mul_le_mono q s (length ps) s U ltac:(lia)). nia. }
 pose proof batchMin as BM.
 assert (Z:2<=x) by lia.
 pose proof (Nat.le_trans _ _ _ (room_delta _ x Z D) X0) as Full.
 pose proof (Nat.le_trans _ _ _ (room_delta (q*length ps) x Z ltac:(lia)) X0) as Part.
 rewrite itplus in Full.
 pose proof (repeated M _ _ _ _ _ A H R Part) as K1.
 pose proof (tooled M _ _ _ _ B K E Full) as K2.
 destruct (use_many _ _ _ _ _ _ _ HW K1 V) as [V1 R1].
 destruct (use_bill _ _ _ _ _ _ _ HT K2 V1) as [V2 R2].
 split; [exact V2|]. eapply way_more;[exact (join _ _ _ R1 _ _ R2)|].
 unfold phase_fee. rewrite <-Nat.mul_add_distr_r.
 pose proof (grows_delta _ Z). apply Nat.mul_le_mono_r. lia.
Qed.
Print Assumptions first_bill.
Print Assumptions phase_bill.
