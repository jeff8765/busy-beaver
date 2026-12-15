(** Each ordinary singleton return removes five empty blocks and pushes
    one even block onto the unprocessed suffix.  Its congruence is uniform. *)
From Roro Require Export RSmall.
Import ListNotations.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Local Opaque cap x20 x21 base.
Definition payload m v := 8<=v /\ v<=cap m 4 /\ Nat.Even v.
Definition trail n := 0::repeat 2 n++[1].
Definition front m n j i c :=
  exists x d l, c=point j x (d::l++trail n) /\
    lead m j x /\ 16<=d /\ d<=cap m 4 /\ Nat.Even d /\
    Forall (payload m) l /\ length l=i /\ (d+list_sum l) mod 4=0.

Definition terminal y j := view (y::repeat 0 j++[1]).
Definition shape m y k := warm m /\ 100<=k /\ 2*k<=y /\ y<=m /\ Nat.Even y.
Definition zeros y k := 3*(y/2)-k-1.

Lemma open_stack : forall m y k, shape m y k ->
  exists c, terminal y k ==p> c /\ front m (zeros y k) (k-10) 0 c.
Proof.
  intros m y k [M [K [Y [U [b ->]]]]]. destruct M as [A B0].
  pose proof (cap_ge m 2) as G. pose proof (cap_large m 3 ltac:(lia)) as H.
  pose proof (many (k-4) b ltac:(lia)) as T.
  replace (k-4+4) with k in T by lia.
  replace (k-4) with (k-5+1) in T by lia.
  set (n:=zeros (2*b) k).
  replace (3*b-k) with (S n) in T by (unfold n,zeros;rewrite half2;lia).
  destruct (any_load m (k-5) 11 (0::2::repeat 2 n++[1]) (conj A B0)
     ltac:(lia) ltac:(lia) ltac:(lia) eq_refl ltac:(lia)) as [x [R [L [D C]]]].
  pose proof (next_four (k-5-4) x (repeat 2 n++[1]) ltac:(lia)) as V.
  replace (k-5-4+4) with (k-5) in V by lia.
  replace (k-5-4) with (k-10+1) in V by lia.
  set (d:=3*x+4-2*(k-5)).
  destruct (any_load m (k-10) 11 (d::trail n) (conj A B0)
     ltac:(lia) ltac:(lia) ltac:(lia) eq_refl ltac:(lia)) as [u [P S]].
  exists (point (k-10) u (d::trail n)). split.
  - eapply paid_trans;[exact T|]. eapply paid_trans;[exact R|]. eapply paid_trans;[exact V|exact P].
  - exists u,d,([]:list nat). split;[reflexivity|]. split;[exact S|].
    unfold d. change (list_sum []) with 0. split;[lia|]. split;[lia|].
    split;[apply div_even;residues|]. split;[constructor|]. split;[reflexivity|residues].
Qed.

Lemma gap_shift : forall m a x d r, warm m -> S a+5<=m -> lead m (S a) x ->
  16<=d ->
  exists w y, point (S a) x (d::r) ==p> slit (w::repeat 0 a) y ((d-2)::r) /\
      w mod 4=2*a mod 4 /\ a+8<=w /\ w<=cap m 1 /\
      y mod 4=0 /\ 26<=y /\ y<=cap m 4.
Proof.
  intros m a x d r [M B0] L [X [D U]] V.
  pose proof (enter_gap a x (d-2) r ltac:(lia)) as T.
  replace (d-2+2) with d in T by lia.
  destruct (load_gap m a (3*x+2-2*a) ((d-2)::r) M ltac:(lia)) as [w [R [W [A B]]]].
  exists w,(3*x+2-2*a). split;[eapply paid_trans;[exact T|exact R]|].
  split;[assumption|]. split;[assumption|]. split;[assumption|].
  pose proof (cap_large m 3 ltac:(lia)). split;[residues|lia].
Qed.

Lemma new_odd : forall m a w, warm m -> w mod 4=2*(a+3) mod 4 ->
   a+3+8<=w -> w<=cap m 1 ->
   7<=3*w+1-2*a /\ (3*w+1-2*a) mod 4=3 /\ 3*w+1-2*a<=cap m 2.
Proof. intros m a w [K R] I J W. pose proof (cap_large m 1 ltac:(lia)). residues. Qed.

Lemma pop_stack : forall m n j i c, warm m -> j+5<=m -> 6<=j -> front m n j i c ->
  exists e, c ==p> e /\ front m n (j-5) (S i) e.
Proof.
  intros m n j i c M L J (x & d & t & -> & A & D & K & E & P & T & V).
  replace j with (S(j-4+3)) in A |- * by lia.
  destruct (gap_shift m (j-4+3) x d (t++trail n) M ltac:(lia) A D)
     as (w&y&R&W&B&U&Y&H&C).
  pose proof (go_long (j-4) w (y-2) ((d-2)::t++trail n) ltac:(lia)) as G.
  replace (y-2+2) with y in G by lia.

  destruct (new_odd m (j-4) w M W B U) as [Q [Z Z']].
  destruct (any_load m (j-5) _ ((y-2)::(d-2)::t++trail n) M
    ltac:(lia) ltac:(lia) Q Z Z') as [u [F O]].
  replace (S(j-4+3)-5) with (j-5) by lia.
  exists (point (j-5) u ((y-2)::(d-2)::t++trail n)). split.
  - eapply paid_trans;[exact R|]. eapply paid_trans;[|exact F].
    replace (j-4) with (j-5+1) in G at 2 by lia.
    exact G.
  - exists u,(y-2),((d-2)::t). split;[reflexivity|]. split;[exact O|].
    split;[lia|]. split;[lia|]. split;[apply div_even;residues|].
    split;[constructor;[unfold payload;rewrite div_even in E |- *;residues|exact P]|].
    cbn [length]. rewrite sum_cons. residues.
Qed.
Lemma drain_stack : forall q m n j i c, warm m -> j+5*q+5<=m -> 1<=j ->
   front m n (j+5*q) i c ->
   exists e, c ==p> e /\ front m n j (q+i) e.
Proof.
  induction q;intros m n j i c M L J U.
  - replace (j+5*0) with j in U by lia. exists c. split;[apply paid_refl|exact U].
  - destruct (pop_stack m n _ i c M L ltac:(lia) U) as [h [B D]].
    replace (j+5*S q-5) with (j+5*q) in D by lia.
    destruct (IHq m n j (S i) h M ltac:(lia) J D) as [e [R V]].
    exists e. replace (S q+i) with (q+S i) by lia. split;[eapply paid_trans;eassumption|exact V].
Qed.

Lemma sweep_stack : forall m y k q j, shape m y k -> k=5*q+j -> 1<=j<=4 ->
   exists e, terminal y k ==p> e /\ front m (zeros y k) j (q-2) e.
Proof.
  intros m y k q j V K J. destruct (open_stack _ _ _ V) as [c [A D]].
  destruct V as (M & X & Y & L & _).
  replace (k-10) with (j+5*(q-2)) in D by lia.
  destruct (drain_stack (q-2) m _ j 0 c M ltac:(lia) ltac:(lia) D) as [e [P T]].
  rewrite Nat.add_0_r in T. exists e. split;[eapply paid_trans;eassumption|exact T].
Qed.
