(** Small affine expressions over unevaluated powers.
    The most recent variable comes first. The constant term is separate,
    so adding a small displacement never traverses the coefficient list. *)
From Coq Require Export List Bool ZArith Lia.
Export ListNotations.
Set Default Goal Selector "!".
Open Scope Z_scope.

Record lin := Lin { free:Z; coef:list Z }.
Definition lit (a:Z) := Lin a [].
Definition offset (x:lin) (a:Z) := Lin (free x+a) (coef x).
Definition lift (x:lin) := Lin (free x) (0::coef x).
Definition scale (k:Z) (x:lin) := Lin (k*free x) (map (Z.mul k) (coef x)).
Fixpoint vecadd (s t:list Z) : list Z :=
 match s,t with
 | [],_ => t
 | _,[] => s
 | x::s',y::t' => (x+y)::vecadd s' t'
 end.
Definition ladd (x y:lin) := Lin (free x+free y) (vecadd (coef x) (coef y)).
Definition lsub (x y:lin) := ladd x (scale (-1) y).
Definition indep (x:lin) := hd 0 (coef x) =? 0.
Definition number (xs:list Z) (x:lin) := free x+
  fold_right (fun ab total=>fst ab * snd ab + total) 0 (combine (coef x) xs).
Definition dot (c xs:list Z) :=
  fold_right (fun ab total=>fst ab * snd ab + total) 0 (combine c xs).
Lemma number_dot : forall xs x, number xs x=free x+dot (coef x) xs.
Proof. reflexivity. Qed.
Lemma dot_cons : forall c x a l, dot (c::x) (a::l)=c*a+dot x l.
Proof. reflexivity. Qed.
Lemma dot_nil : forall c, dot c []=0.
Proof. destruct c;reflexivity. Qed.
Lemma dot_add : forall s t u, dot (vecadd s t) u=dot s u+dot t u.
Proof.
 induction s; intros t u.
 - reflexivity.
 - destruct t as [|b t];[rewrite Z.add_0_r;reflexivity|].
   destruct u as [|c u];[rewrite !dot_nil;reflexivity|].
   cbn [vecadd]. rewrite !dot_cons, IHs. ring.
Qed.
Lemma dot_scale : forall k s u, dot (map (Z.mul k) s) u=k*dot s u.
Proof.
 intros k s. induction s;intros [|b t];try solve [rewrite !dot_nil;ring].
 - change (0=k*0). ring.
 - cbn [map]. rewrite !dot_cons,IHs. ring.
Qed.
Lemma lit_ok : forall s x, number s (lit x)=x.
Proof. intros. change (x+0=x). ring. Qed.
Lemma offset_ok : forall s x b, number s (offset x b)=number s x+b.
Proof. intros. rewrite !number_dot. cbn [offset free coef]. ring. Qed.
Lemma lift_ok : forall s a x, number (a::s) (lift x)=number s x.
Proof. intros. rewrite !number_dot. cbn [lift free coef]. rewrite dot_cons. ring. Qed.
Lemma indep_ok : forall x, indep x=true -> forall s a b,
 number (a::s) x=number (b::s) x.
Proof.
 intros [v [|n c]] H s a b; [reflexivity|]. unfold indep in H. cbn [coef hd] in H.
 apply Z.eqb_eq in H. subst. reflexivity.
Qed.
Lemma ladd_ok : forall s x y, number s (ladd x y) = number s x + number s y.
Proof. intros. rewrite !number_dot. cbn [ladd free coef]. rewrite dot_add. ring. Qed.
Lemma scale_ok : forall s k x, number s (scale k x) = k*number s x.
Proof. intros. rewrite !number_dot. cbn [scale free coef]. rewrite dot_scale. ring. Qed.
Lemma lsub_ok : forall s x y, number s (lsub x y) = number s x - number s y.
Proof. intros. unfold lsub. rewrite ladd_ok,scale_ok. ring. Qed.
Definition vanishes x := (free x =? 0) && forallb (Z.eqb 0) (coef x).
Definition agrees x y := vanishes (lsub x y).
Lemma zero_dot : forall c, forallb (Z.eqb 0) c=true -> forall s, dot c s=0.
Proof.
 induction c;intros H [|b s]; try reflexivity. rewrite dot_cons.
 apply andb_true_iff in H as [A B]. apply Z.eqb_eq in A. rewrite IHc by assumption. subst;reflexivity.
Qed.
Lemma vanish_ok : forall x, vanishes x=true -> forall s, number s x=0.
Proof.
 intros x H s. apply andb_true_iff in H as [A B]. apply Z.eqb_eq in A.
 rewrite number_dot,zero_dot,A;assumption || reflexivity.
Qed.
Lemma agrees_ok : forall x y, agrees x y=true -> forall s, number s x=number s y.
Proof.
 intros x y H s. pose proof (vanish_ok _ H s) as D. rewrite lsub_ok in D. lia.
Qed.
Definition quotient (x:lin) (k:Z) :=
 Lin (free x/k) (map (fun a=>a/k) (coef x)).
Definition exactq (x:lin) (k:Z) :=
 let q:=quotient x k in if agrees (scale k q) x then Some q else None.
Lemma exactq_ok : forall x k q, exactq x k=Some q -> forall s, k*number s q=number s x.
Proof.
 intros x k q E s. unfold exactq in E.
 destruct (agrees _ _) eqn:H;[|discriminate]. inversion E;subst.
 pose proof (agrees_ok _ _ H s) as D. rewrite scale_ok in D. exact D.
Qed.
Definition parity (x:lin) (b:bool) := Bool.eqb (Z.odd (free x)) b && forallb Z.even (coef x).
Lemma parity_dot : forall c, forallb Z.even c = true -> forall s, Z.odd (dot c s)=false.
Proof.
 induction c; intros E [|a0 s];try reflexivity.
 apply andb_true_iff in E as [H T]. rewrite dot_cons,Z.odd_add,Z.odd_mul,IHc by assumption.
 rewrite <-Z.negb_even,H. reflexivity.
Qed.
Lemma parity_ok : forall x b, parity x b=true -> forall s, Z.odd (number s x)=b.
Proof.
 intros x b H s. apply andb_true_iff in H as [A B]. apply -> Bool.eqb_true_iff in A.
 rewrite number_dot,Z.odd_add,parity_dot by assumption. rewrite xorb_false_r. exact A.
Qed.
