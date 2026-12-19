(** The count of ordinary returns is affordable at each of the
    six pivots along a single, consistent execution. *)
From UBudget Require Export Stage.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque Nat.iter f big pulse Nat.pow evalR Z.pow Q0 factorM.

Theorem opening_paid m ps qs :
 correct m 109 311 -> layout m=fold140 ->
 first_contract m ps -> regular_contract m qs ->
 exists n r s low, affordable n r /\ 161<low /\
   executes ps blank_state r /\ times (executes qs) n r s /\ finished m low s.
Proof.
 intros C L (F & r & H & X & G & U & z & B & A) R.
 pose proof (coincide_size _ _ _ _ A) as W.
 rewrite L in U,W.
 destruct (history_first _ _ H U W) as (j & v & S0 & J & T & I0).
 assert (D:(upto initial_env<2583<=upto F)%N).
 { cbn [initial_env upto]. unfold peak in U. lia. }
 destruct (through_returns _ _ _ _ _ _ _ _ _ _ _ _ C R H D S0 J G B A)
   as (n & a & s & Eq & Z0 & Y & Y0 & E & M).
 exists n,r,s,(a n). split.
 - exact (pivot_pays 109 311 n _ _ _ _ _ _ _ ltac:(lia) S0 Eq I0 B).
 - split;[exact Y0|]. split;[exact X|]. split;assumption.
Qed.

Theorem next_paid m m' k loss off ps qs :
 correct m' loss off -> bridge_contract m m' k ps -> regular_contract m' qs ->
 forall low c,finished m low c ->
 exists n r s x, affordable n r /\ 161<x /\
   executes ps c r /\ times (executes qs) n r s /\ finished m' x s.
Proof.
 intros C D R low c (w & y & B & M & ->).
 destruct (D _ _ _ B M) as (F & r & H & X & G & U & z & V & A).
 destruct (history_next (layout m') _ _ _ y z H eq_refl
    (proj2 (bd_bound _ _ _ _ B)) U (coincide_size _ _ _ _ A))
     as (j & v & S0 & J & T & I0).
 assert (L:(upto (boundary_env w y (state1 m))<k<=upto F)%N).
 { cbn [boundary_env upto]. unfold peak in U;lia. }
 destruct (through_returns _ _ _ _ _ _ _ _ _ _ _ _ C R H L S0 J G V A)
   as (n & a & s & Eq & Z0 & Y & Y0 & E & H0).
 exists n,r,s,(a n). split.
 - destruct C as (eta & b & Ch & _). pose proof (loss_min Ch).
   exact (pivot_pays loss off n _ _ _ _ _ _ _ ltac:(lia) S0 Eq I0 V).
 - split;[exact Y0|]. split;[exact X|]. split;assumption.
Qed.
Print Assumptions opening_paid.
Print Assumptions next_paid.
