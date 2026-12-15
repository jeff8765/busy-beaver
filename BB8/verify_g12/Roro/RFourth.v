(** Four empty blocks leave a short odd fragment.  Two successive
    reductions bring the leader back to the even class. *)
From Roro Require Export RAdvance.
Import ListNotations.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Local Opaque cap x20 base.

Lemma left_mod : forall n x, iter n (Gq 0) x mod 2=x mod 2.
Proof.
  induction n;intros x;[reflexivity|].
  change (Gq 0 (iter n (Gq 0) x) mod 2=x mod 2). rewrite Gq_0. specialize (IHn x). residues.
Qed.
Lemma even_join : forall x b d r, x mod 2=0 -> 3<=b -> 2<=d ->
  view (x::1::b::d::r) ==p> view ((6*x+3*b+14)::(d-2)::r).
Proof.
  intros x b d r E B0 D. pose proof (go_even (x/2) (b-3) (d-2) r) as G.
  replace (2*(x/2)) with x in G by residues.
  replace (b-3+3) with b in G by lia. replace (d-2+2) with d in G by lia. exact G.
Qed.
Lemma strip : forall x b d r, d<=b -> (b-d) mod 2=0 ->
  view (x::b::r) ==p> view (iter ((b-d)/2) (Gq 0) x::d::r).
Proof.
  intros x b d r I E. pose proof (firsts ((b-d)/2) x d r) as G.
  replace (d+2*((b-d)/2)) with b in G by residues. exact G.
Qed.

Lemma vanish : forall m o b d e r, warm m -> 7<=o -> o mod 2=1 -> o<=cap m 2 ->
  26<=b -> b mod 4=0 -> b<=cap m 4 -> 16<=d -> Nat.Even d -> d<=cap m 4 -> 8<=e ->
  exists v, view (13::0::o::(b-2)::(d-2)::e::r) ==p> view (v::(e-2)::r) /\
     1<=v /\ Nat.Even v /\ v<=cap m 8.
Proof.
  intros m o b d e r [M V] O X R B0 Y C D F U E.
  pose proof early_big as [A [H J]]. pose proof early_mod as [_ [Q _]].
  apply div_even in F.
  set (z:=6*x21+3*(o-2)+14).
  set (i:=(b-4-0)/2).
  set (u:=iter i (Gq 0) z).
  set (p:=3*u+4).
  set (v:=iter ((p-1)/2) (Gq 0) 2).
  assert (T:p mod 2=1).
  { unfold p,u. pose proof (left_mod i z) as L0. unfold z in *. clear -X O L0. residues. }
  assert (N:v mod 2=0) by (unfold v;rewrite left_mod;reflexivity).
  assert (Z:z<=cap m 4).
  { pose proof (cap_ge m 2). pose proof (cap_large m 2 ltac:(lia)).
    pose proof (cap_mono m 3 4 ltac:(lia)). unfold x21. fold z. lia. }
  assert (G:u<=cap m 5).
  { unfold u. apply consume_cap;try lia. unfold i. clear -C. residues. }
  assert (P:p<=cap m 6).
  { pose proof (cap_large m 5 ltac:(lia)). unfold p. lia. }
  assert (L:v<=cap m 7).
  { unfold v. apply consume_cap;[lia|pose proof (cap_ge m 6);lia|clear -P;residues]. }
  exists (6*v+3*(d-4)+14). split.
  - replace o with (o-2+2) at 1 by lia.
    eapply paid_trans;[exact (simple 1 13 (o-2) ((b-2)::(d-2)::e::r) ltac:(lia))|].
    eapply paid_trans;[exact (firsts 21 2 1 ((o-2)::(b-2)::(d-2)::e::r))|].
    eapply paid_trans;[apply even_join;[rewrite left_mod;reflexivity|lia|lia]|].
    replace (b-2-2) with (b-4) by lia. fold x21. fold z.
    eapply paid_trans;[apply (strip z (b-4) 0);[lia|clear -Y B0;residues]|].
    fold i u. replace (d-2) with (d-4+2) by lia.
    eapply paid_trans;[exact (simple 1 u (d-4) (e::r) ltac:(unfold u;pose proof (iter_ge _ (Gq_id 0) i z);unfold z in *;lia))|].
    replace (3*u+6-2*1) with p by (unfold p;lia).
    eapply paid_trans;[apply (strip 2 p 1);[unfold p;lia|clear -T;residues]|].
    apply even_join;[exact N|lia|lia].
  - pose proof (cap_large m 7 ltac:(lia)). pose proof (cap_mono m 4 7 ltac:(lia)).
    split; [lia|]. split;[apply div_even;clear -D F;residues|lia].
Qed.

Lemma four_remain : forall m y k q, shape m y k -> k=5*q+4 ->
  arrived (terminal y k) m (3*(y/2)-4*q-6).
Proof.
  intros m y k q V K.
  destruct (sweep_stack _ _ _ _ 4 V K ltac:(lia)) as [c [T (x&d&l&->&X&D&U&E&P&L&A)]].
  destruct (uniform _ _ _ V) as [G [N [M [B [Q H]]]]].
  destruct V as [Z _].
  destruct (gap_shift m 3 x d (l++trail (zeros y k)) Z ltac:(lia) X D)
     as (w&b&R&W&J&O&Y&I&C).
  pose proof (go_long 0 w (b-2) ((d-2)::l++trail (zeros y k)) ltac:(lia)) as F.
  replace (b-2+2) with b in F by lia. replace (3*w+1-2*0) with (3*w+1) in F by lia.
  destruct l as [|e l];[cbn [length] in L;lia|].
  apply Forall_cons_iff in P. destruct P as [[E0 [P0 U0]] P1].
  pose proof (cap_large m 1 ltac:(lia)).
  destruct (vanish m (3*w+1) b d e (l++trail (zeros y k)) Z ltac:(lia)
    ltac:(clear -W;residues) ltac:(lia) I Y C D E U E0) as [v [F0 [A0 [A1 A2]]]].
  destruct (contents _ _ P1) as [E1 [P2 U2]].
  set (j:=3*(y/2)-4*q-6).
  assert (K0:j=q-1+zeros y k) by (unfold j,zeros in *;lia).
  assert (E3:Forall Nat.Even ((e-2)::l)).
  { constructor;[apply div_even;apply div_even in U0;clear -U0 E0;residues|exact E1]. }
  assert (P3:Forall (fun a:nat=>2<=a) ((e-2)::l)) by (constructor;[lia|exact P2]).
  assert (U3:small (cap m 8) ((e-2)::l)) by (constructor;[apply new_carry;auto;lia|exact U2]).
  destruct (done_last m v _ (zeros y k) j Z A0 A1 A2 E3 P3 U3 ltac:(lia)
    ltac:(cbn [length] in L |- *;lia) ltac:(lia) ltac:(lia)) as [a [S0 [S1 [S2 S3]]]].
  exists a. split.
  - eapply paid_trans; [exact T|]. eapply paid_trans; [exact R|].
    eapply paid_trans;[exact F|]. eapply paid_trans;[exact F0|exact S0].
  - exact (conj S1 S2).
Qed.
