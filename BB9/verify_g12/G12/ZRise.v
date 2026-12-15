(** The number of outer rounds is a data value. One round consumes
    exactly two P blocks and raises the first counter past F_omega(a). *)
From G12 Require Export ZLoop.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque f evalR big omega Nat.iter.

Definition at_fold n a v :=
  path (bank n endWord) 0 true (a::v) /\ v<>[].
Definition last_at_least t :=
  exists h w, path stopWord h false w /\ 0<h /\ t<=h+1.

Lemma lead : forall j u x, path (bank j endWord) 0 true u ->
    2<=length u -> x<=hd 0 u -> exists a v, at_fold j a v /\ x<=a.
Proof.
  intros j [|a [|b v]] x H D X0; try (cbn [length] in D;lia).
  exists a,(b::v). split; [split;[exact H|discriminate]|exact X0].
Qed.

Lemma next_fold : forall k a v, at_fold (4+k) a v ->
    exists d w, at_fold (2+k) d w /\ omega a<=d.
Proof.
  intros k a v [R N].
  destruct (proj1 (proj1 R)) as [E A].
  pose proof (expose (2+k) _ _ N R) as H.
  apply Nat.even_spec in E. destruct E as [m E]. subst a.
  assert (M:1<=m) by lia.
  assert (V:1<=length v) by (destruct v;[contradiction|cbn;lia]).
  assert (L:length (v++[4;4])=length v+1+1) by
      (rewrite length_app;cbn [length];lia).
  destruct (finish_cycles _ _ _ _ M L H) as [u [J [D K]]].
  eapply lead;[exact J|lia|].
  pose proof (big_exp (length v+1+3*m) (2*m) ltac:(lia) ltac:(lia)). lia.
Qed.

Lemma last_fold : forall a v, at_fold 3 a v -> last_at_least a.
Proof.
  intros a v [R N]. destruct (proj1 (proj1 R)) as [E A].
  pose proof (expose 1 _ _ N R) as H.
  assert (D:Nat.even (a+2)=true).
  { apply Nat.even_spec in E. destruct E as [m E].
    apply Nat.even_spec. exists (m+1). lia. }
  pose proof (go_even _ _ _ _ _ H ltac:(lia) D (t_last0 0)) as R1.
  replace (a+2-2+0) with a in R1 by lia.
  pose proof (go_tail _ _ _ _ _ R1 ltac:(lia) E (t_last1 0)) as R2.
  exists (a-2+1),((v++[4;4])++[4]). split;[exact R2|lia].
Qed.

Lemma last_down : forall x y, x<=y -> last_at_least y -> last_at_least x.
Proof.
  intros x y K [h [w [R [H T]]]]. exists h,w. split;[exact R|lia].
Qed.
Theorem countdown : forall c a v, at_fold (2*c+3) a v ->
    last_at_least (Nat.iter c omega a).
Proof.
  induction c as [|c IH];intros a v H.
  - rewrite it0. exact (last_fold a v H).
  - assert (A:2<=a) by (exact (proj2 (proj1 (proj1 (proj1 H))))).
    replace (2*S c+3) with (4+(2*c+1)) in H by lia.
    destruct (next_fold _ _ _ H) as [b [w [Q K]]].
    replace (2+(2*c+1)) with (2*c+3) in Q by lia.
    rewrite itr. eapply last_down; [|exact (IH _ _ Q)].
    apply (it_base _ omega_steep omega_mono);[pose proof (omega_steep _ A);lia|exact K].
Qed.
Print Assumptions countdown.
