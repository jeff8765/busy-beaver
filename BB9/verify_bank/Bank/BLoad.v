(** The special short/true branch resets the prefix to one P.
    Its even passes turn the entire height into further blocks. *)
From Bank Require Export BSeed BDown.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque omega big f Nat.iter evalR.

Lemma load : forall a b j, at_zero short true a b j ->
    40<=j -> a=4*(a/4) -> ready (1+2*(a/4)) 36.
Proof.
  intros a b j [t [R J]] D A.
  destruct short_make as [r [T1 T2]].
  pose proof (proj1 (proj1 R)) as G0.
  pose proof (path_fold _ _ _ _ R ltac:(discriminate)) as U.
  pose proof (path_even _ _ _ _ _ _ U ltac:(destruct G0;lia) (proj1 G0) T1) as V.
  replace (a-2+3) with (a+1) in V by (destruct G0;lia).
  set (w:=(b::t)++[4]).
  assert (L:length w=j+1) by (unfold w;rewrite length_app;cbn [length];lia).
  pose proof (positive j _ _ _ _ _ V L (tail_ones _ G0) T2) as P0.
  replace (a+1-1+0) with a in P0 by lia.
  assert (Vw:valid w) by (exact (proj1 V)).
  pose proof (second_big j w ltac:(lia) Vw) as G.
  pose proof (big_exp j 36 ltac:(lia) ltac:(lia)) as B0.
  pose proof (f_length j w) as L1.
  fold w in P0.
  destruct (f j w) as [|x [|y u]];try (cbn [length] in L1;lia).
  cbn [length] in L1. cbn [hd tl] in G.
  rewrite A in P0.
  destruct (make_pairs (a/4) 1 x y u P0) as [v [H H1]].
  pose proof (path_fold _ _ _ _ H ltac:(discriminate)) as C0.
  unfold bank in C0. rewrite app_nil_r in C0.
  pose proof (proj1 (proj1 H)) as Hx.
  pose proof (proj2 (proj1 H)) as Hy. inversion Hy as [|? ? Y0 ?].
  exists x,y,v. split;[exact C0|]. split;[exact Hx|]. split;[exact Y0|]. split.
  - change (36+3<=length v). lia.
  - change (8*omega 36+32<=y). lia.
Qed.

Theorem enough_blocks : exists k, r3+3<=k /\ ready k 36.
Proof.
  destruct phase6 as [a [b [j [R [D [K A]]]]]].
  pose proof ladder.
  exists (1+2*(a/4)). split;[lia|]. apply (load _ _ _ R);lia.
Qed.

Lemma three_omega : Nat.iter 3 omega 36 = r3.
Proof. rewrite !its,it0. reflexivity. Qed.
Theorem from_blank : terminal (diagonal r3).
Proof.
  destruct enough_blocks as [k [D R]].
  refine (terminal_down _ _ _ (down k 36 ltac:(lia) R)).
  unfold diagonal.
  pose proof (it_mono _ omega_steep (r3+3) k 36 ltac:(lia) D) as K.
  rewrite itplus,three_omega in K. lia.
Qed.
Print Assumptions from_blank.
