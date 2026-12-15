(** Interpretation of a compressed right-hand description. *)
From SplitCert Require Export Wallet Engine.
Set Default Goal Selector "!".
Open Scope nat_scope.

Inductive seen :=
| startup
| twin (p:lin)
| single
| dipped.

Definition retained_count (u:seen) :=
 match u with single=>2 | _=>3 end.
Lemma inherited : forall u, 2<=retained_count u.
Proof. destruct u;cbn;lia. Qed.
Definition depicts (H:history) (l:list Z) (k e:nat) (v:list nat) (u:seen) :=
 match u with
 | startup => True
 | dipped => 1<=k /\ raised H e (k-1) 6 (hd 0 v)
 | single => raised H e k 4 (hd 0 v)
 | twin p => exists m, number l p=Z.of_nat m /\ two H e m k v
 end.
Definition front_code (q:lin) (u:seen) : option (lin*nat) :=
 match u with
 | startup=>None
 | single=>Some(q,4)
 | dipped=>Some(offset q (-1),6)
 | twin p=>Some(p,6)
 end.
Lemma depicts_open : forall H l k e v u q p d, depicts H l k e v u ->
 number l q=Z.of_nat k -> front_code q u=Some(p,d) ->
 exists m, number l p=Z.of_nat m /\ raised H e m d (hd 0 v).
Proof.
 intros H l k e v [|t| |] q p d A K E;inversion E;subst.
 - destruct A as [m [U [V _]]]. exists m;auto.
 - exists k. split;assumption.
 - destruct A as [P A]. exists (k-1). split;[|exact A]. rewrite offset_ok,K.
   (* The dropped view is formed only at a positive upper level. *)
   lia.
Qed.
Lemma depicts_same : forall H l k e v u w, depicts H l k e v u ->
 hd 0 w=hd 0 v -> second w=second v -> depicts H l k e w u.
Proof.
 intros H l k e v [|p| |] w B U V;[exact I| | |].
 - destruct B as [m [T D]]. exists m. split;[exact T|]. unfold two. rewrite U,V. exact D.
 - cbn [depicts]. rewrite U. exact B.
 - cbn [depicts]. rewrite U. exact B.
Qed.

Record table := Table {
 purse : wallet;
 indexJ : lin;
 regH : lin;
 tailZ : bool;
 high : lin;
 epoch : nat;
 peeks : seen
}.

Record models (x:table) (l:list Z) (h:nat) (z:bool) (v:list nat) (H:history) (k r:nat) : Prop := {
 wallet_ok : funded H l (purse x);
 height : number l (regH x)=Z.of_nat h;
 flag_ok : tailZ x=z;
 tally : number l (indexJ x)=Z.of_nat (vlevel z v);
 latest_level : number l (high x)=Z.of_nat k;
 fringe : frame H k r (epoch x) (retained_count (peeks x)) v;
 entries : depicts H l k (epoch x) v (peeks x)
}.
Arguments wallet_ok {x l h z v H k r} _.
Arguments height {x l h z v H k r} _.
Arguments flag_ok {x l h z v H k r} _.
Arguments tally {x l h z v H k r} _.
Arguments latest_level {x l h z v H k r} _.
Arguments fringe {x l h z v H k r} _.
Arguments entries {x l h z v H k r} _.
Definition honest (x:table) (l:list Z) (b:regs) :=
 exists H k r, models x l (remH b) (flag b) (vec b) H k r.
Definition size x := width (purse x).
Lemma honest_info : forall x l b, honest x l b -> spaced l /\ length l=size x /\
 number l (regH x)=Z.of_nat (remH b).
Proof.
 intros x l b [H [k [r M]]]. split;[exact (funds (wallet_ok M))|].
 split;[exact (count_vars (wallet_ok M))|exact (height M)].
Qed.
Lemma min_level : forall x l h z v H k r, models x l h z v H k r -> 2<=vlevel z v.
Proof.
 intros x l h z v H k r M. pose proof (inherited (peeks x)).
 destruct (flower (fringe M)) as [L _]. unfold vlevel;destruct z;lia.
Qed.
Definition new_epoch x p :=
 if less (size x) (high x) p then S (epoch x) else epoch x.
Lemma prepare_frame : forall x l h z v H k r p j,
 models x l h z v H k r -> number l p=Z.of_nat j -> leq (size x) (high x) p=true ->
 frame H j r (new_epoch x p) (retained_count (peeks x)) v.
Proof.
 intros x l h z v H k r p j M J P.
 pose proof (funds (wallet_ok M)) as F. pose proof (count_vars (wallet_ok M)) as L.
 pose proof (leq_ok _ _ _ P l F L) as G. rewrite (latest_level M),J in G.
 unfold new_epoch. destruct (less _ _ _) eqn:B.
 - pose proof (less_ok _ _ _ B l F L) as U. rewrite (latest_level M),J in U.
   eapply frame_lift;[exact (fringe M)|lia|].
   eapply budget_raise;[exact (fbudget (fringe M))|lia].
 - eapply at_higher;[exact (fringe M)|lia].
Qed.

Definition start_table :=
 Table initial_wallet (lit 3) (heat initial_wallet) false (lit 4) 0 startup.
Lemma honest_start : exists l, honest start_table l (State commonA false commonV).
Proof.
 destruct first_wallet as [l [W U]]. exists l,initialH,4,100. constructor;
    [exact W|exact U|reflexivity| |reflexivity|exact initial_frame|exact I].
 change (number l (lit 3)=Z.of_nat (length commonV-1)).
 unfold commonV. rewrite f_length;reflexivity.
Qed.

Lemma all_lift : forall l u m, vals (u::l) (map lift m)=vals l m.
Proof. intros. unfold vals. rewrite map_map. apply map_ext. intros. apply lift_ok. Qed.
Lemma all_indep : forall l u y m, forallb indep m=true -> vals (y::l) m=vals (u::l) m.
Proof.
 intros l u y m M. unfold vals. apply map_ext_in. intros p P. apply indep_ok.
 eapply forallb_forall;eassumption.
Qed.
