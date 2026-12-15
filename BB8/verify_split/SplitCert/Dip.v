(** One reset can evaluate a level LOWER than the last four calls.
    Keep the previous upper level for budgeting and remember the actual
    lower level only for the first entry. No ordering of siblings is used. *)
From SplitCert Require Export Renew.
Set Default Goal Selector "!".
Open Scope nat_scope.

Lemma cap_lower_twice : forall j k m, 4<=j -> j<=k -> 12<=m ->
 Nat.iter 2 (big j) m <= big k (big k m).
Proof.
 intros j k m J K M. change (big j (big j m)<=big k (big k m)).
 pose proof (big_grows j ltac:(lia) m ltac:(lia)).
 eapply Nat.le_trans; [apply (big_level j k (big j m));lia|].
 apply big_inc; [lia|lia|apply big_level;lia].
Qed.

Lemma step_lower : forall H k r e d v j, frame H k r e d v -> 1<=d ->
 4<=j -> j<=k -> frame H k (r+2) e 3 (f j v).
Proof.
 intros H k r e d v j A D J K. destruct A as [B L U V].
 constructor.
 - apply (budget_enlarge _ _ _ _ _ _ B); lia.
 - apply front_f with d;assumption.
 - pose proof (healthy_top _ _ _ _ B) as M.
   eapply below_cut; [|exact (f_cap j _ _ ltac:(lia) M U)].
   replace (r+2) with (S (S r)) by lia. rewrite !top_s. apply cap_lower_twice;lia.
 - apply f_valid;exact V.
Qed.

Lemma many_lower : forall H k r e d v j q, frame H k r e d v -> 1<=d ->
 4<=j -> j<=k -> 1<=q -> frame H k (r+2*q) e 3 (Nat.iter q (f j) v).
Proof.
 intros H k r e d v j q T D J K A. induction A.
 - replace (r+2*1) with (r+2) by lia. exact (step_lower _ _ _ _ _ _ _ T D J K).
 - rewrite its. replace (r+2*S m) with (r+2*m+2) by lia.
   exact (step_lower _ _ _ _ _ _ _ IHA ltac:(lia) J K).
Qed.

Definition record_first (H:history) (e b:nat) : history :=
 fun i x => H i x \/ (i=e /\ x=b).
Lemma save_lower : forall H k r e v b, frame H k r e 3 v ->
 b=hd 0 v -> (forall i x, H i x -> i<e -> gap x<=b) ->
 frame (record_first H e b) k r e 3 v.
Proof.
 intros H k r e v b [B L U V] F G. constructor;[|exact L|exact U|exact V].
 assert (M:b<=top k r).
 { subst b. destruct v as [|x t];[contradiction|]. inversion U. assumption. }
 constructor.
 - exact (blevel B).
 - exact (bsize B).
 - intros i x j y X Y D. destruct X as [X|[-> ->]].
   + destruct Y as [Y|[-> ->]];[exact (border B _ _ _ _ X Y D)|exact (G _ _ X D)].
   + destruct Y as [Y|[-> ->]]; [pose proof (brank B Y);lia|lia].
 - intros i x [X|[-> _]];[exact (brank B X)|lia].
 - intros i x [X|[_ ->]];[exact (btop B X)|assumption].
 - intros i x [X|[-> _]] D;[exact (bgap B X D)|lia].
Qed.

Lemma lower_reset : forall H k r e d h a v j oldH,
 frame H k r e (S d) (a::v) -> 1<=d -> length v=j -> 4<=j -> j<=k ->
 Nat.odd h=true -> H e oldH -> oldH<=h ->
 exists K s, sub H K /\ frame K k s e 3 (resetF j h v) /\
 raised K e j 6 (hd 0 (resetF j h v)) /\
 follows reset (State h true (a::v)) (State (a-2) false (resetF j h v)).
Proof.
 intros H k r e d h a v j oldH T D L J K O X Y.
 pose proof (frame_push _ _ _ _ _ _ (frame_pop _ _ _ _ _ _ _ T)) as A.
 pose proof (many_lower _ _ _ _ _ _ _ (h+1) A D J K ltac:(lia)) as B.
 fold (seedF j h v) in B.
 pose proof (step_lower _ _ _ _ _ _ _ B ltac:(lia) J K) as U.
 pose proof (step_lower _ _ _ _ _ _ _ U ltac:(lia) J K) as W.
 change (frame H k (r+2*(h+1)+2+2) e 3 (resetF j h v)) in W.
 set (b:=hd 0 (resetF j h v)).
 assert (G : forall i x, H i x -> i<e -> gap x<=b).
 { intros i x M N. pose proof (border (fbudget T) i x e oldH M X N).
   destruct (flower W) as [_ [Q _]]. unfold margin in Q. unfold b. lia. }
 exists (record_first H e b),(r+2*(h+1)+2+2).
 split; [intros i x Z;left;assumption|].
 split; [apply save_lower;[exact W|reflexivity|exact G]|]. split.
 - change (raised (record_first H e b) e j 6 b). constructor.
   + right. auto.
   + lia.
   + unfold b,resetF,pairF. rewrite carries by (rewrite ?f_length;lia).
     pose proof (f_second _ _ 3 _ J ltac:(lia) (fvalid B) (flower B)) as F.
     pose proof (big_inc j ltac:(lia) 2 (margin (r+2*(h+1))) ltac:(lia)
        ltac:(pose proof (margin_lb (r+2*(h+1)));lia)).
     pose proof (big_head j ltac:(lia)). split;lia.
   + unfold b,resetF,pairF. rewrite carries by (rewrite ?f_length;lia).
     pose proof (f_second _ _ 3 _ J ltac:(lia) (fvalid B) (flower B)) as F.
     apply (dec_coded _ _ 4);[apply f_coded;[lia|exact (fvalid B)|apply seed_length]|lia].
 - apply reset_run;[assumption|apply (proj1 (fvalid T))|assumption].
Qed.

Definition try_lower x m :=
 let s:=purse x in let j:=after_zero x in let k:=high x in
 if tailZ x && parity (regH x) true && agrees j (offset k (-1)) &&
     leq (size x) (lit 4) j && (hot s =? epoch x) && leq (size x) (heat s) (regH x)
 then
   match front_code k (peeks x) with
   | Some (p,d) =>
     if (old s <? epoch x) && indep (best s) && indep p && indep j && indep k && forallb indep m
     then let t:=refreshed_wallet s (epoch x) p d in
       Some (Table t j (offset (heat t) (-2)) false k (epoch x) dipped,m)
     else None
   | _=>None
   end
 else None.

Lemma try_lower_ok : forall x m y n l b, honest x l b -> try_lower x m=Some(y,n) ->
 exists t s, honest y t s /\ vals t n=vals l m /\ follows reset b s.
Proof.
 intros x m y n [|u l] [h z v] [H [k [r M]]] C.
 - exfalso. apply (nonempty (wallet_ok M)). reflexivity.
 - change (models x (u::l) h z v H k r) in M.
   destruct v as [|a v];[exfalso;apply (fvalid (fringe M))|].
   unfold try_lower in C. destruct (_ && _) eqn:G;[|discriminate].
   destruct (front_code _ _) as [[p d]|] eqn:O;[|discriminate].
   destruct (_ && forallb indep m) eqn:D;[|discriminate]. inversion C;subst y n;clear C.
   repeat rewrite andb_true_iff in G,D.
   destruct G as [[[[[Z P] J] A] E] B].
   destruct D as [[[[[I U] V] F] Y] R].
   rewrite (flag_ok M) in Z. subst z. apply Nat.eqb_eq in E. apply Nat.ltb_lt in I.
   pose proof (wallet_ok M) as W.
   pose proof (parity_nat _ _ _ _ P (height M)) as N.
   assert (Q:number (u::l) (after_zero x)=Z.of_nat (length v)).
   { unfold after_zero. rewrite offset_ok,(tally M). cbn [vlevel length]. lia. }
   pose proof (agrees_ok _ _ J (u::l)) as L. rewrite offset_ok,Q,(latest_level M) in L.
   pose proof (leq_ok _ _ _ A _ (funds W) (count_vars W)) as Min. rewrite Q,lit_ok in Min.
   destruct (current W) as [oldH [level [X [_ [T _]]]]]. rewrite E in X.
   pose proof (leq_ok _ _ _ B _ (funds W) (count_vars W)) as G0.
   rewrite T,(height M) in G0.
   destruct (depicts_open _ _ _ _ _ _ _ _ _ (entries M) (latest_level M) O)
      as [i [S0 S1]].
   pose proof (inherited (peeks x)) as In. pose proof (fringe M) as Fr.
   destruct (retained_count (peeks x)) as [|t];[lia|].
   destruct (lower_reset _ _ _ _ _ h _ _ _ _ Fr ltac:(lia) eq_refl ltac:(lia)
        ltac:(lia) N X ltac:(lia)) as [K [s [Sub [Keep [Raised Run]]]]].
   destruct (put_in_place _ _ _ _ _ _ _ _ _ (funded_sub _ _ _ _ Sub W) (border (fbudget Keep))
       S0 (raised_sub _ _ _ _ _ _ Sub S1) I U V) as [w [D1 D2]].
   exists (w::l),(State (a-2) false (resetF (length v) h v)).
   split;[|split;[apply all_indep;exact R|assumption]].
   exists K,k,s. constructor.
   + exact D1.
   + change (number (w::l) (offset (heat (refreshed_wallet (purse x) (epoch x) p d)) (-2))
              = Z.of_nat (a-2)). rewrite offset_ok,D2. destruct (major S1). cbn [hd] in *. lia.
   + reflexivity.
   + cbn [indexJ vlevel flag vec]. rewrite (indep_ok _ F l w u),Q,reset_length,Nat.add_sub. reflexivity.
   + cbn [high]. rewrite (indep_ok _ Y l w u). exact (latest_level M).
   + exact Keep.
   + cbn [depicts peeks]. split;[lia|]. replace (k-1) with (length v) by lia. exact Raised.
Qed.

Definition reset_any x m :=
 if ready_zero x then single_reset x m else try_lower x m.
Lemma reset_any_ok : forall x m y n l b, honest x l b -> reset_any x m=Some(y,n) ->
 exists t s, honest y t s /\ vals t n=vals l m /\ follows reset b s.
Proof.
 intros x m y n l b M. unfold reset_any. destruct (ready_zero x).
 - apply single_ok,M.
 - apply try_lower_ok,M.
Qed.
Print Assumptions lower_reset.
Print Assumptions reset_any_ok.
