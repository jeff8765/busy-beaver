(** Marker alignment. Two valuations satisfying [aligned] differ by
    fixed insertion counts and shifts. Rewrite both words over the same
    sequence of retained variables, materializing only the differences. *)
From Split Require Export GWordOp.
Set Default Goal Selector "!".
Open Scope nat_scope.

Inductive plan := literalCount (n:nat) | retainCount (n i:nat).
Definition bumpPlan (p:plan) :=
  match p with
  | literalCount n => literalCount n
  | retainCount n i => retainCount n (S i)
  end.
Fixpoint oldPlan (g:list glue) (i:nat) : plan :=
  match g with
  | [] => literalCount 0
  | kill n::t => match i with 0 => literalCount n | S j => oldPlan t j end
  | make _::t => oldPlan t i
  | shift d::t =>
    match i with
    | 0 => retainCount (Z.to_nat (-d)) 0
    | S j => bumpPlan (oldPlan t j)
    end
  end.
Fixpoint newPlan (g:list glue) (i:nat) : plan :=
  match g with
  | [] => literalCount 0
  | kill _::t => newPlan t i
  | make n::t => match i with 0 => literalCount n | S j => newPlan t j end
  | shift d::t =>
    match i with
    | 0 => retainCount (Z.to_nat d) 0
    | S j => bumpPlan (newPlan t j)
    end
  end.
Definition evalPlan (rho:list nat) (p:plan) :=
  match p with
  | literalCount n => n
  | retainCount n i => n+nth i rho 0
  end.
Definition planMatches (p:nat->plan) (a:list Z) (rho:list nat) :=
  forall i, Z.to_nat (nth i a 0%Z) = evalPlan rho (p i).
Lemma eval_bump : forall n rho p,
    evalPlan (n::rho) (bumpPlan p) = evalPlan rho p.
Proof. intros n rho []; reflexivity. Qed.
Lemma safe_uncons : forall x a, safe (x::a) -> (0<=x)%Z /\ safe a.
Proof. intros x a H. inversion H; split; assumption. Qed.
Lemma plans_exist : forall g a b, aligned g a b -> safe a -> safe b ->
    exists rho, planMatches (oldPlan g) a rho /\ planMatches (newPlan g) b rho.
Proof.
  intros g a b H. induction H as [|n g a b J I|n g a b J I|d g a b x J I]; intros A B.
  - exists ([]:list nat). split; intros [];reflexivity.
  - destruct (I (proj2 (safe_uncons _ _ A)) B) as [rho [L R]].
    exists rho. split; [|exact R]. intros [|i].
    + cbn [nth evalPlan oldPlan]. apply Nat2Z.id.
    + exact (L i).
  - destruct (I A (proj2 (safe_uncons _ _ B))) as [rho [L R]].
    exists rho. split; [exact L|]. intros [|i].
    + cbn [nth evalPlan newPlan]. apply Nat2Z.id.
    + exact (R i).
  - destruct (safe_uncons _ _ A) as [X A'],(safe_uncons _ _ B) as [Y B'].
    destruct (I A' B') as [rho [L R]].
    exists (Z.to_nat (Z.min x (x+d))::rho). split; intros [|i].
    + cbn [oldPlan evalPlan nth]. lia.
    + cbn [oldPlan nth]. rewrite eval_bump. exact (L i).
    + cbn [newPlan evalPlan nth]. lia.
    + cbn [newPlan nth]. rewrite eval_bump. exact (R i).
Qed.

Definition materialize (k:unitKind) (p:plan) : list token :=
  match p with
  | literalCount n => map bit (rep (unitBits k) n)
  | retainCount n i => map bit (rep (unitBits k) n) ++ [mark k i]
  end.
Fixpoint rebase (p:nat->plan) (w:list token) : list token :=
  match w with
  | [] => []
  | bit b::t => bit b::rebase p t
  | mark k i::t => materialize k (p i) ++ rebase p t
  end.
Definition valuation (rho:list nat) (i:nat) := nth i rho 0.
Lemma w_rep_add : forall u n m, rep u (n+m) = rep u n ++ rep u m.
Proof.
  induction n as [|n I]; intros m; [reflexivity|].
  cbn [Nat.add rep]. rewrite I,app_assoc. reflexivity.
Qed.
Lemma materialize_ok : forall k rho p,
    render (valuation rho) (materialize k p) = rep (unitBits k) (evalPlan rho p).
Proof.
  intros k rho [n|n i]; cbn [materialize evalPlan].
  - apply w_render_literal.
  - rewrite w_render_cat,w_render_literal,w_rep_add.
    cbn [render expand]. rewrite app_nil_r. reflexivity.
Qed.
Lemma rebase_ok : forall p a rho, planMatches p a rho -> forall w,
    view w a = render (valuation rho) (rebase p w).
Proof.
  intros p a rho H w. unfold view. induction w as [|[b|k i] w I]; [reflexivity| |].
  - cbn [render expand app rebase]. rewrite I. reflexivity.
  - cbn [render expand rebase]. rewrite w_render_cat,materialize_ok,H,I. reflexivity.
Qed.
