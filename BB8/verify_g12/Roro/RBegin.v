(** The first long run and the residue selecting the subsequent branches. *)
From Roro Require Export RAdvance.
Import ListNotations.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Local Opaque cap x20 x21 base.
Lemma pow_tic : forall n i j, 3^n mod 250=i -> 243*i mod 250=j ->
  3^(n+5) mod 250=j.
Proof.
  intros n i j N H. rewrite Nat.pow_add_r.
  change ((3^n*243) mod 250=j).
  rewrite Nat.mul_comm,Nat.mul_mod by lia. rewrite N,<-H.
  apply Nat.mul_mod_idemp_l;lia.
Qed.
Lemma pow_at20 : 3^20 mod 250=151.
Proof.
  replace 20 with (5+5+5+5) by reflexivity.
  eapply pow_tic with (i:=157);[|residues]. eapply pow_tic with (i:=49);[|residues].
  eapply pow_tic with (i:=243);[reflexivity|residues].
Qed.
Lemma start_residue : x20 mod 1250=752.
Proof.
  assert (K:forall k, 3^k mod 250=151 -> iter k (Gq 0) 2 mod 1250=752).
  { intros k H. pose proof (iter_G0 k 2). residues. }
  exact (K 20 pow_at20).
Qed.
Definition k2 := 3*(x20/2)-1.
Lemma warmup : exists y,
  start ==p> terminal y k2 /\ shape (cap 97 11) y k2 /\
  y mod 1000=212 /\ k2 mod 625=502.
Proof.
  pose proof early_big as [H [J K]]. pose proof early_mod as [N _].
  pose proof start_residue as O. pose proof base_le as W.
  set (m:=cap 97 2). fold m in W.
  set (a:=x20/2). set (n:=3*a-3).
  assert (D:x20=2*a) by (unfold a;clear -N;residues).
  assert (A:k2=2+n) by (unfold k2,n,a in *;lia).
  assert (B0:k2 mod 625=502) by (unfold k2; clear -O;residues).
  pose proof (cap_ge m 8).
  assert (V:warm m) by (unfold warm;lia).
  destruct (done_last m 2 [38] n k2 V ltac:(lia) ltac:(exists 1;lia)
    ltac:(lia) ltac:(constructor;[exists 19;lia|constructor])
    ltac:(constructor;[lia|constructor]) ltac:(constructor;[lia|constructor])
    ltac:(unfold n;lia) A ltac:(unfold n in *;lia) ltac:(unfold n in *;lia))
    as [u [R [S [T P]]]].
  exists u. split.
  - eapply paid_trans;[exact boot3|]. rewrite D at 1.
    eapply paid_trans;[apply born;lia|exact R].
  - unfold m in S. rewrite cap_step in S.
    split;[exact S|]. split;[|exact B0].
    change (list_sum [38]) with 38 in P. unfold mark in T.
    unfold n,a in P. clear -N P T. residues.
Qed.
