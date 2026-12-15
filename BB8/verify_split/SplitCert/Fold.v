From SplitCert Require Export Table.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition foldW (x:table) (m:list lin) :=
 match peeks x with
 | twin p =>
   let s:=purse x in
   if vanishes (regH x) && (hot s <? epoch x) then
    let t:=raised_wallet s (epoch x) p 6 in
    Some (Table t (lift (offset (indexJ x) (-1))) (heat t) (tailZ x) (lift (high x)) (epoch x) single,
          map lift m)
   else None
 | _=>None
 end.
Lemma foldW_ok : forall x m y n l r, honest x l r -> foldW x m=Some (y,n) ->
 exists t s, honest y t s /\ vals t n=vals l m /\ follows [ow] r s.
Proof.
 intros x m y n l [h z v] [H [k [u M]]] F.
 change (models x l h z v H k u) in M.
 unfold foldW in F. destruct (peeks x) as [|p| |] eqn:P;try discriminate.
 destruct (_ && _) eqn:T;[|discriminate]. inversion F;subst y n;clear F.
 apply andb_true_iff in T as [R G]. apply Nat.ltb_lt in G.
 pose proof (vanish_ok _ R l) as V. rewrite (height M) in V.
 assert (h=0) by lia. subst h.
 pose proof (entries M) as E. rewrite P in E. destruct E as [a [J [B C]]].
 pose proof (fringe M) as D. rewrite P in D.
 destruct (flower D) as [L _]. change (4<=length v) in L.
 destruct v as [|b v];[cbn in L;lia|]. cbn [length] in L.
 destruct (put_above _ _ _ _ _ _ _ _ (wallet_ok M) (border (fbudget D)) J B G)
    as [w [W A]].
 exists (w::l),(State b z v). split.
 - exists H,k,u. constructor.
   + exact W.
   + exact A.
   + exact (flag_ok M).
   + cbn [indexJ]. rewrite lift_ok,offset_ok,(tally M). unfold vlevel.
     destruct z;cbn [length vec flag];lia.
   + cbn [high]. rewrite lift_ok. exact (latest_level M).
   + exact (frame_pop _ _ _ _ 2 _ _ D).
   + exact C.
 - split;[apply all_lift|]. eapply fol_cons;[apply ps_fold;destruct v;[cbn in L;lia|discriminate]|constructor].
Qed.
