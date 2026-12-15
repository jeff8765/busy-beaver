(** A bracket for the number of growth rounds, in just the finite FGH.
    Two applications at each repeated level are essential. *)
From G12 Require Export ZResult GTwo.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Local Opaque f evalR Nat.iter big fin_fgh.

Definition scale (n:nat) :=
    fin_fgh 9 (fin_fgh 9 (fin_fgh 6 (fin_fgh 6
     (fin_fgh 4 (fin_fgh 3 (fin_fgh 3 n)))))).

Lemma faster_base : forall x, 2<=x -> 4*fin_fgh 2 x+4<=big 1 (4*x).
Proof.
  intros x X. rewrite f2_pow,big1.
  replace (4*x) with (3*x+x) by lia. rewrite Nat.pow_add_r.
  assert (L:x<=2^(3*x)).
  { induction X as [|x X I];[cbn;lia|].
    replace (3*S x) with (S (S (S (3*x)))) by lia.
    rewrite !Nat.pow_succ_r'. lia. }
  pose proof (Nat.pow_nonzero 2 x ltac:(lia)). nia.
Qed.

Lemma one_level_more : forall k, k>=1 -> forall x, 2<=x ->
   4*fin_fgh (S k) x+4<=big k (4*x).
Proof.
  intros k L. induction L;intros x X;[apply faster_base,X|].
  rewrite bigS by lia. pose proof (half (4*x)).
  replace (4*x/2) with (x+x) by lia.
  rewrite itplus. pose proof (it6 _ (big_grows m L) x) as J.
  pose proof (sim_steps m _ L (steep_f (S m)) IHL x (x+2) (Nat.iter x (big m) 6)
     ltac:(lia) ltac:(lia)) as G.
  pose proof (f_shift x (S m) x X) as D. rewrite <- f_iter in D. lia.
Qed.

Lemma carry : forall k x y, 1<=k -> 2<=x -> 4*x<=y ->
    4*fin_fgh (S k) x+4<=big k y.
Proof.
  intros k x y K X H. eapply Nat.le_trans;[apply one_level_more;assumption|].
  apply big_inc;lia.
Qed.

(** The second entry of the initial vector is E^[8](4).  One application
    of E makes 632 and there are seven more, enough for F_3(7). *)
Lemma start_high : 4*fin_fgh 3 7 <= hd 0 (f 2 initial).
Proof.
  rewrite first_f by lia. unfold initial.
  rewrite (evalR_two [14;4;4;4] 7 eq_refl). cbn [hd tl].
  rewrite Nat.iter_succ_r.
  assert (K:forall n x, Nat.iter n pulse x=Nat.iter n (big 1) x).
  { induction n;intros;[reflexivity|rewrite !its,IHn,big1;reflexivity]. }
  replace (pulse 4) with 632 by reflexivity. rewrite K.
  pose proof (sim_steps 1 _ ltac:(lia) (steep_f 2) faster_base 7 (7+2) 632
      ltac:(lia) ltac:(lia)).
  pose proof (f_shift 7 2 7 ltac:(lia)) as Z. rewrite <- f_iter in Z. lia.
Qed.

Lemma loaded_high : 4*fin_fgh 3 (fin_fgh 3 7)+4 <= hd 0 loaded.
Proof.
  eapply Nat.le_trans;[|apply (two_jump 2 (f 2 initial));[lia|apply f_valid;exact (proj1 at_start)]].
  apply (carry 2);[lia|pose proof (steep_f 3 7 ltac:(lia));lia|apply start_high].
Qed.

Lemma after_one : forall j k v t, 1<=j -> 1<=k -> valid v ->
   big k (hd 0 v) <= hd 0 (f j (f k v++t)).
Proof.
  intros j k v t J K V. rewrite first_f by lia.
  pose proof (big_tail k K _ (valid_ok2 _ V)) as H. rewrite (hd4 _ V) in H.
  pose proof (f_length k v) as L.
  destruct (f k v) as [|a [|b w]];try (cbn [length] in L;lia).
  cbn [tl] in H. inversion H. cbn [tl hd app]. lia.
Qed.

Lemma swell_head : forall j v, 1<=j -> 2<=length v ->
    hd 0 (swell j v)=hd 0 (f j v).
Proof.
  intros j v J L. unfold swell.
  assert (T:forall (w t:list nat), 0<length w -> hd 0 (w++t)=hd 0 w).
  { intros [|a w] t A;[cbn in A;lia|reflexivity]. }
  rewrite T by (rewrite f_length;lia). rewrite !first_f by lia.
  destruct v as [|a [|b w]];[cbn in L;lia|cbn in L;lia|reflexivity].
Qed.

Definition takeoff := f 5 (swell 2 loaded).
Lemma takeoff_valid : valid takeoff.
Proof. apply f_valid,swell_valid. exact (proj1 enter_cycle). Qed.

Lemma takeoff_high :
  4*fin_fgh 4 (fin_fgh 3 (fin_fgh 3 7))+4 <= hd 0 takeoff.
Proof.
  unfold takeoff,swell.
  eapply Nat.le_trans;[|apply (after_one 5 3);[lia|lia|
    apply valid_suf;[exact (proj1 enter_cycle)|repeat constructor]]].
  apply (carry 3);[lia| |].
  - pose proof (steep_f 3 7 ltac:(lia)).
    pose proof (steep_f 3 (fin_fgh 3 7) ltac:(lia)). lia.
  - pose proof loaded_high. unfold loaded in *.
    pose proof (f_length 2 (f 2 (f 2 initial))) as L.
    destruct (f 2 (f 2 (f 2 initial)));[cbn in L;lia|exact (Nat.le_trans _ _ _ (Nat.le_add_r _ 4) H)].
Qed.

Lemma raise_twice : forall j x y, 1<=j -> 2<=x -> 4*x<=y ->
    4*fin_fgh (S j) (fin_fgh (S j) x)+8<=big j (big j y).
Proof.
  intros j x y J X Y. pose proof (carry j x y J X Y).
  pose proof (steep_f (S j) x X).
  pose proof (carry j (fin_fgh (S j) x+1) (big j y) J ltac:(lia) ltac:(lia)).
  pose proof (strict_f (S j) (fin_fgh (S j) x) (fin_fgh (S j) x+1) ltac:(lia) ltac:(lia)).
  lia.
Qed.

Lemma takeoff_twice :
  4*fin_fgh 6 (fin_fgh 6 (fin_fgh 4 (fin_fgh 3 (fin_fgh 3 7))))+8
  <= hd 0 (swell 5 (pump 2 loaded)).
Proof.
  rewrite swell_head by (first [lia|rewrite pump_len;lia]).
  change (4*fin_fgh 6 (fin_fgh 6 (fin_fgh 4 (fin_fgh 3 (fin_fgh 3 7))))+8 <= hd 0 (quad 5 takeoff)).
  eapply Nat.le_trans;[|apply four_jump;[lia|exact takeoff_valid]].
  apply (raise_twice 5);[lia| |pose proof takeoff_high;lia].
  pose proof (steep_f 3 7 ltac:(lia)).
  pose proof (steep_f 3 (fin_fgh 3 7) ltac:(lia)).
  pose proof (steep_f 4 (fin_fgh 3 (fin_fgh 3 7)) ltac:(lia)). lia.
Qed.

Lemma scale_floor : forall n, 2<=n -> n<scale n.
Proof.
  intros n N. unfold scale.
  pose proof (steep_f 3 n N).
  pose proof (steep_f 3 (fin_fgh 3 n) ltac:(lia)).
  pose proof (steep_f 4 (fin_fgh 3 (fin_fgh 3 n)) ltac:(lia)).
  pose proof (steep_f 6 (fin_fgh 4 (fin_fgh 3 (fin_fgh 3 n))) ltac:(lia)).
  pose proof (steep_f 6 (fin_fgh 6 (fin_fgh 4 (fin_fgh 3 (fin_fgh 3 n)))) ltac:(lia)).
  pose proof (steep_f 9 (fin_fgh 6 (fin_fgh 6 (fin_fgh 4 (fin_fgh 3 (fin_fgh 3 n))))) ltac:(lia)).
  pose proof (steep_f 9 (fin_fgh 9 (fin_fgh 6 (fin_fgh 6 (fin_fgh 4 (fin_fgh 3 (fin_fgh 3 n)))))) ltac:(lia)).
  lia.
Qed.

Theorem rounds_low : scale 7<rounds.
Proof.
  assert (T:valid (swell 5 (pump 2 loaded))).
  { apply swell_valid,four_valid,swell_valid. exact (proj1 enter_cycle). }
  assert (H:4*scale 7+8<=source).
  { unfold source,scale,pump at 1. eapply Nat.le_trans;[|apply (four_jump 8) ;[lia|exact T]].
    apply (raise_twice 8);[lia| |pose proof takeoff_twice;lia].
    pose proof (steep_f 3 7 ltac:(lia)).
    pose proof (steep_f 3 (fin_fgh 3 7) ltac:(lia)).
    pose proof (steep_f 4 (fin_fgh 3 (fin_fgh 3 7)) ltac:(lia)).
    pose proof (steep_f 6 (fin_fgh 4 (fin_fgh 3 (fin_fgh 3 7))) ltac:(lia)).
    pose proof (steep_f 6 (fin_fgh 6 (fin_fgh 4 (fin_fgh 3 (fin_fgh 3 7)))) ltac:(lia)). lia. }
  pose proof source_split. lia.
Qed.

Theorem sharp_lower : exists time score, run_Z champion time score /\
   diagonal (scale 7)<score /\ score<time.
Proof.
  destruct exact_rounds_Z as [n [c [R [B [T _]]]]]. exists n,c. split; [exact R|].
  pose proof (scale_floor 7 ltac:(lia)).
  pose proof (diagonal_up (scale 7) rounds ltac:(lia) ltac:(pose proof rounds_low;lia)). lia.
Qed.
Print Assumptions sharp_lower.
