(** Check each literal blank prefix by evaluation of a finite-list simulator.
    Its soundness is proved for every number of defined steps. *)
From H7 Require Export HRound.
Set Default Goal Selector "!".
Open Scope nat_scope.

Record finite := atcell { stateq:Q; lbits:list Sym; readb:Sym; rbits:list Sym }.
Definition real (a:finite) : cfg :=
    (stateq a, (lbits a *> zz, readb a, rbits a *> zz)).
Definition left1 q l w r :=
  match l with [] => atcell q [] S0 (w::r) | x::t => atcell q t x (w::r) end.
Definition right1 q l w r :=
  match r with [] => atcell q (w::l) S0 [] | x::t => atcell q (w::l) x t end.
Fixpoint run (n:nat) (a:finite) : option finite :=
  match n with
  | 0 => Some a
  | S m =>
    let '(atcell q l x r) := a in
    match tmH (q,x) with
    | None => None
    | Some (w,L,u) => run m (left1 u l w r)
    | Some (w,R,u) => run m (right1 u l w r)
    end
  end.

Lemma literal_sound : forall n a b, run n a=Some b -> real a -->* real b.
Proof.
  induction n;intros [q l s r] b T;cbn [run] in T.
  - inversion T;subst. done_h.
  - destruct (tmH (q,s)) as [[[w d] u]|] eqn:J;[|discriminate].
    destruct d.
    + eapply evstep_trans;[|exact (IHn _ _ T)]. apply evstep_one.
      destruct l;apply (@step_left tmH q u s w);exact J.
    + eapply evstep_trans;[|exact (IHn _ _ T)]. apply evstep_one.
      destruct r;apply (@step_right tmH q u s w);exact J.
Qed.

Definition blank (q:Q) : cfg := (q,(zz,S0,zz)).
Ltac literal q n :=
  let a := constr:(atcell q [] S0 []) in
  let c := (eval vm_compute in (run n a)) in
  lazymatch c with
  | Some ?b =>
    eapply evstep_trans;[apply (literal_sound n a b);vm_compute;reflexivity|];
    apply evstep_refl';
    cbn [real stateq lbits rbits readb Str_app];
    repeat rewrite zz_cons; reflexivity
  end.
Lemma init_a : blank A -->* body 1 [10;3] 13.
Proof. literal A 1174. Qed.
Lemma init_b : blank B -->* body 1 [24;3] 8.
Proof. literal B 1899. Qed.
Lemma init_c : blank C -->* body 1 [24;3] 22.
Proof. literal C 2983. Qed.
Lemma init_f : blank F -->* body 1 [24;3] 8.
Proof. literal F 1894. Qed.

Theorem score_A : run_score c0 hscore.
Proof. eapply htrans;[exact init_a|exact h_body]. Qed.
Theorem score_B : run_score (blank B) bscore.
Proof. eapply htrans;[exact init_b|exact b_body]. Qed.
Theorem score_C : run_score (blank C) cscore.
Proof. eapply htrans;[exact init_c|exact c_body]. Qed.
Theorem score_F : run_score (blank F) bscore.
Proof. eapply htrans;[exact init_f|exact b_body]. Qed.
