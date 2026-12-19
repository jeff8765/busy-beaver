(** Two evaluator calls suffice for both the lower estimate and the
    congruences. The first six folds will need the second entry modulo 16. *)
From G12 Require Export GAdmissible.
From GCert Require Export Range Fgh.
Set Default Goal Selector "!".
Open Scope nat_scope.
Definition diagonal n := Nat.iter n omega n.
Definition high d a b :=
  big d 2 <= a /\ big d 2 <= b /\
  exists u v, a+2*d+6 = 80*2^u /\ b+2*d+4 = 80*2^v.

Local Opaque f Nat.iter big.
Lemma head_good : forall v, valid v -> good 2 (hd 0 v).
Proof. intros [|x l] H; [contradiction|exact (proj1 H)]. Qed.
Lemma hd4 : forall v, valid v -> hd 4 v=hd 0 v.
Proof. intros [|x l] H; [contradiction|reflexivity]. Qed.
Lemma ready_eval : forall j w, ginput w -> valid (evalR j w 12).
Proof.
  intros j w W. eapply gmarg_valid; [| |apply evalR_margin;[exact W|apply good12]];lia.
Qed.
Lemma second_form80 : forall j v, 1<=j -> valid v ->
    exists u, hd 4 (tl (f j v)) + 2*j + 4 = 80*2^u.
Proof.
  intros [|j];[intros;lia|]. induction j as [|j IH];intros v J V.
  - rewrite fpos by lia. rewrite eval_one. cbn [tl hd]. rewrite big1.
    destruct (valid_ok2 _ V) as [A B].
    set (u:=hd 4 v - 1). replace (hd 4 v) with (S u) by (unfold u;lia).
    rewrite Nat.pow_succ_r by lia. exists u.
    pose proof (Nat.pow_nonzero 2 u ltac:(lia)). lia.
  - pose proof (valid_input _ V) as W.
    pose proof (ginput_tl _ (ginput_tl _ W)) as T.
    pose proof (proj2 (proj1 W)) as E.
    set (u:=Nat.iter (hd 4 v-1) (f (S j)) (evalR (S j) (tl (tl v)) 12)).
    assert (U:valid u).
    { apply (iter_invariant valid);[apply f_valid|apply ready_eval,T]. }
    destruct (IH u ltac:(lia) U) as [a A].
    exists a. rewrite fpos by lia. rewrite evalR_succ. cbn [tl].
    replace (hd 4 v+1) with (S (S (hd 4 v-1))) by lia.
    rewrite !its. fold u. rewrite hd4 by (apply f_valid,f_valid,U).
    rewrite first_f by lia. pose proof (ok2_hd _ (valid_ok2 _ (f_valid (S j) u U))). lia.
Qed.

Lemma second_big : forall d v, 1<=d -> valid v ->
    big d 2 + 2 <= hd 4 (tl (f d v)).
Proof.
  intros d v D V. pose proof (valid_ok2 _ V) as U.
  pose proof (big_tail _ D _ U) as K. pose proof (f_length d v) as L.
  pose proof (big_inc d D 2 (hd 4 v) ltac:(lia) (proj1 U)).
  destruct (f d v) as [|a [|b t]]; try (cbn [length] in L;lia).
  cbn [tl] in K. inversion K. cbn [tl hd]. lia.
Qed.
Lemma twice : forall d v, 1<=d -> valid v ->
    exists a b t, f d (f d v) = a::b::t /\ length t + 1=d /\ high d a b.
Proof.
  intros d v D V. pose proof (f_valid d _ V) as U.
  pose proof (second_big _ _ D V) as S1.
  pose proof (second_big _ _ D U) as S2.
  destruct (second_form80 _ _ D V) as [u H].
  destruct (second_form80 _ _ D U) as [w J].
  pose proof (first_f _ (f d v) D) as T.
  pose proof (f_length d (f d v)) as L.
  destruct (f d (f d v)) as [|a [|b t]]; try (cbn [length] in L;lia).
  cbn [tl hd length] in T,L,S2,J.
  exists a,b,t. split;[reflexivity|]. split;[lia|].
  unfold high. split;[lia|]. split;[lia|]. exists u,w. lia.
Qed.

Lemma high_growth : forall d a b x, high d a b -> 2<=x -> x+2<=d ->
    64*omega x+64<=a /\ 64*omega x+64<=b.
Proof.
  intros d a b x [H [K _]] X D. pose proof (big_exp _ _ X D). lia.
Qed.
