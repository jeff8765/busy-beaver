(** Six applications of omega cover the polynomial charges
    and the configuration count. The outermost diagonal can
    accommodate all six by increasing the starting argument. *)
From UMeter Require Export End.
From UReturn Require Import Growth.
From Coq Require Import PeanoNat List.
Import ListNotations.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque Nat.iter fin_fgh omega Nat.pow.

Local Transparent batchBound sweepBound.
Lemma start_size : 2019<=batchBound /\ sweepBound<=batchBound.
Proof.
 split.
 - eapply Nat.le_trans with (m:=2^11);[change (2019<=2048);lia|].
   unfold batchBound. apply Nat.pow_le_mono_r;lia.
 - unfold sweepBound,batchBound.
   change (2^8*2^7<=2^26). rewrite <-Nat.pow_add_r. apply Nat.pow_le_mono_r;lia.
Qed.
Local Opaque batchBound sweepBound.
Lemma spare x : 100<=x -> 16*x*x<=omega x /\ x<=omega x.
Proof.
 intro X. split.
 - eapply Nat.le_trans;[apply square_budget,X|].
   change (fin_fgh 2 x<=fin_fgh x x). apply f_index;lia.
 - pose proof (omega_steep x ltac:(lia)). lia.
Qed.
Local Transparent per leafFee fee.
Lemma first_scale x : batchBound<=x ->
 fee 7<=omega x /\ per x<=omega x /\ per (x+9)<=omega x.
Proof.
 intro X. destruct start_size as [S0' T]. destruct (spare x ltac:(lia)) as [M _].
 cbn [fee]. unfold leafFee,per. split;[nia|split;nia].
Qed.
Local Opaque per leafFee fee.
Local Transparent action_fee.
Lemma second_scale x : batchBound<=x ->
 action_fee x<=omega (omega x) /\ 90*per (x+9)<=omega (omega x).
Proof.
 intro X. destruct start_size as [S0' T].
 destruct (first_scale x X) as (_ & A & B).
 destruct (spare x ltac:(lia)) as [_ L].
 destruct (spare (omega x) ltac:(lia)) as [R _].
 unfold action_fee. split;nia.
Qed.
Local Opaque action_fee.
Local Transparent plan_fee.
Lemma third_scale x : batchBound<=x ->
 plan_fee x<=omega (omega (omega x)).
Proof.
 intro X. pose proof batchMin.
 destruct (spare x ltac:(lia)) as [P L].
 destruct (spare (omega x) ltac:(lia)) as [_ L1].
 destruct (spare (omega (omega x)) ltac:(lia)) as [P2 _].
 destruct (second_scale _ X) as [A _]. unfold plan_fee. rewrite Nat.mul_assoc.
 eapply Nat.le_trans with (omega (omega x)*omega (omega x)).
 - apply Nat.mul_le_mono;nia.
 - nia.
Qed.
Local Opaque plan_fee.
Local Transparent phase_fee opening_fee.
Lemma fourth_scale x : batchBound<=x ->
 opening_fee x<=omega (omega (omega (omega x))) /\
 phase_fee x<=omega (omega (omega (omega x))).
Proof.
 intro X. destruct start_size as [S0' _].
 destruct (spare x ltac:(lia)) as [P L].
 destruct (spare (omega x) ltac:(lia)) as [_ L1].
 destruct (spare (omega (omega x)) ltac:(lia)) as [_ L2].
 destruct (spare (omega (omega (omega x))) ltac:(lia)) as [Q _].
 pose proof (third_scale _ X) as A.
 set (z:=omega (omega (omega x))) in *.
 assert (Z:z*z<=omega z).
 { eapply Nat.le_trans;[|exact Q]. apply Nat.mul_le_mono_r. lia. }
 assert (T:536*batchBound<=x*x) by (apply Nat.mul_le_mono;lia).
 assert (X0:x*x<=omega x).
 { eapply Nat.le_trans;[|exact P]. apply Nat.mul_le_mono_r. lia. }
 unfold opening_fee,phase_fee. split; eapply Nat.le_trans;[|exact Z| |exact Z].
 - apply Nat.mul_le_mono;lia.
 - apply Nat.mul_le_mono;lia.
Qed.
Local Opaque phase_fee opening_fee.
Local Transparent toll journey_fee.
Lemma fifth_scale x : batchBound<=x ->
 2*(x+toll x)+7<=Nat.iter 5 omega x.
Proof.
 intro X. pose proof batchMin.
 destruct (first_scale _ X) as [A _].
 destruct (second_scale _ X) as [_ B].
 destruct (fourth_scale _ X) as [C D].
 destruct (spare x ltac:(lia)) as [_ L].
 destruct (spare (omega x) ltac:(lia)) as [_ L1].
 destruct (spare (omega (omega x)) ltac:(lia)) as [_ L2].
 destruct (spare (omega (omega (omega x))) ltac:(lia)) as [_ L3].
 destruct (spare (omega (omega (omega (omega x)))) ltac:(lia)) as [P _].
 set (z:=omega (omega (omega (omega x)))) in *.
 assert (W0:16*z*2<=16*z*z) by (apply Nat.mul_le_mono_l;lia).
 unfold toll,journey_fee. rewrite !its,it0. fold z. lia.
Qed.
Local Opaque toll journey_fee.
Lemma sixth_scale x : batchBound<=x -> clock_bound x<Nat.iter 6 omega x.
Proof.
 intro X. pose proof batchMin.
 pose proof (it_up _ omega_steep 5 x ltac:(lia)) as J.
 pose proof (Nat.pow_le_mono_r 2 _ _ ltac:(lia) (fifth_scale x X)) as B.
 rewrite its. unfold clock_bound. set (z:=Nat.iter 5 omega x) in *.
 eapply Nat.lt_le_trans with (m:=fin_fgh 2 z).
 - pose proof (Nat.pow_nonzero 2 z ltac:(lia)). rewrite f2_pow.
   pose proof (Nat.mul_le_mono_r 30 z (2^z) ltac:(lia)).
   destruct start_size as [B0 _].
   assert (K:19<=3*2019) by (apply Nat.leb_le;vm_compute;reflexivity).
   pose proof (exp_margin z ltac:(lia)). lia.
 - change (fin_fgh 2 z<=fin_fgh z z). apply f_index;lia.
Qed.
Local Transparent diagonal.
Lemma grow_gap x y : 2<=x -> x+6<=y -> diagonal x+6<=diagonal y.
Proof.
 intros X Y. unfold diagonal.
 pose proof (it_mono _ omega_steep x y x X ltac:(lia)).
 pose proof (it_base _ omega_steep omega_mono y x y X ltac:(lia)). lia.
Qed.
Lemma last_six x y : 2<=x -> x+6<=y -> Nat.iter 6 omega (diagonal x)<=diagonal y.
Proof.
 intros X Y. unfold diagonal. rewrite <-itplus.
 pose proof (it_mono _ omega_steep (6+x) y x X ltac:(lia)).
 pose proof (it_base _ omega_steep omega_mono y x y X ltac:(lia)). lia.
Qed.
Local Opaque diagonal.
Lemma keep_two x : 2<=x -> 2<=diagonal x.
Proof. intro X. pose proof (grows_delta x X). lia. Qed.
Lemma six_room y : 606<=y -> Nat.iter 6 omega (sevenfold 600)<=sevenfold y.
Proof.
 intro Y. unfold sevenfold.
 apply last_six;[repeat apply keep_two;lia|].
 do 6 (apply grow_gap;[repeat apply keep_two;lia|]). lia.
Qed.
Theorem U18_time_upper n s :
 run_Z u18 n s -> n<sevenfold 606.
Proof.
 intro H. pose proof (time_bound _ _ H) as U.
 destruct metered_run as (c & P & _). destruct (paid_whole _ _ P) as [B _].
 exact (Nat.le_lt_trans _ _ _ U (Nat.lt_le_trans _ _ _
     (sixth_scale _ B) (six_room _ (Nat.le_refl 606)))).
Qed.

Local Transparent diagonal.
Lemma first_application x : 4<=x -> 16*x<=diagonal x.
Proof.
 intro X. unfold diagonal.
 eapply Nat.le_trans;[|exact (it_mono _ omega_steep 1 x x ltac:(lia) ltac:(lia))].
 rewrite its,it0. eapply Nat.le_trans;[|apply Nat.le_add_r]. exact (many_times x x ltac:(lia) X).
Qed.
Lemma additional_round : 606<=diagonal 362.
Proof.
 eapply Nat.le_trans;[|exact (first_application 362 ltac:(lia))]. lia.
Qed.
Local Opaque diagonal.
Theorem time_separation n s b :
 run_Z u18 n s -> sevenfold (diagonal 362)<b -> n<b.
Proof.
 intros H L. pose proof (time_bound _ _ H) as U.
 destruct metered_run as (c & P & _). destruct (paid_whole _ _ P) as [B _].
 eapply Nat.lt_trans;[|exact L].
 exact (Nat.le_lt_trans _ _ _ U (Nat.lt_le_trans _ _ _
     (sixth_scale _ B) (six_room _ additional_round))).
Qed.
Print Assumptions U18_time_upper.
Print Assumptions time_separation.
