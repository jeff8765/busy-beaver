(** Exact integer operations used by the counter replay. Large values have
    three independent certificates, for size, low digits and dependence
    on the initial registers or the exposed powers. *)
From PairRound Require Export Boxes Rows.
Set Default Goal Selector "!".
Open Scope Z_scope.
Local Opaque factorM unitB.

Record env := Env { upto:N; table:line; cond:assumptions }.
Definition healthy E := ordered (upto E) (table E).
Record later E F : Prop := Later {
  ex_table:extension (upto E) (table E) (upto F) (table F);
  ex_cond:refines (cond E) (cond F)
}.
Arguments ex_table {_ _} _.
Arguments ex_cond {_ _} _.
Lemma later_refl E : later E E.
Proof. constructor; [apply ext_refl|apply refines_id]. Qed.
Lemma later_trans E F G : later E F -> later F G -> later E G.
Proof.
 intros [A B] [D J]. constructor; [eapply ext_trans|eapply refines_cat]; eauto.
Qed.

Inductive scalar := lit (c:Z) | high (c:Z) (s:box) (p:prec) (r:row).
Definition represents E t x :=
 match t with
 | lit c=>x=c
 | high c s p r=>
     covers (upto E) (table E) s x /\ congr p x c /\ affine (cond E) p r (x-c)
 end.
Definition natural E t (x:nat) := represents E t (Z.of_nat x).
Lemma rep_later E F t x : later E F -> represents E t x -> represents F t x.
Proof.
 intros [A B]. destruct t as [c|c s p r]; cbn [represents]; auto.
 intros [D [J K]]. split; [eapply cover_later; eauto|].
 split; [assumption|eapply affine_later; eauto].
Qed.
Lemma nat_later E F t x : later E F -> natural E t x -> natural F t x.
Proof. apply rep_later. Qed.
Lemma lit_ok E x : represents E (lit x) x.
Proof. reflexivity. Qed.

Definition plusC t d :=
 match t with
 | lit c=>lit (c+d)
 | high c s p r=>high (c+d) (grow_box s (Z.abs d)) p r
 end.
Lemma plus_ok E t x d : healthy E -> represents E t x -> represents E (plusC t d) (x+d).
Proof.
 intros A. destruct t as [c|c s p r]; cbn [represents plusC].
 - intros ->; reflexivity.
 - intros [D [J K]]. split; [eapply bump_ok; eauto|].
   unfold congr in *. replace (x+d-(c+d)) with (x-c) by ring. auto.
Qed.

Definition addC t u :=
 match t,u with
 | lit c,_=>plusC u c
 | _,lit d=>plusC t d
 | high c s p r,high d v q w=>high (c+d) (combine_box s v) (reduce p q) (radd r w)
 end.
Lemma add_ok E t x u y : healthy E -> represents E t x -> represents E u y ->
 represents E (addC t u) (x+y).
Proof.
 intros A. destruct t as [c|c s p r].
 - cbn [represents addC]. intros -> B. rewrite Z.add_comm. now apply plus_ok.
 - destruct u as [d|d v q w].
   + intros B ->. apply (plus_ok E (high c s p r)); assumption.
   + cbn [represents addC]. intros [B [C D]] [J [K L]].
     split; [eapply combine_ok; eauto|].
     unfold congr in *. replace (x+y-(c+d)) with (x-c+(y-d)) by ring.
     split; [apply fits_add|apply affine_add]; assumption.
Qed.

Definition prodC k t :=
 match t with
 | lit c=>lit (k*c)
 | high c s p r=> high (k*c) (scale_box k s) (increase p (gain k)) (rscale k r)
 end.
Definition mulC k t :=
 if k=?0 then lit 0 else if k=?1 then t else prodC k t.
Lemma mul_ok E t x k : represents E t x -> represents E (mulC k t) (k*x).
Proof.
 unfold mulC. destruct (Z.eqb_spec k 0) as [->|A]; [intros; apply Z.mul_0_l|].
 destruct (Z.eqb_spec k 1) as [->|B]; [rewrite Z.mul_1_l; auto|].
 destruct t as [c|c s p r]; cbn [represents prodC].
 - intros ->; reflexivity.
 - intros [D [J K]]. split; [apply scale_ok; assumption|].
   unfold congr in *. replace (k*x-k*c) with (k*(x-c)) by ring.
   split; [apply fits_gain|apply affine_scale]; assumption.
Qed.
Definition subC t u := addC t (mulC (-1) u).
Lemma sub_ok E t x u y : healthy E -> represents E t x -> represents E u y ->
 represents E (subC t u) (x-y).
Proof.
 intros A B D. replace (x-y) with (x+(-1)*y) by ring.
 apply add_ok; auto using mul_ok.
Qed.

Definition divideC k t : option scalar :=
 if k=?1 then Some t else
 match t with
 | lit c=>if 0<?k then option_map lit (whole_div c k) else None
 | high c s p r=>
   match divisor k p, whole_div c k,rdiv k r with
   | Some q,Some d,Some w=>Some (high d (div_box k s) q w)
   | _,_,_=>None end
 end.
Lemma divide_ok E k t u x :
 represents E t x -> divideC k t=Some u ->
 0<k /\ exists y, x=k*y /\ represents E u y.
Proof.
 unfold divideC. destruct (Z.eqb_spec k 1) as [->|A].
 - intros H G; inversion G; subst. split; [lia|]. exists x; rewrite Z.mul_1_l; auto.
 - destruct t as [c|c s p r]; cbn [represents].
   + intros ->. destruct (Z.ltb_spec 0 k) as [J|J]; [|discriminate].
     destruct (whole_div c k) as [d|] eqn:D; [|discriminate].
     intros H; inversion H; subst. split; [assumption|].
     exists d; split; [eapply whole_ok; eauto|reflexivity].
   + intros [B [C L]]. destruct (divisor k p) as [q|] eqn:D; [|discriminate].
     destruct (whole_div c k) as [d|] eqn:G; [|discriminate].
     destruct (rdiv k r) as [w|] eqn:W; [|discriminate].
     intros H; inversion H; subst. destruct (divisor_ok _ _ _ D) as [V _].
     split; [assumption|]. rewrite (whole_ok _ _ _ V G) in C,L.
     destruct (congr_div _ _ _ _ _ D C) as [y [J K]].
     rewrite J in B,L. exists y. split; [assumption|]. cbn [represents].
     split; [eapply div_ok; eauto|]. split; [assumption|].
     replace (k*y-k*d) with (k*(y-d)) in L by ring. eapply affine_div; eauto.
Qed.

Definition geqC t k :=
 match t with lit c=>k<=?c | high _ s _ _=>reaches s k end.
Definition equalC t k :=
 match t with lit c=>k=?c | high _ _ _ _=>false end.
Definition oddC t b :=
 match t with
 | lit c=>Bool.eqb (Z.odd c) b
 | high c _ p _=>(0<?bits p)%N && Bool.eqb (Z.odd c) b
 end.
Lemma geq_ok E t x k : healthy E -> represents E t x -> geqC t k=true -> k<=x.
Proof.
 intros A. destruct t; cbn [represents geqC].
 - intros ->; apply Z.leb_le.
 - intros [B _]. eapply reaches_ok; eauto.
Qed.
Lemma equal_ok E t x k : represents E t x -> equalC t k=true -> x=k.
Proof.
 destruct t; cbn [represents equalC]; [intros -> H; symmetry; now apply Z.eqb_eq|discriminate].
Qed.
Lemma odd_ok E t x b : represents E t x -> oddC t b=true -> Z.odd x=b.
Proof.
 destruct t; cbn [represents oddC].
 - intros ->; apply Bool.eqb_true_iff.
 - intros [_ [A _]]. rewrite andb_true_iff, N.ltb_lt, Bool.eqb_true_iff.
   intros [H <-]. eapply congr_parity; eauto.
Qed.
Lemma natural_ok E t x n : healthy E -> represents E t x -> geqC t n=true -> 0<=n ->
 exists y, Z.of_nat y=x /\ natural E t y.
Proof.
 intros A B D G. pose proof (geq_ok _ _ _ _ A B D).
 exists (Z.to_nat x). unfold natural; rewrite Z2Nat.id by lia; auto.
Qed.

Print Assumptions divide_ok.
