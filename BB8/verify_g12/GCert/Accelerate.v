(** The accelerated scripts include both the regular case and five
    arrangements of 22 operations with resets. *)
From GCert Require Export Renew.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition same_op (x y:op) :=
 match x,y with
 | ow,ow | oz,oz => true
 | ov a,ov b | op1 a,op1 b => Nat.eqb a b
 | _,_=>false
 end.
Fixpoint same_ops (x y:list op) :=
 match x,y with
 | [],[]=>true
 | a::s,b::t=>same_op a b && same_ops s t
 | _,_=>false
 end.
Lemma same_op_ok : forall a b, same_op a b=true -> a=b.
Proof.
 destruct a,b;cbn;try discriminate;try reflexivity;intro H;apply Nat.eqb_eq in H;congruence.
Qed.
Lemma same_ops_ok : forall s t, same_ops s t=true -> s=t.
Proof.
 induction s;intros [|a' t] H;try discriminate;[reflexivity|].
 apply andb_true_iff in H as [E F]. f_equal;[apply same_op_ok|apply IHs];assumption.
Qed.

Definition grouped (x:table) (m:list lin) (u:lin) (a b g c:nat) :=
 let j:=indexJ x in
 let first:=plusN j a in
 if negb (tailZ x) && parity (regH x) false && leq (size x) (lit 4) (regH x) &&
    leq (size x) (high x) first then
   let e:=new_epoch x first in
   let p:=plusN (plusN (plusN (before_last j u (a+b+g+c)) a) b) g in
   renew (purse x) m e p 6 e (driftingN j u (a+b+g+c)) p
 else None.
Lemma grouped_ok : forall a b g c x u m y n l r q, honest x l r ->
 1<=q -> number l u=Z.of_nat q -> grouped x m u a b g c=Some(y,n) ->
 exists t s, honest y t s /\ vals t n=vals l m /\ times (follows (pattern a b g c)) q r s.
Proof.
 intros a b g c x u m y n l [h z v] q [H [k [r M]]] Q U E.
 change (models x l h z v H k r) in M.
 unfold grouped in E. destruct (_ && _) eqn:T;[|discriminate].
 repeat rewrite andb_true_iff in T. destruct T as [[[Z P] D] B].
 rewrite (flag_ok M) in Z. destruct z;[discriminate|].
 pose proof (leq_ok _ _ _ D l (funds (wallet_ok M)) (count_vars (wallet_ok M))) as Y.
 rewrite lit_ok,(height M) in Y.
 assert (G:good 4 h).
 { pose proof (parity_nat _ _ _ _ P (height M)) as A. split;[|lia].
   unfold Nat.odd in A. apply negb_false_iff in A. exact A. }
 pose proof (tally M) as J. set (j:=vlevel false v) in *.
 assert (L:length v=j+1) by (unfold j,vlevel;destruct (flower (fringe M));lia).
 pose proof (plusN_ok _ _ _ a J) as F.
 pose proof (prepare_frame _ _ _ _ _ _ _ _ _ _ M F B) as W.
 destruct (patterns a b g c q _ _ _ _ _ _ _ j Q W (inherited (peeks x)) L G ltac:(lia))
    as [K [s [w [t [V [A [N [I [R [_ Run]]]]]]]]]].
 pose proof (plusN_ok _ _ _ g (plusN_ok _ _ _ b (plusN_ok _ _ _ a (before_last_ok _ _ _ _ _ (a+b+g+c) Q J U)))) as J1.
 pose proof (driftingN_ok _ _ _ _ _ (a+b+g+c) J U) as J2.
 destruct (renew_ok _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
    (funded_sub _ _ _ _ V (wallet_ok M)) J1 R J2 N J1 A I E) as [f [C X]].
 exists f,(State (t-2) false w). split;[exact C|]. auto.
Qed.

Definition arrangement p :=
 if same_ops p (pattern 3 0 0 0) then (3,0,0,0) else
 if same_ops p (pattern 0 3 0 0) then (0,3,0,0) else
 if same_ops p (pattern 1 0 0 2) then (1,0,0,2) else
 if same_ops p (pattern 0 0 3 0) then (0,0,3,0) else
 (0,0,0,3).
Definition accelerate (p:list op) (u:lin) (x:table) (m:list lin) :=
 match regular p x u with
 | Some y=>Some(y,m)
 | None=>
   let '(a,b,g,c):=arrangement p in
   if same_ops p (pattern a b g c) then grouped x m u a b g c else None
 end.
Lemma accelerate_ok : forall p u x m y n l r q, honest x l r -> 2<=q ->
 number l u=Z.of_nat q -> accelerate p u x m=Some(y,n) ->
 exists t s, honest y t s /\ vals t n=vals l m /\ times (follows p) q r s.
Proof.
 intros p u x m y n l r q M Q U E. unfold accelerate in E.
 destruct (regular _ _ _) as [x'|] eqn:T.
 - inversion E;subst. destruct (regular_ok _ _ _ _ _ _ q M ltac:(lia) U T) as [s [N R]].
   exists l,s;auto.
 - destruct (arrangement p) as [[[a b] g] c]. destruct (same_ops _ _) eqn:I;[|discriminate].
   apply same_ops_ok in I. rewrite I. eapply grouped_ok;try eassumption;lia.
Qed.
