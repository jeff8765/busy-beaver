(** Direct separation of two successive producing calls. The vector just
    produced has five or more large leading entries. Up to two head
    removals and arbitrary trailing 4s are allowed between calls. *)
From GCert Require Import Range.
From G12 Require Import GTwo.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque f big Nat.iter evalR.

Definition col2 (w:list nat) := hd 4 (tl w).
Definition col3 (w:list nat) := col2 (tl w).
Definition col4 (w:list nat) := col3 (tl w).
Definition col5 (w:list nat) := col4 (tl w).

Lemma head_rule k w : 1<=k -> hd 4 (f k w)=col2 w-2.
Proof.
 intro K. rewrite head4_same by (rewrite f_length;lia). exact (first_f _ _ K).
Qed.
Lemma tail_rule k w : 1<=k ->
 tl (f (S k) w) = Nat.iter (hd 4 w +1) (f k) (f k (tl (tl w))).
Proof.
 intro K. rewrite (fpos (S k)) by lia. rewrite evalR_succ. cbn [tl].
 rewrite <-fpos by lia. reflexivity.
Qed.

Lemma col2_floor k v : 1<=k -> ginput v -> big k (hd 4 v)+2<=col2 (f k v).
Proof.
 intros K V.
 pose proof (big_tail k K v) as U.
 assert (T:valid (f k v)) by (rewrite fpos by lia;apply evalR_ready,V).
 assert (D:tl (f k v)<>[]).
 { pose proof (f_length k v). destruct (f k v) as [|x [|y l]];try discriminate;cbn [length] in *;lia. }
 assert (O:ok2 v).
 { destruct V as [[_ A] B]. split;[exact A|].
   unfold above. eapply Forall_impl;[|exact B]. intros x [_ X]. exact X. }
 specialize (U O). apply (above_hd _ _ D) in U.
 unfold col2. destruct (tl (f k v));[contradiction|exact U].
Qed.

Lemma odd_lower k a v : 1<=k -> ginput v ->
 big k (hd 4 v)<=hd 4 (Nat.iter (2*a+1) (f k) (f k v)).
Proof.
 intros K V. induction a.
 - change (2*0+1) with 1. rewrite its,it0,head_rule by lia. pose proof (col2_floor _ _ K V). lia.
 - replace (2*S a+1) with (S (S (2*a+1))) by lia. rewrite !its,head_rule by lia.
   set (w:=Nat.iter (2*a+1) (f k) (f k v)) in *.
   assert (W:ginput w).
   { apply valid_input,iter_f_valid. rewrite fpos by lia. apply evalR_ready,V. }
   pose proof (col2_floor _ _ K W).
   pose proof (big_grows _ K _ (proj2 (proj1 W))). lia.
Qed.

Lemma col3_floor k v : 1<=k -> ginput v -> big k (col3 v)<=col2 (f (S k) v).
Proof.
 intros K V. change (big k (col3 v)<=hd 4 (tl (f (S k) v))). rewrite tail_rule by lia.
 pose proof (proj1 (proj1 V)) as E. apply Nat.even_spec in E. destruct E as [a E].
 rewrite E. exact (odd_lower k a _ K (ginput_tl _ (ginput_tl _ V))).
Qed.

Lemma pulse_split x y : x+2<=y -> pulse x+2<=pulse y.
Proof.
 intro X. pose proof (Nat.pow_le_mono_r 2 (S x) y ltac:(lia) ltac:(lia)) as P.
 rewrite Nat.pow_succ_r in P by lia.
 assert (N:0<2^x) by (pose proof (Nat.pow_nonzero 2 x ltac:(lia));lia).
 unfold pulse. lia.
Qed.
Lemma iter_split n x y : x+2<=y ->
  Nat.iter n pulse x+2<=Nat.iter n pulse y.
Proof.
 intro X. induction n;[exact X|]. rewrite !its. apply pulse_split,IHn.
Qed.

Lemma pulse_inc a x y : 2<=x -> x<=y ->
 Nat.iter a pulse x <= Nat.iter a pulse y.
Proof.
 intros X Y. assert (E:pulse=big 1) by reflexivity.
 rewrite E. apply iter_both;[apply big_grows|apply big_inc| | |];lia.
Qed.

Definition power x z := Nat.iter (S (x/2)) pulse z.
Lemma two_formula x y z : Nat.even x=true ->
  f 2 [x;y;z]=[y-2; power x z; power x 2 + 2].
Proof.
 intro E. apply Nat.even_spec in E. destruct E as [n E].
 rewrite fpos by lia. rewrite (evalR_two [x;y;z] n E).
 assert (K:x/2=n) by (pose proof (half x);lia).
 unfold power. rewrite K. reflexivity.
Qed.
Lemma two_lowers v : valid v -> length v=3 -> col3 (f 2 v)<=col2 (f 2 v).
Proof.
 destruct v as [|x [|y [|z [|u v]]]];intros V L;try discriminate L.
 pose proof (valid_input _ V) as W.
 pose proof (good_hd _ (good_tl _ (proj2 W))) as Z.
 rewrite two_formula by exact (proj1 (proj1 W)).
 change (power x 2 +2<=power x z). apply iter_split. exact (proj2 Z).
Qed.
Lemma two_rise v : valid v -> length v=3 -> col3 v<=col2 v ->
  hd 4 (f 2 (f 2 v)) <= col2 (f 2 (f 2 v)).
Proof.
 destruct v as [|x [|y [|z [|u v]]]];intros V L H;try discriminate L.
 pose proof (valid_input _ V) as W.
 pose proof (good_hd _ (proj2 W)) as Y.
 pose proof (good_hd _ (good_tl _ (proj2 W))) as Z.
 change (good 4 y) in Y. change (good 4 z) in Z. change (z<=y) in H.
 rewrite (two_formula x y z) by exact (proj1 (proj1 W)).
 rewrite two_formula by exact (proj1 (good_m2 _ _ Y)).
 change (power x z-2<=power (y-2) (power x 2+2)).
 assert (A:z<=power (y-2) 2).
 { unfold power. pose proof (pulse_iters (S ((y-2)/2)) 2 ltac:(lia)).
   pose proof (half (y-2)). lia. }
 assert (B:power x z<=power x (power (y-2) 2)).
 { apply pulse_inc;[pose proof (proj2 Z);lia|exact A]. }
 assert (C:power x (power (y-2) 2)=power (y-2) (power x 2)).
 { unfold power. rewrite <-!itplus. rewrite Nat.add_comm. reflexivity. }
 assert (D:power (y-2) (power x 2)<=power (y-2) (power x 2+2)).
 { apply pulse_inc;[unfold power;pose proof (pulse_iters (S (x/2)) 2 ltac:(lia));lia|lia]. }
 lia.
Qed.

Lemma last_calls k v n : 1<=k -> ginput v -> n<=3 ->
 exists w, valid w /\ length w=k+1 /\ tl (f (S k) v)=Nat.iter n (f k) w.
Proof.
 intros K V N. rewrite tail_rule by lia.
 pose proof (proj2 (proj1 V)) as A.
 replace (hd 4 v+1) with (n+(hd 4 v+1-n)) by lia. rewrite itplus.
 exists (Nat.iter (hd 4 v+1-n) (f k) (f k (tl (tl v)))).
 split;[apply iter_f_valid;rewrite fpos by lia;
  apply evalR_ready,ginput_tl,ginput_tl,V|].
 split;[apply iter_f_length,f_length|reflexivity].
Qed.

Lemma two_last v : ginput v -> col2 (f 3 v)<=col3 (f 3 v).
Proof.
 intro V. destruct (last_calls 2 v 3 ltac:(lia) V ltac:(lia)) as (w & B & L & E).
 change (hd 4 (tl (f 3 v))<=col2 (tl (f 3 v))).
 rewrite E,!its,it0. apply two_rise.
 - apply f_valid,B.
 - apply f_length.
 - apply two_lowers;assumption.
Qed.

Lemma ordered k v : 3<=k -> ginput v -> col2 (f k v)<=col3 (f k v).
Proof.
 intros K. revert v. induction K as [|k H I]; intros v V.
 - exact (two_last _ V).
 - destruct (last_calls k v 2 ltac:(lia) V ltac:(lia)) as (w & B & L & E).
   change (hd 4 (tl (f (S k) v))<=col2 (tl (f (S k) v))).
   rewrite E,!its,it0,head_rule by lia.
   pose proof (valid_input _ (f_valid k _ B)) as D.
   specialize (I _ (valid_input _ B)).
   destruct k as [|k];[lia|].
   pose proof (col3_floor k _ ltac:(lia) D).
   assert (A:2<=col3 (f (S k) w)) by exact (proj2 (proj1 (ginput_tl _ (ginput_tl _ D)))).
   pose proof (big_grows k ltac:(lia) _ A). lia.
Qed.

Lemma previous k v : 1<=k -> ginput v ->
 exists w, ginput w /\ tl (f (S k) v)=f k w.
Proof.
 intros K V. destruct (last_calls k v 1 K V ltac:(lia)) as (w & W & _ & E).
 exists w. rewrite E,its,it0. split;[exact (valid_input _ W)|reflexivity].
Qed.

Theorem ordered_five k v : 5<=k -> ginput v ->
 col2 (f k v)<=col3 (f k v) /\ col3 (f k v)<=col4 (f k v) /\
 col4 (f k v)<=col5 (f k v).
Proof.
 intros K V. split;[apply ordered;[lia|exact V]|].
 destruct k as [|k];[lia|]. destruct (previous k _ ltac:(lia) V) as (x & X & D).
 change (col2 (tl (f (S k) v))<=col3 (tl (f (S k) v)) /\
   col3 (tl (f (S k) v))<=col4 (tl (f (S k) v))).
 rewrite D. split;[apply ordered;[lia|exact X]|].
 destruct k as [|k];[lia|]. destruct (previous k _ ltac:(lia) X) as (y & Y & F).
 change (col2 (tl (f (S k) x))<=col3 (tl (f (S k) x))).
 rewrite F. apply ordered;[lia|exact Y].
Qed.

Lemma third_pop l n pad : 5<=length l -> n<=2 ->
 col3 (skipn n l++pad)=col3 l \/ col3 (skipn n l++pad)=col4 l \/
 col3 (skipn n l++pad)=col5 l.
Proof.
 destruct l as [|a [|b [|c [|d [|e w]]]]];intros L N;
    try (cbn [length] in L;lia).
 destruct n as [|[|[|n]]].
 - left. reflexivity.
 - right. left. reflexivity.
 - right. right. reflexivity.
 - lia.
Qed.

Theorem next_column k j v n pad :
 5<=k -> 5<=j -> ginput v -> n<=2 ->
 ginput (skipn n (f k v)++pad) ->
 6<=col2 (f k v) ->
 pulse (col2 (f k v))<=col2 (f j (skipn n (f k v)++pad)).
Proof.
 intros K J V N W B.
 destruct j as [|j];[lia|].
 eapply Nat.le_trans; [|exact (col3_floor j _ ltac:(lia) W)].
 change (big 1 (col2 (f k v))<=big j (col3 (skipn n (f k v)++pad))).
 eapply Nat.le_trans;[exact (big_level 1 j _ ltac:(lia) ltac:(lia) B)|].
 apply big_inc;[lia|lia|].
 destruct (ordered_five _ _ K V) as [U [T R]].
 destruct (third_pop (f k v) n pad ltac:(rewrite f_length;lia) N) as [E|[E|E]];lia.
Qed.

Print Assumptions next_column.
