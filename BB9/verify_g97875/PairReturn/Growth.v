(** Growth estimates through a chain of 273 links. The raw lower bound and
    monotonicity argument are adapted from maxilism, g12-return/Bound.v,
    CC BY 4.0. The parameter k below is one less than the inner argument. *)
From G12 Require Import GResidue.
From GCert Require Import Frame.
From PairReturn Require Import Pulses.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque omega fin_fgh Nat.iter big.

(** Here omega is f_omega and diagonal is f_(omega+1). *)
Definition diagonal x := Nat.iter x omega x.

Lemma diagonal_up x y : 2<=x -> x<=y -> diagonal x<=diagonal y.
Proof.
 intros L U. unfold diagonal.
 pose proof (it_mono _ omega_steep x y x L U).
 pose proof (it_base _ omega_steep omega_mono y x y L U). lia.
Qed.

Definition raw (j:nat) (v:list nat) := GTwo.second (f j v)+2*j+4.

Theorem raw_lower j v : 3<=j -> ginput v -> big j 2<=raw j v.
Proof.
 intros J V. unfold raw. pose proof (big_tail j ltac:(lia) v (input_ok _ V)) as T.
 assert (D:tl (f j v)<>[]).
 { pose proof (f_length j v). destruct (f j v) as [|a [|b t]].
   - cbn [length] in H. lia.
   - cbn [length] in H. lia.
   - discriminate. }
 pose proof (above_hd _ _ D T).
 pose proof (big_inc j ltac:(lia) 2 (hd 4 v) ltac:(lia) (proj2 (proj1 V))).
 unfold GTwo.second. lia.
Qed.


Lemma seed : 64*273+64<=big 4 2.
Proof.
 rewrite big2 by lia. rewrite bigS by lia.
 change (6/2) with 3. rewrite !its,it0.
 pose proof (big_grows 2 ltac:(lia) 6 ltac:(lia)).
 pose proof (big_grows 2 ltac:(lia) (big 2 6) ltac:(lia)).
 pose proof (big_grows 2 ltac:(lia) (big 2 (big 2 6)) ltac:(lia)). lia.
Qed.

Inductive links : nat -> nat -> Prop :=
 | start_link : forall x, big 4 2<=x -> links 0 x
 | extend_link : forall i x p y, links i x -> x<=4*(2*p+6) ->
                              big p 2<=y -> links (S i) y.

Lemma links_size z i x : 2<=z<=273 -> links i x -> 64*Nat.iter i omega z+64<=x.
Proof.
 intros Z T. induction T as [x B|i x p y T U V L].
 - rewrite it0. pose proof seed. lia.
 - pose proof (it_up _ omega_steep i z ltac:(lia)). rewrite its.
   pose proof (big_exp p (Nat.iter i omega z) ltac:(lia) ltac:(lia)). lia.
Qed.

Definition grows_by_returns (n:nat) (a:nat -> nat) :=
 forall i, i<n -> exists k y, a i+2<=k /\ big k 2<=y /\ y<=4*a (S i).

Lemma iterate_a n (a:nat->nat) : 2<=n -> n<=a 0 -> grows_by_returns n a ->
 forall i, i<=n -> Nat.iter i omega n<=a i.
Proof.
 intros N B G i. induction i as [|i I];intro T.
 - rewrite it0. exact B.
 - specialize (I ltac:(lia)).
   destruct (G i T) as (k & y & L & M & U).
   pose proof (it_up _ omega_steep i n N).
   pose proof (big_exp k (Nat.iter i omega n) ltac:(lia) ltac:(lia)).
   rewrite its. lia.
Qed.

Definition witness k loss offset n (a:nat->nat) :=
 exists H r x v,
   3<=H /\ ginput v /\ margin r<=hd 4 v /\
   links k x /\ x<=4*(2*H+6) /\ K H v=loss*n+offset /\
   raw H v<a 0 /\ grows_by_returns n a.

Theorem far k loss offset n a :
  14<=S k<=273 -> 1<=loss<=61 -> offset<=102 ->
  witness k loss offset n a -> diagonal (diagonal (S k))<=a n.
Proof.
 intros Z L C (H & r & x & v & J & V & M & X & E & T & A & G).
 pose proof (links_size (S k) _ _ ltac:(lia) X).
 pose proof (it_up _ omega_steep k (S k) ltac:(lia)).
 pose proof (K_big H r v J V M).
 pose proof (big_exp (H-1) (Nat.iter k omega (S k)) ltac:(lia) ltac:(lia)).
 assert (D:diagonal (S k)<=n).
 { unfold diagonal. rewrite its.
   pose proof (it_up _ omega_steep (S k) (S k) ltac:(lia)) as Rise.
   rewrite its in Rise. nia. }
 assert (P:2<=diagonal (S k)).
 { unfold diagonal. pose proof (it_up _ omega_steep (S k) (S k) ltac:(lia)). lia. }
 apply (Nat.le_trans _ (diagonal n));[apply diagonal_up;assumption|].
 unfold diagonal. apply iterate_a;[lia| |exact G|lia].
 unfold raw in A. pose proof (seed_ceiling H r v J V M). nia.
Qed.
Print Assumptions far.
