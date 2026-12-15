(** Arithmetic for the repeated countdown. The changing levels enter
    the proof as natural numbers, with no cap on the vector length. *)
From G12 Require Export GAdmissible.
From GCert Require Export Range Fgh.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition quad j v := f j (f j (f j (f j v))).
Definition swell j (v:list nat) := f (j+1) (v++[4]) ++ [4;4].
Definition pump j v := quad (j+3) (swell j v).
Definition stake := fin_fgh 8 (fin_fgh 8 100).
Definition diagonal n := Nat.iter n omega n.

Lemma stake_lb : 100<=stake.
Proof.
  unfold stake. pose proof (steep_f 8 100 ltac:(lia)).
  pose proof (steep_f 8 (fin_fgh 8 100) ltac:(lia)). lia.
Qed.

Local Opaque f Nat.iter.
Lemma head_good : forall v, valid v -> good 2 (hd 0 v).
Proof. intros [|x l] H; [contradiction|exact (proj1 H)]. Qed.
Lemma hd4 : forall v, valid v -> hd 4 v=hd 0 v.
Proof. intros [|x l] H; [contradiction|reflexivity]. Qed.
Lemma valid_suf : forall v t, valid v -> Forall (good 4) t -> valid (v++t).
Proof.
  intros [|x l] t H T; [contradiction|].
  destruct H as [A B]. split; [exact A|apply Forall_app;auto].
Qed.
Lemma swell_valid : forall j v, valid v -> valid (swell j v).
Proof.
  unfold swell. intros. apply valid_suf; [apply f_valid,valid_suf;[assumption|]|];
    repeat constructor.
Qed.
Lemma four_valid : forall j v, valid v -> valid (quad j v).
Proof. unfold quad. intros. repeat apply f_valid. assumption. Qed.
Lemma two_jump : forall j v, 1<=j -> valid v ->
    big j (hd 0 v) <= hd 0 (f j (f j v)).
Proof.
  intros j v J V. rewrite first_f by lia.
  pose proof (big_tail j J v (valid_ok2 _ V)) as H.
  rewrite (hd4 _ V) in H. pose proof (f_length j v) as L.
  destruct (f j v) as [|a [|b t]]; try (cbn [length] in L; lia).
  cbn [tl] in H. inversion H. cbn [hd tl]. lia.
Qed.
Lemma four_jump : forall j v, 1<=j -> valid v ->
    big j (big j (hd 0 v)) <= hd 0 (quad j v).
Proof.
  intros j v J V. unfold quad.
  pose proof (head_good _ V) as [_ E].
  eapply Nat.le_trans; [|apply two_jump;[exact J|apply f_valid,f_valid,V]].
  apply big_inc; [exact J|pose proof (big_grows j J _ E);lia|apply two_jump;assumption].
Qed.
Lemma four_min : forall j v, 1<=j -> valid v ->
    fat (quad j v) (big j (big j 2)).
Proof.
  intros j v J V. unfold quad.
  pose proof (head_good _ V) as [_ E].
  assert (H:fat (f j (f j v)) (big j 2)).
  { pose proof (two_jump j v J V) as K.
    pose proof (big_inc j J 2 _ ltac:(lia) E).
    pose proof (f_valid j _ V) as T.
    pose proof (big_tail j J _ (valid_ok2 _ T)) as R.
    pose proof (valid_ok2 _ T) as [L _].
    split; [rewrite f_length;lia|]. split; [lia|].
    eapply above_cut; [|exact R]. apply Nat.add_le_mono_r,big_inc;lia. }
  apply fat_pair;[exact J|apply big_tail,J|pose proof (big_grows j J 2 ltac:(lia));lia|exact H].
Qed.
Lemma final_gain : forall j v, valid v -> big (j+3) 2 <= hd 0 (pump j v).
Proof.
  intros j v V. unfold pump.
  destruct (four_min (j+3) _ ltac:(lia) (swell_valid j v V)) as [_ [H _]].
  pose proof (big_grows (j+3) ltac:(lia) 2 ltac:(lia)).
  pose proof (big_grows (j+3) ltac:(lia) (big (j+3) 2) ltac:(lia)). lia.
Qed.

(** For the last two cycles of the finite entry we retain a sharper
    bound on the first component, even when small 4s are appended. *)
Lemma lift_entry : forall v, valid v ->
    1600 <= hd 0 (swell 5 (pump 2 v)).
Proof.
  intros v V.
  assert (H:fat (pump 2 v) (big 5 (big 5 2))).
  { exact (four_min 5 _ ltac:(lia) (swell_valid 2 _ V)). }
  pose proof (rich_second _ _ _ H) as L. destruct H as [D _].
  pose proof (big_grows 5 ltac:(lia) 2 ltac:(lia)).
  pose proof (big_grows 5 ltac:(lia) (big 5 2) ltac:(lia)).
  change (1600 <= hd 0 (f 6 (pump 2 v ++ [4]) ++ [4;4])).
  assert (K:forall u t:list nat, length u>0 -> hd 0 (u++t)=hd 0 u).
  { intros [|a s] t N; [cbn in N;lia|reflexivity]. }
  rewrite K by (rewrite f_length;lia). rewrite first_f by lia.
  destruct (pump 2 v) as [|a [|b w]];cbn [tl hd length app] in *;lia.
Qed.
Lemma entry_strength : forall v, valid v ->
    4*stake+8 <= hd 0 (pump 5 (pump 2 v)).
Proof.
  intros v V.
  pose proof (lift_entry v V) as L.
  pose proof (swell_valid 5 _ (four_valid 5 _ (swell_valid 2 v V))) as T.
  change (valid (swell 5 (pump 2 v))) in T.
  unfold pump at 1. eapply Nat.le_trans; [|exact (four_jump 8 _ ltac:(lia) T)].
  pose proof (big_inc 8 ltac:(lia) (4*100) (hd 0 (swell 5 (pump 2 v))) ltac:(lia) ltac:(lia)).
  pose proof (big_fast 8 ltac:(lia) 100 ltac:(lia)).
  pose proof (steep_f 8 100 ltac:(lia)).
  pose proof (strict_f 8 (fin_fgh 8 100) (fin_fgh 8 100+1) ltac:(lia) ltac:(lia)).
  pose proof (big_inc 8 ltac:(lia) (4*(fin_fgh 8 100+1)) (big 8 (hd 0 (swell 5 (pump 2 v))))
              ltac:(lia) ltac:(lia)).
  pose proof (big_fast 8 ltac:(lia) (fin_fgh 8 100+1) ltac:(lia)).
  unfold stake. lia.
Qed.

(** The only congruence we need is that the eventual number of P
    blocks is odd. At depth j the second entry is 40u-2j-4. *)
Lemma ready_eval : forall j w, ginput w -> valid (evalR j w 12).
Proof.
  intros j w W. eapply gmarg_valid; [| |apply evalR_margin;[exact W|apply good12]];lia.
Qed.
Lemma second_form : forall j v, 1<=j -> valid v ->
    exists u, hd 4 (tl (f j v)) + 2*j + 4 = 40*u.
Proof.
  intros [|j];[intros;lia|]. induction j as [|j IH];intros v J V.
  - rewrite fpos by lia. rewrite eval_one. cbn [tl hd]. rewrite big1.
    exists (2^hd 4 v). pose proof (Nat.pow_nonzero 2 (hd 4 v) ltac:(lia)). lia.
  - pose proof (valid_input _ V) as W.
    pose proof (ginput_tl _ (ginput_tl _ W)) as T.
    pose proof (proj2 (proj1 W)) as E.
    set (u:=Nat.iter (hd 4 v-1) (f (S j)) (evalR (S j) (tl (tl v)) 12)).
    assert (U:valid u).
    { apply (iter_invariant valid);[apply f_valid|apply ready_eval,T]. }
    destruct (IH u ltac:(lia) U) as [a A].
    exists a. rewrite fpos by lia. rewrite evalR_succ. cbn [tl].
    replace (hd 4 v+1) with (S (S (hd 4 v-1))) by lia.
    rewrite !its. fold u. rewrite hd4 by (apply f_valid,f_valid,U).
    rewrite first_f by lia. pose proof (ok2_hd _ (valid_ok2 _ (f_valid (S j) u U))). lia.
Qed.
Lemma entry_parity : forall v, valid v ->
    exists b, hd 0 (pump 5 (pump 2 v)) = 4*b+2 /\ stake<=b.
Proof.
  intros v V. pose proof (entry_strength v V) as H.
  set (w:=swell 5 (pump 2 v)).
  assert (W0:valid w) by (apply swell_valid,four_valid,swell_valid,V).
  set (y:=f 8 (f 8 w)). assert (Y0:valid y) by (apply f_valid,f_valid,W0).
  destruct (second_form 8 y ltac:(lia) Y0) as [u U].
  change (4*stake+8 <= hd 0 (f 8 (f 8 y))) in H.
  change (exists b, hd 0 (f 8 (f 8 y)) = 4*b+2 /\ stake<=b).
  rewrite first_f in * by lia. exists (10*u-6). lia.
Qed.
Print Assumptions entry_parity.
