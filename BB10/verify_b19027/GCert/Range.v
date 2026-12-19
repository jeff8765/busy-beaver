(** The absolute bounds on each level of the vector recursion. *)
From GCert Require Export Lower.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition above (m:nat) := Forall (fun x:nat=>m<=x).
Definition below (m:nat) := Forall (fun x:nat=>x<=m).
Definition ok2 (v:list nat) := 2<=hd 4 v /\ above 4 (tl v).
Definition rich (v:list nat) (m t:nat) :=
 2<=length v /\ m<=hd 0 v /\ above (t+2) (tl v).
Definition fat v m := rich v m m.

Lemma above_cut : forall m n v, m<=n -> above n v -> above m v.
Proof.
 intros m n v H L. unfold above in *. induction L;constructor;auto. lia.
Qed.
Lemma above_hd : forall n l, l<>[] -> above n l -> n<=hd 0 l.
Proof. intros n [|a l] H L;[contradiction|]. inversion L. assumption. Qed.
Lemma below_cut : forall m n v, m<=n -> below m v -> below n v.
Proof. intros m n v H L. unfold below in *. induction L;constructor;auto. lia. Qed.
Lemma below_hd4 : forall n l, 4<=n -> below n l -> hd 4 l<=n.
Proof. intros n [|a l] H K; [exact H|inversion K;assumption]. Qed.
Lemma below_tl : forall n l, below n l -> below n (tl l).
Proof. intros n [|a l] H; [exact H|inversion H;assumption]. Qed.
Lemma ok2_tl : forall v, ok2 v -> ok2 (tl (tl v)).
Proof.
 unfold ok2,above. intros [|a [|b [|c t]]] [_ R];cbn [tl hd] in *;try solve [split;[lia|constructor]].
 inversion R as [|r s e f];subst. inversion f; subst. split;[lia|assumption].
Qed.
Lemma ok2_hd : forall v, ok2 v -> 4<=hd 4 (tl v).
Proof. intros [|a [|b t]] [_ H];cbn [tl hd] in *;[lia|lia|inversion H;assumption]. Qed.
Lemma valid_ok2 : forall v, valid v -> ok2 v.
Proof.
 intros [|a w] H;[contradiction|]. destruct H as [[A B] C].
 split;[assumption|]. unfold above. eapply Forall_impl;[|exact C].
 intros x [_ D]. exact D.
Qed.
Lemma rich_ok2 : forall v m t, 2<=m -> 2<=t -> rich v m t -> ok2 v.
Proof.
 unfold ok2. intros [|x v] m t M T [A [B C]];cbn [hd tl length] in *;[lia|].
 split;[lia|]. exact (above_cut 4 (t+2) v ltac:(lia) C).
Qed.
Lemma rich_down : forall v n m t s, n<=m -> s<=t -> rich v m t -> rich v n s.
Proof.
 intros v n m t s N D [A [B C]]. split;[exact A|]. split;[lia|].
 eapply above_cut; [|exact C]. lia.
Qed.
Lemma head4_same : forall v, 2<=length v -> hd 4 v=hd 0 v.
Proof. intros [|x l] H; [cbn in H;lia|reflexivity]. Qed.
Lemma rich_second : forall v m t, rich v m t -> t+2<=hd 4 (tl v).
Proof. intros [|a [|b l]] m t [H [_ K]];cbn [length tl hd] in *;
 [lia|lia|inversion K;assumption]. Qed.

Lemma fpos : forall k v, 1<=k -> f k v=evalR k v 12.
Proof. intros [|k] v H; [lia|reflexivity]. Qed.
Lemma first_f : forall k v, 1<=k -> hd 0 (f k v)=hd 4 (tl v)-2.
Proof.
 intros [|k] v H; [lia|]. rewrite fpos by lia. rewrite evalR_succ. reflexivity.
Qed.
Lemma empty_it : forall k, Nat.iter k emptyF [14]=[20*2^k-6].
Proof. induction k; [reflexivity|]. rewrite its,IHk,Nat.pow_succ_r'.
 unfold emptyF. cbn [hd]. f_equal. pose proof (Nat.pow_nonzero 2 k ltac:(lia)). lia.
Qed.
Lemma eval_one : forall v, evalR 1 v 12 = [hd 4 (tl v)-2; big 1 (hd 4 v)+2].
Proof.
 intros. rewrite big1,evalR_succ. change (f 0) with emptyF.
 change (evalR 0 (tl (tl v)) 12) with [14]. rewrite empty_it,Nat.add_1_r,Nat.pow_succ_r'.
 f_equal. f_equal. pose proof (Nat.pow_nonzero 2 (hd 4 v) ltac:(lia)). lia.
Qed.

Definition strong (k:nat) :=
 forall v, ok2 v -> above (big k (hd 4 v)+2) (tl (f k v)).
Lemma rich_next : forall k, 1<=k -> strong k ->
 forall v m t, 2<=m -> 2<=t -> rich v m t -> rich (f k v) t (big k m).
Proof.
 intros k K B v m t M T L. destruct L as [D [E F]].
 split; [rewrite f_length;lia|]. split.
 - rewrite first_f by lia. pose proof (rich_second _ _ _ (conj D (conj E F))). lia.
 - specialize (B v (rich_ok2 _ _ _ M T (conj D (conj E F)))).
   eapply above_cut;[|exact B]. apply Nat.add_le_mono_r.
   apply big_inc; [lia|lia|rewrite head4_same by lia;exact E].
Qed.

Lemma fat_next : forall k, 1<=k -> strong k ->
 forall v m, 2<=m -> fat v m -> fat (f k v) m.
Proof.
 intros k K B v m M H. pose proof (rich_next _ K B v m m M M H) as L.
 unfold fat. eapply rich_down;[apply Nat.le_refl| |exact L]. pose proof (big_grows _ K m M). lia.
Qed.
Lemma fat_pair : forall k, 1<=k -> strong k ->
 forall v m, 2<=m -> fat v m -> fat (f k (f k v)) (big k m).
Proof.
 intros k K B v m M H. pose proof (big_grows _ K m M).
 exact (rich_next _ K B _ m (big k m) M ltac:(lia) (rich_next _ K B v _ _ M M H)).
Qed.
Lemma fat_it : forall k, 1<=k -> strong k ->
 forall d n v m, 2*d<=n -> 2<=m -> fat v m ->
 fat (Nat.iter n (f k) v) (Nat.iter d (big k) m).
Proof.
 intros k K B d. induction d as [|d IH];intros n v m D M H.
 - rewrite it0. apply (iter_invariant (fun w=>fat w m));[|exact H].
   intros. apply fat_next;assumption.
 - replace n with (S (S (n-2))) by lia. rewrite !its.
   apply fat_pair; [lia|exact B|pose proof (iter_low _ (big_grows _ K) d m M); lia|].
   apply IH;assumption || lia.
Qed.
Lemma big_tail : forall k, 1<=k -> strong k.
Proof.
 intros [|k] K;[lia|]. clear K. induction k as [|k IH];intros v O.
 - rewrite fpos by lia. rewrite eval_one. constructor;[apply Nat.le_refl|constructor].
 - set (j:=S k). assert (J:1<=j) by (unfold j;lia).
   change (above (big (S j) (hd 4 v)+2) (tl (f (S j) v))).
   rewrite fpos by lia. rewrite evalR_succ, bigS by lia. cbn [tl].
   set (w:=tl (tl v)). set (u:=hd 4 v).
   assert (U:2<=u) by (exact (proj1 O)).
   assert (Ow:ok2 w) by (apply ok2_tl;exact O).
    assert (F:fat (f j (evalR j w 12)) 6).
   { rewrite <- fpos by lia.
     pose proof (IH w Ow) as T. fold j in T. pose proof (f_length j w) as L.
     pose proof (big_grows j J (hd 4 w) (proj1 Ow)) as R.
     assert (H:rich (f j w) 2 6).
     { split;[lia|]. split.
       - rewrite first_f by lia. pose proof (ok2_hd _ Ow);lia.
       - exact (above_cut 8 (big j (hd 4 w)+2) _ ltac:(lia) T). }
      pose proof (rich_next j J IH _ 2 6 ltac:(lia) ltac:(lia) H).
     unfold fat. eapply rich_down;[apply Nat.le_refl| |eassumption].
     pose proof (big_grows j J 2 ltac:(lia));lia. }
   rewrite Nat.add_1_r,itr.
   pose proof (half u). pose proof (fat_it j J IH (u/2) u _ 6 ltac:(lia) ltac:(lia) F) as T.
   set (y:=Nat.iter (u/2) (big j) 6).
   assert (D:6<=y) by (pose proof (iter_low _ (big_grows _ J) (u/2) 6 ltac:(lia));unfold y;lia).
   replace (y-2+2) with y by lia.
   fold y in T.
   destruct (Nat.iter u (f j) (f j (evalR j w 12))) as [|b t];
     destruct T as [L [H1 H2]];cbn [hd tl length] in *;[lia|].
   constructor;[exact H1|]. eapply above_cut;[|exact H2]. lia.
Qed.
