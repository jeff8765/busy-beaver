(** Accumulated time at block boundaries. Each completed local rule
    increases the one count by at least x+1, x the leading block size. *)
From R4 Require Export RBlockTime.
From Q9 Require Q9Rules Q9Start.
From Q9 Require Export Q9AbsEpoch Q9Statement.
Import ListNotations.
Set Default Goal Selector "!".
Local Open Scope nat_scope.

Definition budget n := n*n*2000.
Definition paid a b :=
  exists k, multistep boost k a b /\ (a -->* b) /\
    forall y, ones b y -> exists x, ones a x /\ k + budget x <= budget y.
Notation "a '==p>' b" := (paid a b) (at level 40).

Lemma paid_refl : forall a, a ==p> a.
Proof.
  intro a. exists 0. split;[constructor|]. split;[constructor|]. intros y W. exists y. split;[exact W|lia].
Qed.
Lemma paid_trans : forall a b c, a ==p> b -> b ==p> c -> a ==p> c.
Proof.
  intros a b c [k [R [R0 P]]] [l [S [S0 U]]]. exists (k+l).
  split;[eapply multistep_trans;eassumption|].
  split;[eapply evstep_trans;eassumption|].
  intros z W. destruct (U z W) as [y [V H]]. destruct (P y V) as [x [X D]].
  exists x. split;[exact X|lia].
Qed.
Lemma pay_for : forall a b u x y, a ==[pulse u]=> b -> a -->* b -> ones a x -> ones b y ->
    x+(u+1) <= y -> a ==p> b.
Proof.
  intros a b u x y [k [R L]] R0 X Y D. exists k. split;[exact R|]. split;[exact R0|].
  intros v V. rewrite (ones_unique b v y V Y). exists x. split;[exact X|].
  pose proof (Nat.mul_le_mono _ _ _ _ D D). unfold budget, pulse in *. nia.
Qed.

Lemma ones_blk : forall l, ones (blk l) (3+list_sum l).
Proof.
  intros [|a l].
  - exists A,[S1;S1;S1],[S0],S0. split; reflexivity.
  - exists A,[S1;S1;S1],([S0] ++ [S1] ^^ a ++ rlist l),S0. split.
    + rewrite blk_cons, rblocks_eq, !Str_app_assoc. reflexivity.
    + rewrite !count1_app, count1_pow, count1_rlist. simpl. lia.
Qed.
Lemma ones_zero : ones c0 0.
Proof. exists A,([]:list Sym),([]:list Sym),S0. split;reflexivity. Qed.
Lemma sum_zeros : forall i, list_sum (repeat 0 i)=0.
Proof. induction i; [reflexivity|]. unfold list_sum in *. simpl in *. lia. Qed.
Lemma sum_cons : forall v l, list_sum (v::l)=v+list_sum l.
Proof. reflexivity. Qed.

Ltac pay H J := eapply pay_for;[apply H;try assumption | first [apply J | apply progress_evstep;apply J];try assumption | first [apply ones_blk|apply ones_zero]
   |first [apply ones_blk|apply ones_halt] |
   repeat first [rewrite sum_cons|rewrite list_sum_app|rewrite sum_zeros|rewrite list_sum_rep2];
   simpl;lia].
