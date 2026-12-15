(** Replace an intermediate head. All expressions carried over to the
    next stage must be independent of the old temporary variable. *)
From SplitCert Require Export Regular.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition renew (s:wallet) (m:list lin) i p d e j k :=
 if (old s <? i) && indep (best s) && indep p && indep j && indep k && forallb indep m then
   let t:=refreshed_wallet s i p d in
   Some (Table t j (offset (heat t) (-2)) false k e (twin k),m)
 else None.

Lemma renew_ok : forall s m i p d e j k y n l H a g J K r w,
 funded H l s ->
 number l p=Z.of_nat g -> raised H i g d a ->
 number l j=Z.of_nat J -> length w=J+1 -> number l k=Z.of_nat K ->
 frame H K r e 3 w -> two H e K K w -> renew s m i p d e j k=Some(y,n) ->
 exists t, honest y t (State (a-2) false w) /\ vals t n=vals l m.
Proof.
 intros s m i p d e j k y n [|u l] H a g J K r w W P R A L B T S F.
 - exfalso. apply (nonempty W). reflexivity.
 - unfold renew in F.
   destruct (_ && _) eqn:D;[|discriminate]. inversion F;subst y n;clear F.
   repeat rewrite andb_true_iff in D. destruct D as [[[[[I U] V] X] Y] Z].
   apply Nat.ltb_lt in I.
   destruct (put_in_place _ _ _ _ _ _ _ _ _ W (border (fbudget T)) P R I U V)
        as [f [C E]].
   assert (B0:number (f::l) k=Z.of_nat K) by (rewrite (indep_ok _ Y l f u);exact B).
   exists (f::l). split;[|apply all_indep;exact Z].
   exists H,K,r. constructor.
   + exact C.
   + change (number (f::l) (offset (heat (refreshed_wallet s i p d)) (-2))=Z.of_nat (a-2)). rewrite offset_ok,E. destruct (major R). lia.
   + reflexivity.
   + cbn [indexJ vlevel flag vec]. rewrite (indep_ok _ X l f u),A,L,Nat.add_sub. reflexivity.
   + exact B0.
   + exact T.
   + exists K. split;[exact B0|exact S].
Qed.

Definition after_zero x := offset (indexJ x) (-1).
Definition ready_zero x := tailZ x && parity (regH x) true &&
                           leq (size x) (high x) (after_zero x).
Lemma ready_ok : forall x l h z a v H k r, models x l h z (a::v) H k r ->
 ready_zero x=true -> z=true /\ Nat.odd h=true /\
 number l (after_zero x)=Z.of_nat (length v) /\
 frame H (length v) r (new_epoch x (after_zero x)) (retained_count (peeks x)) (a::v).
Proof.
 intros x l h z a v H k r M B. unfold ready_zero in B.
 repeat rewrite andb_true_iff in B. destruct B as [[Z P] E].
 rewrite (flag_ok M) in Z. subst z. split;[reflexivity|].
 split;[exact (parity_nat _ _ _ _ P (height M))|].
 assert (J:number l (after_zero x)=Z.of_nat (length v)).
 { unfold after_zero. rewrite offset_ok,(tally M). cbn [vlevel length]. lia. }
 split;[exact J|exact (prepare_frame _ _ _ _ _ _ _ _ _ _ M J E)].
Qed.
Definition single_reset x m :=
 if ready_zero x then
   match front_code (high x) (peeks x) with
   | Some (p,d) =>
     let j:=after_zero x in
     renew (purse x) m (epoch x) p d (new_epoch x j) j j
   | None=>None
   end
 else None.
Lemma single_ok : forall x m y n l b, honest x l b -> single_reset x m=Some (y,n) ->
 exists t s, honest y t s /\ vals t n=vals l m /\ follows reset b s.
Proof.
 intros x m y n l [h z v] [H [k [r M]]] F.
 change (models x l h z v H k r) in M.
 destruct v as [|a v];[exfalso;apply (fvalid (fringe M))|].
 unfold single_reset in F. destruct (ready_zero _) eqn:D;[|discriminate].
 destruct (front_code _ _) as [[p d]|] eqn:O;[|discriminate].
 destruct (depicts_open _ _ _ _ _ _ _ _ _ (entries M) (latest_level M) O)
    as [i [P R]].
 destruct (ready_ok _ _ _ _ _ _ _ _ _ M D) as [Z [E [J T]]]. subst z.
 pose proof (inherited (peeks x)) as G.
 destruct (retained_count (peeks x)) as [|t];[lia|].
 destruct (reset_frame _ _ _ _ _ h _ _ T ltac:(lia) eq_refl E)
    as [K [A [B [U V]]]].
 destruct (renew_ok _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
   (funded_sub _ _ _ _ A (wallet_ok M)) P (raised_sub _ _ _ _ _ _ A R)
   J (reset_length _ _ _) J B U F) as [f [X Y]].
 exists f,(State (a-2) false (resetF (length v) h v)). split;[exact X|]. auto.
Qed.

Definition boost x :=
 (hot (purse x) <? epoch x) && leq (size x) (regH x) (scale 2 (heat (purse x))).
Definition double_try x m :=
 if ready_zero x && boost x then
   match front_code (high x) (peeks x) with
   | Some _=>
     let j:=after_zero x in let i:=new_epoch x j in
     renew (purse x) m i j 6 (S i) j j
   | None=>None
   end
 else None.
Lemma double_ok : forall x m y n l b, honest x l b -> double_try x m=Some (y,n) ->
 exists t s, honest y t s /\ vals t n=vals l m /\ follows double_reset b s.
Proof.
 intros x m y n l [h z v] [H [k [r M]]] F.
 change (models x l h z v H k r) in M.
 destruct v as [|a v];[exfalso;apply (fvalid (fringe M))|].
 unfold double_try in F. destruct (_ && _) eqn:D;[|discriminate].
 destruct (front_code _ _) as [[p d]|] eqn:O;[|discriminate].
 destruct (depicts_open _ _ _ _ _ _ _ _ _ (entries M) (latest_level M) O)
    as [i [P R]].
 apply andb_true_iff in D as [D G]. apply andb_true_iff in G as [G C].
 apply Nat.ltb_lt in G.
 destruct (ready_ok _ _ _ _ _ _ _ _ _ M D) as [Z [E [J T]]]. subst z.
 pose proof (inherited (peeks x)) as L.
 destruct (retained_count (peeks x)) as [|t];[lia|].
 destruct (current (wallet_ok M)) as [oldH [level [X [_ [N _]]]]].
 pose proof (border (fbudget T) _ _ _ _ X (member R) G) as Y.
 change (gap oldH<=a) in Y.
 pose proof (leq_ok _ _ _ C l (funds (wallet_ok M)) (count_vars (wallet_ok M))) as D0.
 rewrite (height M),scale_ok,N in D0.
 destruct (reset_twice _ _ _ _ _ h _ _ _ T ltac:(lia) eq_refl E Y ltac:(lia))
    as [K [s [w [b [A [B [U [V [Q Run]]]]]]]]].
 destruct (renew_ok _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
    (funded_sub _ _ _ _ A (wallet_ok M)) J V J Q J B U F) as [f [X0 Y0]].
 exists f,(State (b-2) false w). split;[exact X0|]. auto.
Qed.
