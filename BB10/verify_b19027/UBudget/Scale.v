(** The blank-tape checkpoint and how many omega steps a whole
    round costs.  No large natural number is evaluated. *)
From UBudget Require Export Blocks.
From URound Require Export RoundTrip.
From UReturn Require Export Growth.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque f evalR fin_fgh Nat.iter omega Nat.pow diagonal.

Lemma small_apply j x v :
  j<=3 -> 100<=x -> below x v -> below (omega x) (f j v).
Proof.
 intros L X V. eapply below_cut;[|exact (all_levels _ _ _ X V)].
 eapply Nat.le_trans with (m:=fin_fgh (S (S j)) x).
 - exact (pay_all (S j) 2 x ltac:(lia) ltac:(lia)).
 - change (fin_fgh (S (S j)) x<=fin_fgh x x). apply f_index;lia.
Qed.
Definition coins k := Nat.iter k omega 600.
Lemma coins0 : coins 0=600.
Proof. reflexivity. Qed.
Lemma next_coin k : coins (S k)=omega (coins k).
Proof. unfold coins. rewrite its. reflexivity. Qed.
Lemma enough_coins k : 100<=coins k.
Proof. unfold coins. pose proof (it_up _ omega_steep k 600 ltac:(lia)). lia. Qed.
Lemma coins_more n k : n<=k -> coins n<=coins k.
Proof. intro L. unfold coins. pose proof (it_mono _ omega_steep n k 600 ltac:(lia) L). lia. Qed.
Lemma buy_level j k v : j<=3 -> below (coins k) v ->
 below (coins (S k)) (f j v).
Proof. rewrite next_coin. intro J. apply small_apply;[assumption|apply enough_coins]. Qed.
Local Transparent batchBound.
Lemma enough_one : batchBound<=coins 1.
Proof.
 rewrite next_coin,coins0.
 eapply Nat.le_trans with (m:=fin_fgh 2 600).
 - rewrite f2_pow. eapply Nat.le_trans with (m:=2^600).
   + unfold batchBound. apply Nat.pow_le_mono_r;lia.
   + generalize (2^600). intro g. lia.
 - change (fin_fgh 2 600<=fin_fgh 600 600). apply f_index;lia.
Qed.

Local Opaque batchBound.
Lemma third_small : below (coins 4) thirdV.
Proof.
 change (below (coins 4) (f 2 (f 2 (f 2 (f 2 [4;4;4;4]))))).
 do 4 (apply buy_level;[lia|]). rewrite coins0. repeat (constructor; [lia|]);constructor.
Qed.
Lemma common_small : limited both (coins 6) (coins 6) blank_state.
Proof.
 pose proof third_small as V. pose proof (enough_coins 4) as K.
 pose proof (enough_coins 6) as M. pose proof (coins_more 4 6 ltac:(lia)) as U.
 assert (H:commonA<=coins 6).
 { unfold commonA. eapply Nat.le_trans;[|exact U].
   destruct thirdV as [|a t];[cbn;lia|cbn [hd];inversion V;lia]. }
 assert (G:below (coins 6) commonV).
 { unfold commonV. apply buy_level;[lia|]. apply buy_level;[lia|].
   replace (tl thirdV++[4;4]) with ((tl thirdV++[4])++[4]) by now rewrite <-app_assoc.
   apply pad_below;[lia|]. apply pad_below;[lia|].
   destruct thirdV;[constructor|inversion V;assumption]. }
 change (tracked both (coins 6) (State commonA false commonV) /\
  whole (coins 6) (State commonA false commonV) /\ light (coins 6) []).
 unfold tracked,whole. cbn [vec remH]. rewrite common_length.
 pose proof (below_hd4 (coins 6) commonV ltac:(lia) G) as G2.
 split.
 - split;[lia|]. split;intro;assumption.
 - split;[split;[exact H|exact G]|constructor].
Qed.
Local Opaque coins.
Lemma buy_four k : fin_fgh 4 (coins k)<=coins (S k).
Proof.
 rewrite (next_coin k).
 pose proof (enough_coins k).
 exact (f_index 4 (coins k) (coins k) ltac:(lia) ltac:(lia)).
Qed.
Lemma initial_pay : paid (coins 7) blank_state.
Proof.
 exists (coins 6). split.
 - eapply Nat.le_trans;[exact enough_one|apply coins_more;lia].
 - split;[exact (buy_four 6)|exact common_small].
Qed.
Print Assumptions initial_pay.
