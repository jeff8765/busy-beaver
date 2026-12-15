(** Completing an epoch consumes a final run of 2-blocks. *)
From Roro Require Export RStack.
Import ListNotations.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Local Opaque cap x20 x21 base.
Lemma suffix_good : forall n l, Forall (fun x:nat=>2<=x) l -> NZ (l++0::repeat 2 n).
Proof.
  intros n l H. induction H as [|x l H F I].
  - cbn [app]. apply NZ_cons; [apply NZ_rep2|destruct n;cbn;lia].
  - cbn [app]. apply NZ_cons;[exact I|lia].
Qed.
Lemma contents : forall m l, Forall (payload m) l ->
  Forall Nat.Even l /\ Forall (fun x:nat=>2<=x) l /\ small (cap m 8) l.
Proof.
  intros m l H. unfold small. induction H as [|x l [X [A B0]] H [E [P S]]].
  - repeat split;constructor.
  - pose proof (cap_mono m 4 8 ltac:(lia)). repeat split;constructor;auto;lia.
Qed.
Definition ending x l n := view (x::l++trail n).
Definition arrived c m k :=
  exists y, c ==p> terminal y k /\ shape (cap m 9) y k /\ mark y.

Lemma done_last : forall m x l n k, warm m -> 1<=x -> Nat.Even x ->
  x<=cap m 8 -> Forall Nat.Even l -> Forall (fun x:nat=>2<=x) l ->
  small (cap m 8) l -> 1<=n -> k=length l+1+n -> 100<=k -> k+4<=cap m 8 ->
  exists y, ending x l n ==p> terminal y k /\ shape (cap m 9) y k /\ mark y /\
    y mod 4=(x+list_sum l+2*n) mod 4.
Proof.
  intros m x l n k [M B0] X E U V P A N K H I.
  set (bs:=l++0::repeat 2 n).
  assert (D:length bs=k).
  { unfold bs. rewrite length_app. cbn [length]. rewrite repeat_length. lia. }
  assert (W:Forall Nat.Even bs).
  { unfold bs. apply Forall_app;split;[exact V|]. constructor;[exists 0;lia|apply twos]. }
  pose proof (suffix_good n l P) as Z. fold bs in Z.
  pose proof (cap_ge m 8) as J.
  assert (L:small (cap m 8) bs).
  { unfold small,bs. apply Forall_app;split;[exact A|]. constructor;[lia|apply small_twos;lia]. }
  assert (G:clr 0 x bs<=cap m 9).
  { rewrite (capS m 8). apply once;auto;lia. }
  assert (Q:2*k<=clr 0 x bs /\ mark (clr 0 x bs)).
  { set (ys:=l++0::repeat 2 (n-1)).
    assert (Y:bs=ys++[2]).
    { unfold ys,bs. rewrite <- app_assoc. cbn [app].
      replace n with (S (n-1)) at 1 by lia. rewrite repeat_snoc. reflexivity. }
    rewrite Y in D,W |- *. rewrite length_app in D. cbn [length] in D.
    rewrite clr_app_last, Nat.add_0_l. change (2/2) with 1.
    change (iter 1 (Gq (length ys)) (clr 0 x ys)) with (Gq (length ys) (clr 0 x ys)).
    apply Forall_app in W. rewrite Y in Z.
    pose proof (okF_NZ ys 0 x (proj1 W) (NZ_app_l _ _ Z) ltac:(lia) ltac:(lia)) as [_ T].
    split;[|apply marked;lia].
    pose proof (Gq_ge_H (length ys) (clr 0 x ys) ltac:(lia) ltac:(lia)).
    pose proof (Hq_ge (length ys)). lia. }
  exists (clr 0 x bs). split.
  - pose proof (unroll x bs [1] E W Z X) as R. rewrite D in R.
    unfold bs in R. rewrite <-app_assoc in R. exact R.
  - split.
    + unfold shape,warm. pose proof (cap_ge m 9).
      split;[lia|]. split;[assumption|]. split;[tauto|]. split;[assumption|apply clr_even;assumption].
    + split;[tauto|]. rewrite (tone _ _ E X W Z).
      unfold bs. rewrite list_sum_app,sum_cons,sum_rep.
      replace (x+(list_sum l+(0+2*n))) with (x+list_sum l+2*n) by lia. reflexivity.
Qed.
Lemma new_carry : forall m v, warm m -> v<=cap m 4 -> v<=cap m 8.
Proof. intros;pose proof (cap_mono m 4 8 ltac:(lia));lia. Qed.
Lemma uniform : forall m y k, shape m y k ->
   2*k<=zeros y k+1 /\ zeros y k+1<=2*m /\ 100<=m /\
   100<=k /\ k<=m /\ 4*m+100<=cap m 8.
Proof.
  intros m y k [[M B0] [K [A [U [b ->]]]]].
  pose proof (cap_large m 0 ltac:(lia)) as L. rewrite cap0 in L.
  pose proof (cap_mono m 1 8 ltac:(lia)). unfold zeros. rewrite half2. lia.
Qed.
