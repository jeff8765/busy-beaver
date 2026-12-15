(** A variable is retained permanently only when its stage is exhausted.
    Replacing the current exposure need not order it against its siblings. *)
From SplitCert Require Export Anchor.
From G12 Require GSeed.
Set Default Goal Selector "!".
Open Scope nat_scope.

Record wallet := Wallet {
 width:nat;       (* number of variables *)
 old:nat;         (* epoch of the preceding exhausted head *)
 hot:nat;         (* epoch of the current head *)
 heat:lin;        (* current exposure before local adjustments *)
 born:lin;        (* level of that exposure *)
 best:lin;        (* known lower bound on the chain, scaled by 16 *)
 ticks:nat
}.
Record funded (H:history) (l:list Z) (s:wallet) : Prop := {
 funds : spaced l;
 count_vars : length l=width s;
 nonempty : l<>[];
 frozen : exists a, H (old s) a /\ (hd 0%Z (tl l)<=Z.of_nat a)%Z;
 current : exists a j, H (hot s) a /\ large a j /\
    number l (heat s)=Z.of_nat a /\ number l (born s)=Z.of_nat j /\
    (hd 0%Z l<=Z.of_nat a)%Z;
 record_best : (16*Z.of_nat (strong_target (ticks s))<=number l (best s))%Z
}.
Arguments funds {H l s} _.
Arguments count_vars {H l s} _.
Arguments nonempty {H l s} _.
Arguments frozen {H l s} _.
Arguments current {H l s} _.
Arguments record_best {H l s} _.
Lemma funded_sub : forall H K l s, sub H K -> funded H l s -> funded K l s.
Proof.
 intros H K l s T [A B C [x [D E]] [a [j [F L]]] U]. constructor;try assumption.
 - exists x;auto.
 - exists a,j;auto.
Qed.
Definition head_height (p:lin) (d:nat) :=
 offset (ladd (Lin (40*Qz) [40*Mz]%Z) (scale (-2) p)) (-Z.of_nat d).
Lemma height_ok : forall u l p a j d, form a j d u -> number (u::l) p=Z.of_nat j ->
 number (u::l) (head_height p d)=Z.of_nat a.
Proof.
 intros u l p a j d R E. unfold head_height. rewrite offset_ok,ladd_ok,scale_ok,E.
 change (40*Qz+(40*Mz*u+0)+(-2)*Z.of_nat j+ -Z.of_nat d=Z.of_nat a)%Z.
 unfold form in R. rewrite R. ring.
Qed.

Definition initial_wallet := Wallet 1 0 0 (head_height (lit 0) 10) (lit 0) (head_height (lit 0) 10) 0.
Lemma first_wallet : exists l, funded initialH l initial_wallet /\
 number l (heat initial_wallet)=Z.of_nat commonA.
Proof.
 destruct origin_code as [u E]. exists [u].
 assert (X:number [u] (heat initial_wallet)=Z.of_nat commonA).
 { apply (height_ok u [] _ commonA 0 10 E). reflexivity. }
 split;[|exact X]. constructor.
 - exact (origin_spaced u E).
 - reflexivity.
 - discriminate.
 - exists commonA. split;[split;reflexivity|]. exact (Nat2Z.is_nonneg _).
 - exists commonA,0. split;[split;reflexivity|]. split;[apply initial_major|].
   split;[exact X|]. split;[reflexivity|]. exact (form_up _ _ 10 _ initial_major ltac:(lia) E).
 - change (16*Z.of_nat GSeed.seed<=number [u] (heat initial_wallet))%Z.
   rewrite X. pose proof GSeed.seed_large. lia.
Qed.

Definition unlock s :=
 if Nat.eqb (ticks s) 0 then leq (width s) (lit 7) (born s)
 else less (width s) (best s) (scale 16 (offset (born s) (-2))).
Definition retained s := if unlock s then heat s else best s.
Definition new_ticks s := if unlock s then S (ticks s) else ticks s.
Lemma unlock_sound : forall H l s, funded H l s ->
 (16*Z.of_nat (strong_target (new_ticks s))<=number l (retained s))%Z.
Proof.
 intros H l s B. unfold retained,new_ticks.
 pose proof (record_best B) as X. destruct (unlock s) eqn:G;[|exact X].
 destruct (current B) as [a [j [_ [[U Y] [A [J _]]]]]].
 rewrite A. unfold unlock in G. destruct (Nat.eqb (ticks s) 0) eqn:N.
 - apply Nat.eqb_eq in N. rewrite N.
   pose proof (leq_ok _ _ _ G l (funds B) (count_vars B)) as L.
   rewrite lit_ok,J in L.
   change (16*Z.of_nat anchor<=Z.of_nat a)%Z.
   pose proof (strong_base j ltac:(lia)). specialize (Y ltac:(lia)). lia.
 - apply Nat.eqb_neq in N.
   pose proof (less_ok _ _ _ G l (funds B) (count_vars B)) as F.
   rewrite scale_ok,offset_ok,J in F.
   assert (D:strong_target (ticks s)+2<=j) by lia.
   pose proof (strong_pos (ticks s)).
   pose proof (strong_step j (ticks s) ltac:(lia) D). specialize (Y ltac:(lia)). lia.
Qed.

Definition raised_wallet (s:wallet) (i:nat) (p:lin) (d:nat) :=
 Wallet (S (width s)) (hot s) i
    (head_height (lift p) d) (lift p) (lift (retained s)) (new_ticks s).

Lemma put_above : forall H l s i p j d a, funded H l s -> ordered H ->
 number l p=Z.of_nat j -> raised H i j d a -> hot s<i ->
 exists u, funded H (u::l) (raised_wallet s i p d) /\
 number (u::l) (heat (raised_wallet s i p d))=Z.of_nat a.
Proof.
 intros H l s i p j d a W O J R G.
 destruct (digits R) as [u E]. exists u. destruct (current W) as [x [k [X [_ [_ [_ U]]]]]].
 assert (B:number (u::l) (lift p)=Z.of_nat j) by (rewrite lift_ok;exact J).
 pose proof (height_ok u l _ _ _ _ E B) as A. split;[|exact A].
 constructor.
 - exact (fresh_spaced _ _ _ _ _ _ _ _ _ O X R E G (funds W) U).
 - cbn [length width raised_wallet]. rewrite (count_vars W). reflexivity.
 - discriminate.
 - exists x. split;[exact X|exact U].
 - exists a,j. split;[exact (member R)|]. split;[exact (major R)|].
   split;[exact A|]. split;[exact B|].
   exact (form_up _ _ _ _ (major R) (offset_ok10 _ _ _ _ _ R) E).
 - cbn [best ticks raised_wallet]. rewrite lift_ok. exact (unlock_sound _ _ _ W).
Qed.

Definition refreshed_wallet (s:wallet) (i:nat) (p:lin) (d:nat) :=
 Wallet (width s) (old s) i (head_height p d) p (best s) (ticks s).
Lemma put_in_place : forall H u l s i p j d a,
 funded H (u::l) s -> ordered H ->
 number (u::l) p=Z.of_nat j -> raised H i j d a -> old s<i ->
 indep (best s)=true -> indep p=true ->
 exists y, funded H (y::l) (refreshed_wallet s i p d) /\
 number (y::l) (heat (refreshed_wallet s i p d))=Z.of_nat a.
Proof.
 intros H u l s i p j d a W O J R G I D.
 destruct (digits R) as [y E]. exists y. destruct (frozen W) as [x [X U]].
 assert (B:number (y::l) p=Z.of_nat j) by (rewrite <-J;apply indep_ok;exact D).
 pose proof (height_ok y l _ _ _ _ E B) as A. split;[|exact A]. constructor.
 - exact (fresh_spaced _ _ _ _ _ _ _ _ _ O X R E G (proj1 (sp_tail _ _ (funds W))) U).
 - exact (count_vars W).
 - discriminate.
 - exists x. split;[exact X|exact U].
 - exists a,j. split;[exact (member R)|]. split;[exact (major R)|].
   split;[exact A|]. split;[exact B|].
   exact (form_up _ _ _ _ (major R) (offset_ok10 _ _ _ _ _ R) E).
 - cbn [best ticks refreshed_wallet]. rewrite (indep_ok _ I l y u). exact (record_best W).
Qed.
