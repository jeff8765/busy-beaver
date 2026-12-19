From GCert Require Export Range.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition ceiling k := forall v m, 12<=m -> below m v ->
 below (big k (8*m)) (f k v).

Lemma ceiling_double : forall k, 1<=k -> ceiling k -> forall v m, 12<=m -> below m v ->
 below (big k (big k m)) (f k v).
Proof.
 intros k K C v m M V.
 eapply below_cut;[|exact (C v m M V)].
 apply big_inc;[exact K|lia|]. pose proof (big_grows _ K m ltac:(lia)). lia.
Qed.
Lemma ceiling_iter : forall k, 1<=k -> ceiling k -> forall n v m, 12<=m -> below m v ->
 below (Nat.iter (2*n) (big k) m) (Nat.iter n (f k) v).
Proof.
 intros k K C n. induction n;intros v m M V.
 - exact V.
 - replace (2*S n) with (S (S (2*n))) by lia. rewrite !its.
   apply ceiling_double;[exact K|exact C| |apply IHn;assumption].
   pose proof (iter_low _ (big_grows _ K) (2*n) m ltac:(lia)). lia.
Qed.
Lemma cap : forall k, 1<=k -> ceiling k.
Proof.
 intros [|k] K;[lia|]. clear K. induction k as [|k IH];intros v m M V.
 - rewrite fpos by lia. rewrite eval_one.
   pose proof (below_hd4 m v ltac:(lia) V) as L.
   pose proof (below_hd4 m (tl v) ltac:(lia) (below_tl _ _ V)) as H.
   pose proof (big_grows 1 ltac:(lia) (8*m) ltac:(lia)).
   constructor;[lia|]. constructor;[|constructor].
   rewrite !big1.
   pose proof (Nat.pow_le_mono_r 2 (S (hd 4 v)) (8*m) ltac:(lia) ltac:(lia)) as P.
   rewrite Nat.pow_succ_r' in P. pose proof (Nat.pow_nonzero 2 (hd 4 v) ltac:(lia)). lia.
 - set (j:=S k) in *. assert (J:1<=j) by (unfold j;lia).
   change (below (big (S j) (8*m)) (f (S j) v)).
   rewrite fpos by lia. rewrite evalR_succ.
   pose proof (below_hd4 m v ltac:(lia) V) as L.
   pose proof (below_hd4 m (tl v) ltac:(lia) (below_tl _ _ V)) as H.
   pose proof (big_grows (S j) ltac:(lia) (8*m) ltac:(lia)).
   constructor; [lia|].
   rewrite <-fpos by lia.
   set (w:=tl (tl v)).
   assert (D:below m w) by (apply below_tl,below_tl;exact V).
   pose proof (ceiling_iter j J IH (hd 4 v+2) w m M D) as A.
   replace (hd 4 v+2) with (S (hd 4 v+1)) in A by lia.
   rewrite itr in A. eapply below_cut;[|exact A].
   rewrite bigS by lia. set (n:=2*S (hd 4 v+1)).
   pose proof (big_grows _ J) as G.
   pose proof (it6 _ G m) as F.
   pose proof (iter_both _ G (big_inc _ J) n n m (Nat.iter m (big j) 6)
                ltac:(lia) ltac:(lia) ltac:(lia)) as U.
   rewrite <-itplus in U. pose proof (half (8*m)).
   pose proof (iter_lift _ G (n+m) (8*m/2) 6 ltac:(lia) ltac:(unfold n;lia)).
   unfold n in *. lia.
Qed.

Lemma f_cap : forall j m v, 1<=j -> 12<=m -> below m v ->
 below (Nat.iter 2 (big j) m) (f j v).
Proof. intros. apply ceiling_double;[lia|apply cap;lia|lia|assumption]. Qed.

Lemma common_upper : commonA<=big 4 100 /\ below (big 4 100) commonV.
Proof.
 set (g:=big 3). pose proof (big_grows 3 ltac:(lia)) as G. fold g in G.
 pose proof (big_inc 3 ltac:(lia)) as I. fold g in I.
 assert (T:below 12 [4;4;4;4]) by (repeat constructor).
 assert (U:below (Nat.iter 8 (big 2) 12) thirdV).
 { exact (ceiling_iter 2 ltac:(lia) (cap 2 ltac:(lia)) 4 _ 12 ltac:(lia) T). }
 assert (H:forall n, Nat.iter n (big 2) 12 <= Nat.iter n g 12).
 { induction n.
   - reflexivity.
   - rewrite !its. eapply Nat.le_trans.
     + apply big_rise;[lia|]. pose proof (iter_low _ (big_grows 2 ltac:(lia)) n 12 ltac:(lia)). lia.
     + apply I;[|assumption]. pose proof (iter_low _ (big_grows 2 ltac:(lia)) n 12 ltac:(lia)). lia. }
 pose proof (below_cut _ _ _ (H 8) U) as W0.
 pose proof (iter_low _ G 8 12 ltac:(lia)).
 assert (W1:below (Nat.iter 8 g 12) (tl thirdV++[4;4])).
 { unfold below. apply Forall_app. split;[apply below_tl;exact W0|].
   constructor;[lia|]. constructor;[lia|constructor]. }
 pose proof (ceiling_iter 3 ltac:(lia) (cap 3 ltac:(lia)) 2 _ (Nat.iter 8 g 12) ltac:(lia) W1) as T2.
 fold g in T2. change (below (Nat.iter 4 g (Nat.iter 8 g 12)) commonV) in T2.
 rewrite <-itplus in T2.
 assert (C:Nat.iter (4+8) g 12<=big 4 100).
 { change (Nat.iter 12 g 12<=big (S 3) 100). rewrite bigS by lia.
   change (Nat.iter 12 g 12<=Nat.iter 50 g 6 - 2).
   pose proof (it6 _ G 1).
   pose proof (iter_both _ G I 12 12 12 (Nat.iter 1 g 6) ltac:(lia) ltac:(lia) ltac:(lia)) as D0.
   rewrite <-itplus in D0. pose proof (iter_lift _ G (12+1) 50 6 ltac:(lia) ltac:(lia)). lia. }
 split;[|exact (below_cut _ _ _ C T2)].
 unfold commonA. pose proof (iter_lift _ G 8 (4+8) 12 ltac:(lia) ltac:(lia)).
 destruct thirdV;[cbn [hd];lia|inversion W0;subst;cbn [hd];lia].
Qed.
