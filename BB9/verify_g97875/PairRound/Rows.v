(** Rows of scaled integer derivatives. Trailing zeroes are dropped
    so that directions already forgotten by the machine cost nothing. *)
From PairRound Require Export Precision.
Set Default Goal Selector "!".
Open Scope Z_scope.

Definition row := list Z.
Definition args := nat->Z.
Definition tail (y:args) : args := fun i=>y (S i).
Fixpoint dot (r:row) (y:args) : Z :=
 match r with []=>0 | a::t=>a*y O+dot t (tail y) end.
Fixpoint basis_row (i:nat) : row :=
 match i with O=>[factorM] | S k=>0::basis_row k end.
Lemma basis_dot i y : dot (basis_row i) y=factorM*y i.
Proof.
 revert y. induction i;intro y;cbn [basis_row dot].
 - ring.
 - rewrite IHi. unfold tail. ring.
Qed.

Definition push (a:Z) (r:row) :=
 match r with []=>if a=?0 then [] else [a] | _=>a::r end.
Lemma push_dot a r y : dot (push a r) y=a*y O+dot r (tail y).
Proof.
 destruct r as [|b r];[unfold push|reflexivity].
 destruct (a=?0) eqn:E;[apply Z.eqb_eq in E;subst a|reflexivity]. cbn [dot]. ring.
Qed.
Fixpoint radd (r s:row) : row :=
 match r,s with
 | [],_=>s | _,[]=>r
 | a::u,b::v=>push (a+b) (radd u v)
 end.
Lemma add_dot r s y : dot (radd r s) y=dot r y+dot s y.
Proof.
 revert s y. induction r as [|a r I];intros [|b s] y;cbn [radd dot];try ring.
 rewrite push_dot,I. ring.
Qed.
Definition rscale k (r:row) := map (Z.mul k) r.
Lemma scale_dot k r y : dot (rscale k r) y=k*dot r y.
Proof.
 unfold rscale. revert y. induction r as [|a r I];intros y;cbn [map dot].
 - ring.
 - rewrite I. ring.
Qed.
Fixpoint rdiv k (r:row) : option row :=
 match r with
 | []=>Some []
 | a::t=>match whole_div a k,rdiv k t with
         | Some b,Some u=>Some (b::u)
         | _,_=>None
         end
 end.
Lemma div_dot k r s y : 0<k -> rdiv k r=Some s -> dot r y=k*dot s y.
Proof.
 revert s y. induction r as [|a r I];intros s y K E.
 - injection E as <-. cbn [dot]. ring.
 - cbn [rdiv] in E. destruct (whole_div a k) as [b|] eqn:B;[|discriminate].
   destruct (rdiv k r) as [t|] eqn:D;[|discriminate]. injection E as <-.
   cbn [dot]. rewrite (I _ _ K eq_refl),(whole_ok _ _ _ K B). ring.
Qed.

(** The assumptions about the centers grow as more powers are exposed.
    This keeps the proof independent of any future center or modulus. *)
Definition assumptions := Z->args->Prop.
Definition refines (I J:assumptions) := forall H y,J H y -> I H y.
Lemma refines_id I : refines I I.
Proof. intros H y A. exact A. Qed.
Lemma refines_cat I J K : refines I J -> refines J K -> refines I K.
Proof. intros A B H y U. exact (A H y (B H y U)). Qed.
Definition affine (I:assumptions) p r x :=
 forall H y, I H y -> fits H p (factorM*x-dot r y).
Lemma affine_later I J p r x : refines I J -> affine I p r x -> affine J p r x.
Proof. intros A U H y T. exact (U H y (A H y T)). Qed.
Lemma affine_add I p r x t s y :
 affine I p r x -> affine I t s y -> affine I (reduce p t) (radd r s) (x+y).
Proof.
 intros R S H u T. rewrite add_dot.
 replace (factorM*(x+y)-(dot r u+dot s u)) with
    ((factorM*x-dot r u)+(factorM*y-dot s u)) by ring.
 exact (fits_add _ _ _ _ _ (R _ _ T) (S _ _ T)).
Qed.
Lemma affine_scale I p r x k :
 affine I p r x -> affine I (increase p (gain k)) (rscale k r) (k*x).
Proof.
 intros R H u T. rewrite scale_dot.
 replace (factorM*(k*x)-k*dot r u) with (k*(factorM*x-dot r u)) by ring.
 exact (fits_gain _ _ _ _ (R _ _ T)).
Qed.
Lemma affine_div I p r s k x t :
  divisor k p=Some t -> rdiv k r=Some s ->
  affine I p r (k*x) -> affine I t s x.
Proof.
 intros K D U H y T. apply (fits_div _ _ _ _ _ K).
 specialize (U _ _ T). rewrite (div_dot _ _ _ _ (proj1 (divisor_ok _ _ _ K)) D) in U.
 replace (k*(factorM*x-dot s y)) with (factorM*(k*x)-k*dot s y) by ring. exact U.
Qed.
Print Assumptions affine_div.
