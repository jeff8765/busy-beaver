(** In one instruction the number of ones can increase by at most one.
    This lemma uses finite-support witnesses on the infinite tape. *)
From G12 Require Export GTerminal.
Set Default Goal Selector "!".
Open Scope nat_scope.

Lemma shift_l_ones : forall q (l r:list Sym) b,
    ones (q,move_left (l *> blank,b,r *> blank)) (count1 l + sym_val b + count1 r).
Proof.
  intros q [|x l] r b.
  - exists q,([]:list Sym),(b::r),S0. split; [reflexivity|cbn [count1 sym_val]; lia].
  - exists q,l,(b::r),x. split; [reflexivity|cbn [count1];lia].
Qed.
Lemma shift_r_ones : forall q (l r:list Sym) b,
    ones (q,move_right (l *> blank,b,r *> blank)) (count1 l + sym_val b + count1 r).
Proof.
  intros q l [|x r] b.
  - exists q,(b::l),([]:list Sym),S0. split; [reflexivity|cbn [count1 sym_val]; lia].
  - exists q,(b::l),r,x. split; [reflexivity|cbn [count1];lia].
Qed.
Lemma step_ones : forall tm c d n,
    c -[tm]-> d -> ones c n -> exists m, ones d m /\ m<=n+1.
Proof.
  intros tm c d n H [q [l [r [b [C0 J]]]]]. subst c.
  inversion H; subst.
  - eexists. split; [apply shift_l_ones|]. destruct s',b; cbn [sym_val]; lia.
  - eexists. split; [apply shift_r_ones|]. destruct s',b; cbn [sym_val]; lia.
Qed.
Lemma steps_ones : forall tm k c d n,
    c -[tm]->> k / d -> ones c n -> exists m, ones d m /\ m<=n+k.
Proof.
  intros tm k c d n H. revert n. induction H as [c|k c d e S0' R0 I]; intros n N.
  - exists n. split; [exact N|lia].
  - destruct (step_ones _ _ _ _ S0' N) as [m [M K]].
    destruct (I m M) as [p [P0 J]]. exists p. split; [exact P0|lia].
Qed.
Lemma write_right_ones : forall q l r n,
    ones (q,(l,S0,r)) n -> ones (q,move_right (l,S1,r)) (S n).
Proof.
  intros q l r n [p [a [b [s [C0 J]]]]]. injection C0 as T L0 U R0. subst.
  replace (S (count1 a + sym_val S0 + count1 b)) with
    (count1 a + sym_val S1 + count1 b) by (cbn [sym_val];lia).
  apply shift_r_ones.
Qed.
