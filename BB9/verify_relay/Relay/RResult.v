(** The three seed powers enter at the same binary alignment. An
    odd second reload and halting follow without evaluating any of them. *)
From Relay Require Export RReload RSeed.
From Coq Require Import ZArith.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque f Nat.iter big evalR omega.

Lemma from_powers : forall m n r s w,
    width m+1=10*(2^r+2^s+2^w)-3 -> prev m+2=10*(2^r+2^s) ->
    flag m=false -> aligned_exp r -> aligned_exp s -> aligned_exp w ->
    predict (32*n+27) m.
Proof.
  intros m n r s w X Y Z0 [i Ri] [j Sj] [k Wk].
  assert (Q:state m=Point (10*(pulse r+pulse s+pulse w)-3)
       (10*(pulse r+pulse s)) 0).
  { assert (H:3<=10*(2^r+2^s+2^w)) by lia.
    unfold state. rewrite Z0. cbn [bitn].
    replace (width m+0+1) with (width m+1) by lia.
    rewrite X,Y. unfold pulse. rewrite Nat2Z.inj_sub by exact H.
    rewrite !Nat2Z.inj_mul,!Nat2Z.inj_add,!Nat2Z.inj_pow. reflexivity. }
  unfold predict. rewrite Q,Ri,Sj,Wk. apply first_countdown.
Qed.

Lemma begin_countdown : exists m n, position (1+2*n) m /\ predict n m /\
    72<=n /\ n+2<=prev m.
Proof.
  destruct first_bank as (p & d & a & b & r & s & w & R & P0 & D & A & I & J & K).
  destruct (exponent_size _ I) as [U [q Q0]].
  pose proof (proj1 (exponent_size _ J)) as V.
  pose proof (proj1 (exponent_size _ K)) as W0.
  set (i:=80*q-1). set (n:=32*i+27).
  assert (E:p=S (S (2*n))) by (unfold n,i;lia).
  rewrite E in R.
  destruct (bare_start _ d _ _ _ ltac:(lia) R) as [m [M [H F0]]].
  cbn [height bitn] in F0.
  assert (G:flag m=false).
  { apply bit_inj. pose proof (bit_bounds (flag m)). cbn [bitn]. lia. }
  rewrite G in F0. cbn [bitn] in F0.
  exists m,n. split;[exact M|]. split.
  - apply (from_powers _ i r s w); [lia|lia|exact G|exact I|exact J|exact K].
  - lia.
Qed.

Definition target := diagonal (diagonal 36).
Theorem relay_above : champion_above target.
Proof.
  destruct begin_countdown as [m [n [M [P0 [N L]]]]].
  destruct (countdown 36 n 1 m 36 ltac:(lia) N ltac:(lia) ltac:(lia) M)
    as [r [R [X T]]].
  pose proof (it_up _ omega_steep 36 36 ltac:(lia)).
  exact (finish_odd r (Nat.iter 36 omega 36) ltac:(lia) X R (T L P0)).
Qed.
Theorem relay_result :
  exists time score, G12.GEndpoint.run_Z champion time score /\
    diagonal (diagonal 36) < score /\ score+2 <= time /\
    (forall m count, G12.GEndpoint.run_Z champion m count -> m=time /\ count=score).
Proof. exact (counted_conclusions _ relay_above). Qed.
Theorem relay_explicit :
  exists time score, G12.GEndpoint.run_Z champion time score /\
    let F := fun n => fin_fgh n n in
    let K := Nat.iter 36 F 36 in
    Nat.iter K F K < score /\ score < time.
Proof.
  destruct relay_result as [n [s [R [J [H U]]]]].
  exists n,s. split;[exact R|]. split;[exact J|lia].
Qed.
Theorem BB9_lower : forall B,
  (forall tm n, halts_in tm c0 n -> n<=B) -> diagonal (diagonal 36) < B.
Proof.
  intros B H. destruct (champion_conclusions _ relay_above) as [[n R0] [T _]].
  exact (Nat.lt_le_trans _ _ _ (T n R0) (H _ _ R0)).
Qed.
Print Assumptions relay_result.
Print Assumptions relay_explicit.
Print Assumptions BB9_lower.
