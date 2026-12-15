(** The second entry of f has an exact power of two. For the few
    powers entering from the seed, even the position of the low
    nonzero bit is controlled modulo 16. *)
From Bank Require Export BPower.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque f big Nat.iter omega evalR.

Definition aligned_exp e := exists i, e=16*i+8.
Definition source d a b :=
    big d 2 <= a /\ big d 2 <= b /\
    exists r s, a+2*d+6=40*2^r /\ b+2*d+4=40*2^s.
Lemma fresh : forall j n v, 1<=j -> 2<=n -> valid v ->
    4<=hd 4 (Nat.iter n (f j) v).
Proof.
  intros j n v J N V. replace n with (S (S (n-2))) by lia. rewrite !its.
  destruct (twice j (Nat.iter (n-2) (f j) v) J
     (iter_invariant valid _ (f_valid j) _ _ V)) as [a [b [t [-> [L [H _]]]]]].
  cbn [hd]. pose proof (big_grows j J 2 ltac:(lia)). lia.
Qed.
Lemma first_level : forall n v, 2<=n -> valid v ->
    aligned_exp (hd 4 (Nat.iter n (f 1) v)).
Proof.
  intros n v N V. replace n with (S (S (n-2))) by lia. rewrite !its.
  destruct (twice 1 (Nat.iter (n-2) (f 1) v) ltac:(lia)
    (iter_invariant valid _ (f_valid 1) _ _ V)) as [a [b [t [-> [L [H [K [u [w [E F]]]]]]]]]].
  cbn [hd]. exists (5*u-1). lia.
Qed.
Lemma second_pow : forall j v, 1<=j -> valid v ->
    exists e, hd 4 (tl (f j v))+2*j+4=40*2^e /\
      (j=1 -> e=hd 4 v) /\ (2<=j -> 4<=hd 4 v -> aligned_exp e).
Proof.
  intros [|j];[intros;lia|]. induction j as [|j IH];intros v J V.
  - exists (hd 4 v). rewrite fpos by lia. rewrite eval_one. cbn [tl hd]. rewrite big1.
    pose proof (Nat.pow_nonzero 2 (hd 4 v) ltac:(lia)). split; [lia|].
    split; [reflexivity|intros;lia].
  - pose proof (valid_input _ V) as W.
    pose proof (ginput_tl _ (ginput_tl _ W)) as T.
    pose proof (proj2 (proj1 W)) as E.
    set (u:=Nat.iter (hd 4 v-1) (f (S j)) (evalR (S j) (tl (tl v)) 12)).
    assert (U:valid u).
    { apply (iter_invariant valid);[apply f_valid|apply ready_eval,T]. }
    destruct (IH u ltac:(lia) U) as [e [A [B C]]].
    exists e. split.
    + rewrite fpos by lia. rewrite evalR_succ. cbn [tl].
      replace (hd 4 v+1) with (S (S (hd 4 v-1))) by lia.
      rewrite !its. fold u. rewrite hd4 by (apply f_valid,f_valid,U).
      rewrite first_f by lia. pose proof (ok2_hd _ (valid_ok2 _ (f_valid (S j) u U))). lia.
    + split;[lia|]. intros D H. destruct j as [|j].
      * rewrite B by reflexivity. apply first_level; [lia|apply ready_eval,T].
      * apply C;[lia|]. apply fresh; [lia|lia|apply ready_eval,T].
Qed.

Lemma twice_pow : forall d v, 1<=d -> valid v ->
    exists a b t, f d (f d v) = a::b::t /\ length t+1=d /\ source d a b.
Proof.
  intros d v D V. pose proof (f_valid d _ V) as U.
  destruct (second_pow _ _ D V) as [r [H _]].
  destruct (second_pow _ _ D U) as [s [K _]].
  pose proof (first_f d (f d v) D) as T.
  destruct (twice d v D V) as [a [b [t [E [L [A [B _]]]]]]].
  rewrite E in K,T. cbn [hd tl] in K,T.
  exists a,b,t. split;[exact E|]. split;[exact L|].
  split;[exact A|]. split;[exact B|]. exists r,s. pose proof (second_big d v D V). lia.
Qed.
Lemma many_pow : forall d n v, 1<=d -> 2<=n -> valid v ->
    exists a b t, Nat.iter n (f d) v=a::b::t /\ length t+1=d /\ source d a b.
Proof.
  intros d n v D N V. replace n with (S (S (n-2))) by lia. rewrite !its.
  apply twice_pow; [exact D|apply (iter_invariant valid); [apply f_valid|assumption]].
Qed.
Lemma third_pow : forall v, valid v ->
    exists e, hd 4 (tl (tl (f 4 v)))+10=40*2^e /\ aligned_exp e.
Proof.
  intros v V. pose proof (valid_input _ V) as W.
  pose proof (ginput_tl _ (ginput_tl _ W)) as T.
  pose proof (proj2 (proj1 W)) as E.
  set (u:=Nat.iter (hd 4 v) (f 3) (evalR 3 (tl (tl v)) 12)).
  assert (U:valid u).
  { apply (iter_invariant valid);[apply f_valid|apply ready_eval,T]. }
  destruct (second_pow 3 u ltac:(lia) U) as [e [A [_ B]]].
  exists e. split.
  - rewrite fpos by lia. rewrite evalR_succ. cbn [tl].
    replace (hd 4 v+1) with (S (hd 4 v)) by lia. rewrite its. fold u. lia.
  - apply B; [lia|]. apply fresh;[lia|lia|apply ready_eval,T].
Qed.
Theorem seed_shape : forall n v, 4<=n -> valid v ->
    exists a b c t r s w,
      Nat.iter n (f 4) v=a::b::c::t /\ length t=2 /\
      a+14=40*2^r /\ b+12=40*2^s /\ c+10=40*2^w /\
      aligned_exp r /\ aligned_exp s /\ aligned_exp w.
Proof.
  intros n v N V. replace n with (S (S (n-2))) by lia. rewrite !its.
  set (u:=Nat.iter (n-2) (f 4) v).
  assert (U:valid u) by (apply (iter_invariant valid);[apply f_valid|exact V]).
  assert (U1:4<=hd 4 u) by (apply fresh;[lia|lia|exact V]).
  assert (U2:4<=hd 4 (f 4 u)).
  { unfold u. rewrite <- its. apply fresh;[lia|lia|exact V]. }
  destruct (second_pow 4 u ltac:(lia) U) as [r [R [_ R0]]].
  destruct (second_pow 4 _ ltac:(lia) (f_valid 4 _ U)) as [s [S1 [_ S0]]].
  destruct (third_pow _ (f_valid 4 _ U)) as [w [W W0]].
  pose proof (second_big 4 u ltac:(lia) U).
  pose proof (first_f 4 (f 4 u) ltac:(lia)) as F.
  pose proof (f_length 4 (f 4 u)) as L.
  destruct (f 4 (f 4 u)) as [|a [|b [|c t]]]; try (cbn [length] in L;lia).
  cbn [hd tl length] in W,F,S1,L. exists a,b,c,t,r,s,w.
  split;[reflexivity|]. split;[lia|]. split;[lia|]. split;[lia|]. split;[lia|].
  split; [apply R0;assumption || lia|]. split;[apply S0;assumption || lia|exact W0].
Qed.

Lemma source_growth : forall d a b x, source d a b -> 2<=x -> x+2<=d ->
    64*omega x+64<=a /\ 64*omega x+64<=b.
Proof.
  intros d a b x [H [K _]] X D. pose proof (big_exp _ _ X D). lia.
Qed.
Lemma enough_bits : forall n d e, 2<=n -> n+2<=d ->
    big d 2 <= 40*2^e -> n<=e.
Proof.
  intros n d e N D H. pose proof (big_exp d n N D).
  pose proof (f_index 2 n n N N) as U. rewrite f2_pow in U.
  change (n*2^n<=omega n) in U.
  destruct (Nat.le_gt_cases n e) as [|K];[assumption|].
  pose proof (Nat.pow_le_mono_r 2 e n ltac:(lia) ltac:(lia)). nia.
Qed.
