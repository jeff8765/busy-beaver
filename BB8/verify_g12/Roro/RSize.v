(** Size controls for the small prefixes. *)
From Roro Require Export RRules.
From Roro Require Export RTone.
Import ListNotations.
Set Default Goal Selector "!".
Local Open Scope nat_scope.

Definition cap m n := iter n f_omega m.
Lemma cap0 : forall m, cap m 0=m.
Proof. reflexivity. Qed.
Lemma capS : forall m n, cap m (S n)=f_omega (cap m n).
Proof. reflexivity. Qed.
Lemma cap_step : forall n m q, cap (cap m n) q=cap m (q+n).
Proof. intros. unfold cap. now rewrite iter_add. Qed.
Lemma cap_mono : forall m i j, i<=j -> cap m i<=cap m j.
Proof. intros;apply iter_mono_n;[apply f_omega_id|assumption]. Qed.
Lemma cap_ge : forall m n, m<=cap m n.
Proof. intros;apply iter_ge,f_omega_id. Qed.
Lemma cap_large : forall m n, 8<=m -> 30*cap m n+100<=cap m (S n).
Proof. intros. rewrite capS. apply omega_big. pose proof (cap_ge m n). residues. Qed.
Lemma consume_cap : forall m n x k, 8<=m -> x<=cap m n -> 2*k<=cap m n ->
  iter k (Gq 0) x<=cap m (S n).
Proof.
  intros m n x k M X K. rewrite capS. pose proof (cap_ge m n).
  pose proof (consume 0 0 (cap m n) x (2*k) ltac:(residues) X (le_n 0) K) as R.
  rewrite half2 in R. eapply Nat.le_trans;[exact R|].
  unfold f_omega. apply raise_f;residues.
Qed.
Lemma div_even : forall m, Nat.Even m <-> m mod 2=0.
Proof.
  split;[intros [n ->];residues|intros H;exists (m/2);residues].
Qed.
Lemma twos : forall k, Forall Nat.Even (repeat 2 k).
Proof. induction k;constructor;[exists 1;reflexivity|assumption]. Qed.
Lemma positive_twos : forall k, Forall (fun b:nat=>2<=b) (repeat 2 k).
Proof. induction k;constructor;auto. Qed.
Lemma even_nz : forall l, Forall (fun n:nat => 2<=n) l -> NZ l.
Proof.
  intros l H. induction H;[constructor|]. apply NZ_cons;[assumption|residues].
Qed.
Lemma small_twos : forall k m, 2<=m -> small m (repeat 2 k).
Proof. unfold small. induction k;intros;constructor;auto. Qed.

Definition x20 := iter 20 (Gq 0) 2.
Definition x21 := iter 21 (Gq 0) 2.
Definition base := 9*x21+24.
Lemma boot3 : start ==p> view [x20;0;0;1].
Proof.
  eapply paid_trans;[exact prelude|].
  eapply paid_trans;[exact (simple 0 2 0 [2;1] ltac:(residues))|].
  eapply paid_trans;[exact (simple 1 12 0 [1] ltac:(residues))|].
  exact (firsts 20 2 0 [0;1]).
Qed.
Lemma early_big : 122<=x20 /\ x21=3*x20+6 /\ base=9*x21+24.
Proof.
  split. { exact (iter_lin 6 _ (Gq_ge6 0) 20 2). }
  split;[exact (Gq_0 x20)|reflexivity].
Qed.
Lemma early_mod : x20 mod 500=2 /\ x21 mod 4=0 /\ base mod 4=0.
Proof.
  assert (U:forall k, iter (20*k) (Gq 0) 2 mod 500=2).
  { intro k. pose proof (pow_cycle k). pose proof (iter_G0 (20*k) 2).
    residues. }
  specialize (U 1). change (x20 mod 500=2) in U.
  pose proof early_big. residues.
Qed.
Lemma base_le : base<=cap 97 2.
Proof.
  pose proof early_big as [H [J K]]. pose proof (cap_large 97 1 ltac:(residues)).
  assert (U:x21<=cap 97 1).
  { unfold x21. apply (consume_cap 97 0);rewrite ?cap0;residues. }
  residues.
Qed.
Lemma upto : forall k r,
  view (13::0::2::2::2::repeat 2 k++r) ==p> view (2::base::0::repeat 2 k++r).
Proof.
  intros. eapply paid_trans;[exact (simple 1 13 0 (2::2::repeat 2 k++r) ltac:(residues))|].
  eapply paid_trans;[exact (firsts 21 2 1 (0::2::2::repeat 2 k++r))|].
  apply start_four.
Qed.
