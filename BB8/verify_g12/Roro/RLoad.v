(** Consume arbitrary reset and carry prefixes at bounded rank. *)
From Roro Require Export RSize.
Import ListNotations.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Local Opaque cap x20 x21 base.
Definition warm m := 100<=m /\ base<=m.
Definition lead m j x := j+8<=x /\ x mod 4=2*j mod 4 /\ x<=cap m 3.
Definition point j x r := view (x::repeat 0 j++1::r).
Definition nest j o r := view (13::0::repeat 2 (j+1)++o::r).

Lemma partial_reduce : forall k n x d r, n<=x -> Nat.Even x ->
  view (x::repeat 0 n++(d+2*k)::r) ==p>
  view (iter k (Gq n) x::repeat 0 n++d::r).
Proof.
  induction k;intros n x d r L E.
  - replace (d+2*0) with d by lia. apply paid_refl.
  - replace (d+2*S k) with (d+2*k+2) by lia.
    eapply paid_trans; [exact (p_Gok_all (const S0) 0 (pay_R0 _ _) n x (d+2*k) r L E)|].
    rewrite iter_S'. apply IHk; [pose proof (Gq_id n x);lia|apply Gq_even,E].
Qed.
Lemma almost : forall x l u r, 1<=x -> Nat.Even x -> Forall Nat.Even l ->
  NZ l -> Nat.Even u ->
  view (x::l++(u+1)::r) ==p> point (length l) (clr 0 x (l++[u])) r.
Proof.
  intros x l u r X E V Z [k ->]. unfold point. rewrite clr_app_last,half2.
  pose proof (p_Clear (const S0) 0 (pay_R0 _ _) x l ((2*k+1)::r) E V Z ltac:(auto)) as [L [K N]].
  eapply paid_trans; [exact L|]. replace (2*k+1) with (1+2*k) by lia.
  apply partial_reduce; assumption.
Qed.
Lemma harvest : forall l p x, Forall Nat.Even l -> x+3*list_sum l<=clr p x l.
Proof.
  induction l as [|b l H];intros p x E.
  - change (x+3*0<=x). lia.
  - inversion E as [|? ? [k B0] R];subst b. rewrite clr_cons,half2,sum_cons.
    pose proof (iter_lin 6 _ (Gq_ge6 p) k x).
    specialize (H (S p) (iter k (Gq p) x) R). lia.
Qed.

Lemma load_leader : forall m j o r, warm m -> 2<=j -> j+5<=m ->
     3<=o -> o mod 4=3 -> o<=cap m 2 ->
     exists x, nest j o r ==p> point j x r /\ lead m j x.
Proof.
  intros m [|[|a]] o r [M B0] J L O D U;try lia.
  pose proof early_big as [E [E1 E2]]. pose proof early_mod as [_ [_ E3]].
  pose proof (cap_ge m 2) as C.
  set (v:=o-1). set (l:=base::0::repeat 2 a).
  assert (A:Forall Nat.Even l).
  { unfold l. constructor;[apply div_even;residues|]. constructor;[exists 0;lia|apply twos]. }
  assert (E4:Nat.Even v) by (apply div_even;unfold v;residues).
  assert (Z:NZ (l++[v])).
  { unfold l. cbn [app]. apply NZ_cons;[|lia]. apply NZ_cons.
    - apply even_nz,Forall_app. split;[apply positive_twos|].
      constructor;[unfold v;lia|constructor].
    - destruct a;cbn [repeat app hd];unfold v;lia. }
  assert (H:Forall Nat.Even (l++[v])) by
    (apply Forall_app;split;[assumption|constructor;[assumption|constructor]]).
  assert (N:length l=S(S a)) by (unfold l;cbn [length];rewrite repeat_length;reflexivity).
  exists (clr 0 2 (l++[v])). split.
  - unfold nest. replace (S(S a)+1) with (S(S(S a))) by lia.
    eapply paid_trans;[exact (upto a (o::r))|].
    pose proof (almost 2 l v r ltac:(lia) ltac:(exists 1;lia) A (NZ_app_l _ _ Z) E4) as K.
    rewrite N in K. replace (v+1) with o in K by (unfold v;lia). exact K.
  - unfold lead. split;[|split].
    + pose proof (harvest _ 0 2 H) as K. unfold l in K |- *.
      rewrite list_sum_app,!sum_cons,sum_rep in K. lia.
    + pose proof (tone 2 _ ltac:(exists 1;reflexivity) ltac:(lia) H Z) as K.
      rewrite K. unfold l. rewrite list_sum_app,!sum_cons,sum_rep.
      change (list_sum []) with 0. unfold v. residues.
    + rewrite (capS m 2). apply once;[lia|rewrite length_app,N;cbn [length];lia|lia|].
      unfold small,l. apply Forall_app. split.
      * constructor;[lia|]. constructor;[lia|apply small_twos;lia].
      * constructor;[unfold v;lia|constructor].
Qed.

Lemma load_gap : forall m a y r, 100<=m -> a+4<=m ->
  exists w, slit (repeat 2 a++[8]) y r ==p> slit (w::repeat 0 a) y r /\
     w mod 4=2*a mod 4 /\ a+8<=w /\ w<=cap m 1.
Proof.
  intros m [|k] y r M L.
  - exists 8. split; [apply paid_refl|]. pose proof (cap_ge m 1). repeat split;lia.
  - set (l:=repeat 2 k++[8]).
    assert (V:Forall Nat.Even l).
    { apply Forall_app. split;[apply twos|constructor;[exists 4;lia|constructor]]. }
    assert (Z:NZ l).
    { apply even_nz,Forall_app. split;[apply positive_twos|constructor;[lia|constructor]]. }
    assert (N:length l=S k) by (unfold l;rewrite length_app,repeat_length;cbn [length];lia).
    exists (clr 0 2 l). split.
    + unfold slit. pose proof (p_Clear (gap y (rb r (const S0))) (y+list_sum r)
        (pay_R0 _ _) 2 l [] ltac:(exists 1;lia) V Z ltac:(lia)) as [K _].
      rewrite N,!app_nil_r in K. exact K.
    + split;[|split].
      * rewrite (tone 2 _ ltac:(exists 1;lia) ltac:(lia) V Z).
        unfold l. rewrite list_sum_app,sum_rep. change (list_sum [8]) with 8. residues.
      * pose proof (harvest _ 0 2 V) as K. unfold l in K |- *.
        rewrite list_sum_app,sum_rep in K. change (list_sum [8]) with 8 in K. lia.
      * rewrite capS,cap0. apply once;try lia.
        unfold small,l. apply Forall_app;split;[apply small_twos;lia|constructor;[lia|constructor]].
Qed.
