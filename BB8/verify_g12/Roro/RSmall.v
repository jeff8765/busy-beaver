(** The last short carry with only two 2-blocks in the reset. *)
From Roro Require Export RLoad.
Import ListNotations.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Local Opaque cap x20 x21 base.
Lemma minor_extra : forall x d r,
   view (x::1::0::2::(d+2)::r) ==p> view (2::(9*x+24)::d::r).
Proof.
  intros. mass_rule (x+1). eapply tpad.
  { tfw (exit_four 0 x (S0 >> S0 >> [S1]^^(d+2) *> rb r (const S0)) (Nat.le_0_l x)).
    replace (3*x+6-2*0) with (3*x+4+2) by lia.
    rewrite pow1_S2. tfw left11. tfw (t_L1 (3*x+4) 11).
    replace (9*x+24) with (11+3*(3*x+4)+3-2*1) by lia.
    apply (t_R0T 1 (11+3*(3*x+4)) d (rb r (const S0)));lia. }
  unfold pulse. nia.
Qed.
Lemma last_load : forall m o r, warm m -> 7<=o -> o mod 4=3 -> o<=cap m 2 ->
  exists x, nest 1 o r ==p> point 1 x r /\ lead m 1 x.
Proof.
  intros m o r [M B0] O D U.
  pose proof early_big as [A [B1 B2]]. pose proof early_mod as [_ [_ B3]].
  pose proof (cap_ge m 2).
  set (v:=o-3).
  assert (E:Nat.Even v) by (apply div_even;unfold v;residues).
  assert (F:Nat.Even base) by (apply div_even;residues).
  assert (V:Forall Nat.Even [base;v]) by (repeat constructor;assumption).
  exists (clr 0 2 [base;v]). split.
  - unfold nest.
    eapply paid_trans;[exact (simple 1 13 0 (2::o::r) ltac:(lia))|].
    eapply paid_trans;[exact (firsts 21 2 1 (0::2::o::r))|].
    replace o with ((v+1)+2) at 1 by (unfold v;lia).
    eapply paid_trans;[exact (minor_extra x21 (v+1) r)|].
    exact (almost 2 [base] v r ltac:(lia) ltac:(exists 1;lia)
      ltac:(constructor;[assumption|constructor]) I E).
  - split; [|split].
    + pose proof (harvest _ 0 2 V) as K. rewrite !sum_cons in K. lia.
    + rewrite (tone 2 _ ltac:(exists 1;lia) ltac:(lia) V ltac:(cbn [NZ];split;[lia|constructor])).
      rewrite !sum_cons. change (list_sum []) with 0. unfold v. residues.
    + rewrite (capS m 2). apply once;try (cbn [length];lia).
      unfold small. constructor;[lia|constructor;[unfold v;lia|constructor]].
Qed.

Lemma any_load : forall m j o r, warm m -> 1<=j -> j+5<=m ->
     7<=o -> o mod 4=3 -> o<=cap m 2 ->
     exists x, nest j o r ==p> point j x r /\ lead m j x.
Proof.
  intros m j o r M J L O D U. destruct (Nat.eq_dec j 1) as [->|N].
  - apply last_load;assumption.
  - apply load_leader;auto;lia.
Qed.
