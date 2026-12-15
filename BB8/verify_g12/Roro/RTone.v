(** Congruence invariants for a cleared prefix. The residue modulo 4
    determines which of two values survives modulo 1000. *)
From Roro Require Export RMath.
From Coq Require Export Lia PeanoNat List.
From Roro Require Export RDiv.
Import ListNotations.
Set Default Goal Selector "!".
Local Open Scope nat_scope.

Definition flip k := forall x, k<=x -> Nat.Even x ->
  Gq k x mod 4 = (x+2) mod 4.

Lemma repeated_flip : forall k, flip k -> forall n x, k<=x -> Nat.Even x ->
    iter n (Gq k) x mod 4 = (x+2*n) mod 4.
Proof.
  intros k F. induction n;intros x K E.
  - change (x mod 4=(x+2*0) mod 4). residues.
  - rewrite iter_S', IHn; [|pose proof (Gq_id k x);residues|apply Gq_even,E].
    specialize (F x K E). residues.
Qed.

Lemma flip_all : forall k, flip k /\ Hq k mod 4=(2+2*k) mod 4.
Proof.
  induction k as [|k [F I]].
  - split;[|rewrite Hq_0;reflexivity]. intros x _ [a ->]. rewrite Gq_0. residues.
  - pose proof (Hq_ge k). pose proof (proj2 (Gq_even_all k)) as E.
    split.
    + intros x K [a ->]. rewrite Gq_S, repeated_flip;[residues|exact F|residues|exact E].
    + rewrite Hq_S,F;[residues|residues|exact E].
Qed.

Lemma tone_ok : forall bs p x, Forall Nat.Even bs -> Nat.Even x -> okF p x bs ->
   clr p x bs mod 4 = (x+list_sum bs) mod 4.
Proof.
  induction bs as [|b bs IH];intros p x B E H.
  - change (x mod 4=(x+0) mod 4). residues.
  - inversion B as [|? ? [d D] R];subst b.
    destruct H as [H J]. rewrite clr_cons,half2. rewrite half2 in J.
    rewrite (IH _ _ R (iter_pres Nat.Even _ (Gq_even p) _ _ E) J).
    change (list_sum (2*d::bs)) with (2*d+list_sum bs).
    destruct d.
    + cbn [iter]. residues.
    + pose proof (repeated_flip _ (proj1 (flip_all p)) (S d) x ltac:(apply H;residues) E). residues.
Qed.
Lemma tone : forall x bs, Nat.Even x -> 1<=x -> Forall Nat.Even bs -> NZ bs ->
    clr 0 x bs mod 4 = (x+list_sum bs) mod 4.
Proof.
  intros x bs E X B Z. apply tone_ok;auto. apply okF_NZ;auto;residues.
Qed.

Lemma pow_step : forall n i j, 3^n mod 200=i -> 243*i mod 200=j ->
   3^(n+5) mod 200=j.
Proof.
  intros n i j N H. rewrite Nat.pow_add_r.
  change ((3^n * 243) mod 200=j).
  rewrite Nat.mul_comm, Nat.mul_mod by residues. rewrite N, <- H.
  apply Nat.mul_mod_idemp_l;residues.
Qed.
Lemma pow_cycle : forall n, 3^(20*n) mod 200=1.
Proof.
  induction n;[reflexivity|].
  replace (20*S n) with (20*n+5+5+5+5) by residues.
  eapply pow_step with (i:=107);[|residues].
  eapply pow_step with (i:=49);[|residues].
  eapply pow_step with (i:=43);[|residues].
  eapply pow_step;[exact IHn|residues].
Qed.
Lemma pow_next : forall n, 3^(20*n+5) mod 200=43.
Proof. intros;eapply pow_step;[apply pow_cycle|residues]. Qed.

Definition mark y := y mod 1000=2 \/ y mod 1000=212.
Definition seed40 y := y mod 40=2 \/ y mod 40=12.
Lemma mark_seed : forall y, mark y -> seed40 y.
Proof. unfold mark,seed40. intros;residues. Qed.

Lemma base_mark : forall x, seed40 x -> mark (Gq 1 x).
Proof.
  intros x T. rewrite (Gq_S 0 x), Hq_0.
  set (k:=(3*x+6-2*1)/2). pose proof (iter_G0 k 2) as E.
  unfold seed40 in T. unfold mark.
  destruct T as [T|T].
  - assert (K:k=20*(3*(x/40))+5) by (unfold k;residues).
    assert (M:3^k mod 200=43) by (rewrite K;apply pow_next). right. clear K T. residues.
  - assert (K:k=20*(3*(x/40)+1)) by (unfold k;residues).
    assert (M:3^k mod 200=1) by (rewrite K;apply pow_cycle). left. clear K T. residues.
Qed.

Lemma marked_all : forall k,
 (forall x, mark (Gq (k+2) x)) /\ mark (Hq (k+2)).
Proof.
  induction k as [|k [U V]].
  - replace (0+2) with (S 1) by reflexivity.
    assert (T:seed40 (Hq 1)).
    { rewrite (Hq_S 0),Gq_0,Hq_0. right;reflexivity. }
    split.
    + intros x. rewrite Gq_S.
      remember ((3*x+6-2*S 1)/2) as n. assert (1<=n) by residues.
      destruct n as [|n];[residues|]. cbn [iter]. apply base_mark.
      apply iter_pres;[intros;apply mark_seed,base_mark;auto|exact T].
    + rewrite Hq_S. apply base_mark,T.
  - replace (S k+2) with (S (k+2)) by residues. split.
    + intro x. rewrite Gq_S. apply iter_pres;[intros;apply U|exact V].
    + rewrite Hq_S. apply U.
Qed.
Lemma marked : forall k x, 2<=k -> mark (Gq k x).
Proof.
  intros k x K. replace k with ((k-2)+2) by residues. apply (proj1 (marked_all _)).
Qed.
