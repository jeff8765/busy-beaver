(** Evaluate arbitrary regular subruns (including repeated ones)
    using a single signed displacement on each scalar. *)
From Split Require Export GRegular.
From SplitCert Require Export Fold.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition plusN x n := offset x (Z.of_nat n).
Definition drifting x u (a:Z) := ladd x (scale a u).
Definition driftingN x u a := drifting x u (Z.of_nat a).
Definition before_last x u a := driftingN x (offset u (-1)) a.
Lemma plusN_ok : forall l x v n, number l x=Z.of_nat v ->
 number l (plusN x n)=Z.of_nat (v+n).
Proof. intros. unfold plusN. rewrite offset_ok,H,Nat2Z.inj_add. reflexivity. Qed.
Lemma drifting_ok : forall l x v u q a, number l x=Z.of_nat v -> number l u=Z.of_nat q ->
 number l (drifting x u a)=(Z.of_nat v+Z.of_nat q*a)%Z.
Proof. intros. unfold drifting. rewrite ladd_ok,scale_ok,H,H0. ring. Qed.
Lemma driftingN_ok : forall l x v u q a, number l x=Z.of_nat v -> number l u=Z.of_nat q ->
 number l (driftingN x u a)=Z.of_nat (v+q*a).
Proof.
 intros. unfold driftingN. rewrite (drifting_ok _ _ _ _ _ _ H H0).
 rewrite Nat2Z.inj_add,Nat2Z.inj_mul. reflexivity.
Qed.
Lemma last_count : forall l u q, 1<=q -> number l u=Z.of_nat q ->
 number l (offset u (-1))=Z.of_nat (q-1).
Proof. intros. rewrite offset_ok,H0. lia. Qed.
Lemma before_last_ok : forall l x v u q a, 1<=q -> number l x=Z.of_nat v -> number l u=Z.of_nat q ->
 number l (before_last x u a)=Z.of_nat (v+(q-1)*a).
Proof.
 intros. exact (driftingN_ok _ _ _ _ _ _ H0 (last_count _ _ _ H H1)).
Qed.

Definition regular_end (x:table) (u:lin) (s:slope) :=
 let h:=drifting (regH x) u (gainH s) in
 let j:=driftingN (indexJ x) u (gainJ s) in
 let newTable:=Table (purse x) j h (endZ s) in
 match visits s with
 | None=>Some (newTable (high x) (epoch x) (peeks x))
 | Some a=>
   let first:=plusN (indexJ x) (initial a) in
   let base:=before_last (indexJ x) u (gainJ s) in
   if leq (size x) (high x) first then
     Some (newTable (plusN base (latest a)) (new_epoch x first)
              (twin (plusN base (penult a))))
   else None
 end.

Lemma regular_end_ok : forall x u s l h z v H k r q h' w p y,
 models x l h z v H k r -> 1<=q -> number l u=Z.of_nat q ->
 Z.of_nat h'=(Z.of_nat h+Z.of_nat q*gainH s)%Z ->
 vlevel (endZ s) w=vlevel z v+q*gainJ s ->
 trail v p w -> accounts s (vlevel z v) q p ->
 regular_end x u s=Some y -> honest y l (State h' (endZ s) w).
Proof.
 intros x u s l h z v H k r q h' w p y M Q U R J T A E.
 pose proof (inherited (peeks x)).
 pose proof (drifting_ok l _ _ _ _ (gainH s) (height M) U) as N.
 rewrite <-R in N. pose proof (driftingN_ok l _ _ _ _ (gainJ s) (tally M) U) as Y.
 rewrite <-J in Y.
 unfold regular_end in E. unfold accounts in A. destruct (visits s) as [a|] eqn:V.
 - cbn zeta in A. destruct A as [t [P [L S]]]. subst p.
   destruct (leq _ _ _) eqn:D;[|discriminate]. inversion E;subst y;clear E.
   pose proof (plusN_ok _ _ _ (initial a) (tally M)) as F.
   pose proof (prepare_frame _ _ _ _ _ _ _ _ _ _ M F D) as B.
   destruct (trail_two _ _ _ _ _ _ _ _ _ _ B ltac:(lia) T S ltac:(lia)) as [K [r' [C [W X]]]].
   pose proof (before_last_ok _ _ _ _ _ (gainJ s) Q (tally M) U) as Base.
   exists K,(vlevel z v+(q-1)*gainJ s+latest a),r'. constructor.
   + exact (funded_sub _ _ _ _ C (wallet_ok M)).
   + exact N.
   + reflexivity.
   + exact Y.
   + exact (plusN_ok _ _ _ _ Base).
   + exact W.
   + exists (vlevel z v+(q-1)*gainJ s+penult a). split;[exact (plusN_ok _ _ _ _ Base)|exact X].
 - subst p. inversion E;subst y;clear E.
   destruct (trail_none _ _ _ _ _ _ _ (fringe M) ltac:(lia) T) as [W [B C]].
   exists H,k,r. constructor.
   + exact (wallet_ok M).
   + exact N.
   + reflexivity.
   + exact Y.
   + exact (latest_level M).
   + exact W.
   + exact (depicts_same _ _ _ _ _ _ _ (entries M) B C).
Qed.

Definition odd_bit x := Z.odd (free x).
Definition regular (p:list op) (x:table) (u:lin) : option table :=
 let bit:=odd_bit (regH x) in
 if parity (regH x) bit then
   match inspect p (tailZ x) bit with
   | None=>None
   | Some s =>
     if (agrees u (lit 1) || repeatable (tailZ x) s) &&
        leq (size x) (lit (needH s)) (regH x) &&
        leq (size x) (lit (needH s)) (drifting (regH x) (offset u (-1)) (gainH s))
     then regular_end x u s
     else None
   end
 else None.

Lemma odd_conv : forall n, Z.odd (Z.of_nat n)=Nat.odd n.
Proof.
 induction n;[reflexivity|].
 rewrite Nat2Z.inj_succ,Z.odd_succ,Nat.odd_succ,<-Z.negb_odd,IHn.
 unfold Nat.odd. rewrite negb_involutive. reflexivity.
Qed.
Lemma parity_nat : forall x b l h, parity x b=true -> number l x=Z.of_nat h ->
 Nat.odd h=b.
Proof.
 intros x b l h P E. pose proof (parity_ok x b P l) as I.
 rewrite E, odd_conv in I. exact I.
Qed.
Lemma regular_ok : forall p x u y l r q, honest x l r -> 1<=q ->
 number l u=Z.of_nat q -> regular p x u=Some y ->
 exists s, honest y l s /\ times (follows p) q r s.
Proof.
 intros p x u y l [h z v] q [H [k [r M]]] Q U E.
 change (models x l h z v H k r) in M.
 unfold regular in E. destruct (parity _ _) eqn:D;[|discriminate].
 rewrite (flag_ok M) in E.
 destruct (inspect _ _ _) as [s|] eqn:I;[|discriminate].
 destruct (_ && _) eqn:T;[|discriminate].
 apply andb_true_iff in T as [B A]. apply andb_true_iff in B as [C B].
 apply orb_true_iff in C.
 assert (G:q=1 \/ repeatable z s=true).
 { destruct C as [C|C];[|auto]. left. pose proof (agrees_ok _ _ C l) as K.
   rewrite U,lit_ok in K. lia. }
 pose proof (funds (wallet_ok M)) as L. pose proof (count_vars (wallet_ok M)) as N.
 pose proof (leq_ok _ _ _ A l L N) as X. pose proof (leq_ok _ _ _ B l L N) as Y.
 rewrite lit_ok,(drifting_ok _ _ _ _ _ _ (height M) (last_count _ _ _ Q U)) in X.
 rewrite lit_ok,(height M) in Y.
 destruct (regular_checked p z _ s h v q I (parity_nat _ _ _ _ D (height M))
    (min_level _ _ _ _ _ _ _ _ M) Q G Y X)
    as [h' [w [a [R [R0 [J [T V]]]]]]].
 exists (State h' (endZ s) w). split;[|exact R].
 eapply regular_end_ok; eassumption.
Qed.
