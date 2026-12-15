(** Exact signs by the first nonzero coefficient.
    Equality and division use coefficient identities in Linear.v. *)
From GCert Require Export Linear.
Set Default Goal Selector "!".
Open Scope Z_scope.

Definition separation := 2^1024.
Lemma sep_small : 1<=separation.
Proof. vm_compute. discriminate. Qed.
Inductive spaced : list Z -> Prop :=
| sp_nil : spaced []
| sp_push : forall a l, spaced l -> separation*(hd 0 l+1)<=a -> spaced (a::l).

Lemma sp_pos : forall l, spaced l -> 0<=hd 0 l.
Proof.
 intros l L. induction L;[reflexivity|]. cbn [hd].
 pose proof sep_small. nia.
Qed.
Lemma sp_tail : forall a l, spaced (a::l) -> spaced l /\ separation*(hd 0 l+1)<=a.
Proof. intros. inversion H;subst;auto. Qed.
Lemma sp_up : forall a l, spaced (a::l) -> hd 0 l+1<=a.
Proof.
 intros a l H. destruct (sp_tail _ _ H) as [T U].
 pose proof (sp_pos _ T). pose proof sep_small. nia.
Qed.
Fixpoint cost (c:list Z) :=
 match c with []=>0 | a::t=>Z.abs a+cost t end.
Lemma cost_ok : forall c, 0<=cost c.
Proof. induction c;cbn [cost];lia. Qed.
Lemma dot_modulus : forall c l, spaced l -> Z.abs (dot c l)<=cost c * hd 0 l.
Proof.
 induction c;intros l S.
 - change (0<=0*hd 0 l). lia.
 - destruct l as [|u l].
   + rewrite dot_nil. cbn [hd]. lia.
   + pose proof (sp_up u l S). pose proof (cost_ok c).
     destruct (sp_tail _ _ S) as [R U]. specialize (IHc _ R).
     rewrite dot_cons. eapply Z.le_trans;[apply Z.abs_triangle|].
     rewrite Z.abs_mul. cbn [cost hd]. pose proof (sp_pos l R).
     rewrite (Z.abs_eq u) by lia. nia.
Qed.
Fixpoint positive_combo (n:nat) (b:Z) (c:list Z) {struct c} : bool :=
 match c with
 | [] => 0 <? b
 | x::t =>
   match n with
   | O => false
   | S j => if x =? 0 then positive_combo j b t
            else (0 <? x) && ((Z.abs b+cost t) <? separation)
   end
 end.
Lemma pos_eval : forall c b l, spaced l -> positive_combo (length l) b c=true ->
 0<b+dot c l.
Proof.
 induction c; intros b l L H.
 - apply Z.ltb_lt in H. change (0<b+0). lia.
 - destruct l as [|y l];[discriminate|].
   destruct (sp_tail _ _ L) as [T U].
   cbn [positive_combo length] in H. rewrite dot_cons.
   destruct (a=?0) eqn:R.
   + apply Z.eqb_eq in R. subst. cbn [Z.mul]. exact (IHc b l T H).
   + apply andb_true_iff in H as [P Q]. apply Z.ltb_lt in P,Q.
     pose proof (cost_ok c). pose proof (dot_modulus c l T). pose proof (sp_pos l T).
     pose proof sep_small.
     assert (Z.abs b+cost c*hd 0 l<separation*(hd 0 l+1)) by nia.
     assert (y<=a*y) by nia. lia.
Qed.
Definition lpos (n:nat) x := positive_combo n (free x) (coef x).
Definition lnonneg n x := lpos n (offset x 1).
Definition less n x y := lpos n (lsub y x).
Definition leq n x y := lnonneg n (lsub y x).
Lemma lpos_ok : forall n x, lpos n x=true ->
 forall l, spaced l -> length l=n -> 0<number l x.
Proof. intros n x P l L E. subst. exact (pos_eval _ _ l L P). Qed.
Lemma lnonneg_ok : forall n x, lnonneg n x=true ->
 forall l, spaced l -> length l=n -> 0<=number l x.
Proof.
 intros n x P l L E. pose proof (lpos_ok n _ P l L E) as G. rewrite offset_ok in G. lia.
Qed.
Lemma less_ok : forall n x y, less n x y=true ->
 forall l, spaced l -> length l=n -> number l x<number l y.
Proof.
 intros n x y P l L E. pose proof (lpos_ok n _ P l L E) as G. rewrite lsub_ok in G. lia.
Qed.
Lemma leq_ok : forall n x y, leq n x y=true ->
 forall l, spaced l -> length l=n -> number l x<=number l y.
Proof.
 intros n x y P l L E. pose proof (lnonneg_ok n _ P l L E) as G. rewrite lsub_ok in G. lia.
Qed.
