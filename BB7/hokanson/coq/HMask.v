From H7 Require Export HMachine.
Set Default Goal Selector "!".
Open Scope nat_scope.

Ltac hs := eapply evstep_step; [prove_step|].
Ltac done_h := apply evstep_refl'; reflexivity.

Lemma c_return : forall m l r,
  (S0 >> ys (S m) l) <{{C}} r -->* l <{{C}} xs m (S0 >> X r).
Proof. intros. do 3 hs. apply (c_cross m l (S0 >> X r)). Qed.

Lemma j_return : forall m l r,
  jhead (S0 >> ys (S m) l) r -->* jhead l (xs m (S0 >> S0 >> S0 >> r)).
Proof. intros. unfold jhead at 1. do 5 hs. apply (j_cross m l (S0 >> S0 >> S0 >> r)). Qed.

Lemma c_all : forall v r, Forall (le 3) v ->
  mask v zz <{{C}} r -->* enter v (X r).
Proof.
  induction v using rev_ind; intros r Hv.
  - unfold enter. cbn [mask word]. hs. done_h.
  - apply Forall_app in Hv as [Hv Hx]. inversion Hx; subst.
    destruct x as [|k]; [lia|]. rewrite mask_last.
    eapply evstep_trans; [apply c_return|].
    eapply evstep_trans; [apply IHv; exact Hv|].
    unfold enter. rewrite word_cat. done_h.
Qed.

Lemma put_mask : forall n l r,
  l {{A}}> xs (S n) (S0 >> S0 >> S0 >> X r) -->*
  (S0 >> ys (S (S (S n))) l) {{A}}> r.
Proof. intros. eapply evstep_trans; [apply a_cross|]. do 7 hs. done_h. Qed.

Lemma j_all : forall v r, Forall (le 3) v ->
  jhead (mask v zz) (X r) -->* stk (3::v) r.
Proof.
  induction v using rev_ind; intros r Hv.
  - unfold jhead. cbn [mask]. do 15 hs.
    eapply evstep_trans; [exact (put_mask 0 zz r)|]. done_h.
  - apply Forall_app in Hv as [Hv Hx]. inversion Hx; subst.
    destruct x as [|[|[|k]]]; try lia.
    rewrite mask_last.
    eapply evstep_trans; [apply j_return|].
    eapply evstep_trans; [apply (IHv (xs (S k) (S0 >> S0 >> S0 >> X r))); exact Hv|].
    unfold stk. change (mask (3::v) zz {{A}}> xs (S k) (S0 >> S0 >> S0 >> X r)
      -->* mask ((3::v)++[S (S (S k))]) zz {{A}}> r).
    rewrite mask_last. apply put_mask.
Qed.
