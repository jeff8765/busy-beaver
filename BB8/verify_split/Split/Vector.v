(** The first three large entries after the head exclude the short
    exceptional tails in [ordered]. The second entry then fixes the
    length of the striped part modulo Mz. *)
From Split Require Export Stripe.
From SplitCert Require Export Trail.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque Qz Mz.
Lemma long_part : forall r t p, 3<=length (t++repeat 4 p) ->
    above (margin (r+2)+2) (firstn 3 (t++repeat 4 p)) -> 3<=length t.
Proof.
  intros r t p L H. pose proof (margin_lb (r+2)) as A. unfold above in H.
  destruct t as [|a [|b [|c t]]]; destruct p as [|p];
    cbn [length repeat firstn app] in *; try lia;
    repeat match goal with H0:Forall _ (_::_) |- _ => inversion H0;subst;clear H0 end; lia.
Qed.
Lemma counter_pad : forall t p, counterSum (t++repeat 4 p)=counterSum t+4*p.
Proof.
  induction t as [|a t IH];intro p.
  - induction p as [|p I];[reflexivity|].
    change (4+counterSum (repeat 4 p)=0+4*S p). rewrite app_nil_l in I.
    change (counterSum []) with 0 in I. lia.
  - change (a+counterSum (t++repeat 4 p)=a+counterSum t+4*p). rewrite IH. lia.
Qed.
Open Scope Z_scope.
Definition calc (h j k m a b c d:Z) :=
   66+3*a+2*b+3*c+2*d+h+8*(j+1)-4+40*Qz-2*m-6+k*(40*Qz-k-9).
Lemma poly_move : forall t k d, t=k+20*(Mz*d) ->
    t*(40*Qz-t-9)=k*(40*Qz-k-9)+Mz*(20*d*(40*Qz-t-k-9)).
Proof. intros t k d ->. ring. Qed.
Lemma second_fix : forall t k r u y,
    y=40*(Qz+Mz*r)-2*t-4 -> y=40*(Qz+Mz*u)-2*k-4 ->
    t=k+20*(Mz*(r-u)).
Proof. intros. rewrite Z.mul_sub_distr_l. lia. Qed.
Open Scope nat_scope.
Lemma vector_sum : forall H e m k v r, Stripe.ordered (tl v) -> front 3 r v ->
   two H e m k v ->
   exists u:Z, (Z.of_nat (counterSum v) =
    4*Z.of_nat (length v)-4 + 40*Qz-2*Z.of_nat m-6 +
    Z.of_nat k*(40*Qz-Z.of_nat k-9) + Mz*u)%Z.
Proof.
  intros H e m k [|a v] r O F [A B]; [destruct F as [L _];cbn [length] in L;lia|].
  destruct F as [L [_ G]]. cbn [tl length] in L,G. cbn [tl] in O.
  destruct O as [t [p [V C]]]. subst v.
  pose proof (long_part r t p ltac:(lia) G) as D. destruct C as [C|C];[lia|].
  destruct (digits A) as [u U]. destruct (digits B) as [y Y].
  unfold form in U,Y. cbn [hd second tl] in U,Y.
  change (Z.of_nat 4) with 4%Z in Y. change (Z.of_nat 6) with 6%Z in U.
  destruct (stripe_sum _ _ C) as [s S0].
  assert (E:exists z:Z, (Z.of_nat (length t)=Z.of_nat k+20*(Mz*z))%Z).
  { destruct t as [|b w];[cbn in D;lia|].
    destruct (proj1 C) as [w0 W0]. cbn [app hd] in Y.
    exists (w0-y)%Z. exact (second_fix _ _ _ _ _ W0 Y). }
  destruct E as [z Z0].
  exists (40*u+s+20*z*(40*Qz-Z.of_nat (length t)-Z.of_nat k-9))%Z.
  change (counterSum (a::t++repeat 4 p)) with (a+counterSum (t++repeat 4 p)).
  rewrite counter_pad. cbn [length]. rewrite length_app,repeat_length.
  rewrite !Nat2Z.inj_add,?Nat2Z.inj_mul,?Nat2Z.inj_succ,?Nat2Z.inj_add,U,S0.
  change (Z.of_nat 4) with 4%Z.
  pose proof (poly_move _ _ _ Z0) as Shift.
  replace (Z.of_nat (length t)*(40*Qz-Z.of_nat (length t)-5))%Z with
   (Z.of_nat (length t)*(40*Qz-Z.of_nat (length t)-9)+4*Z.of_nat (length t))%Z by ring.
  rewrite Shift. ring.
Qed.
Lemma pre_calc : forall H e m k v r h a b c d, Stripe.ordered (tl v) -> front 3 r v ->
   two H e m k v ->
   exists u:Z, (Z.of_nat (preScore a b c d h v) =
      calc (Z.of_nat h) (Z.of_nat (vlevel false v)) (Z.of_nat k) (Z.of_nat m)
        (Z.of_nat a) (Z.of_nat b) (Z.of_nat c) (Z.of_nat d)+Mz*u)%Z.
Proof.
  intros H e m k v r h a b c d T F V.
  destruct (vector_sum _ _ _ _ _ _ T F V) as [u W].
  assert (L:1<=length v) by (destruct F as [L _];lia).
  exists u. unfold preScore,calc,vlevel. rewrite !Nat2Z.inj_add,!Nat2Z.inj_mul,W.
  rewrite Nat2Z.inj_sub by exact L.
  change (Z.of_nat 66) with 66%Z. change (Z.of_nat 3) with 3%Z.
  change (Z.of_nat 2) with 2%Z. change (Z.of_nat 1) with 1%Z.
  change (Z.of_nat 4) with 4%Z. ring.
Qed.
Print Assumptions pre_calc.
