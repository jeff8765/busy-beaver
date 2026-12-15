(** Timed rules with the trailing tape context retained. *)
From Roro Require Export RFour RPaid.
Import ListNotations.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Definition slit xs y t := snap (gap y (rb t (const S0))) (y+list_sum t) xs.
Definition stop_node a d r : node :=
  (finish_at (5+4*(3*a+4)) d (rb r (const S0)),50+20*a+d+list_sum r).
Ltac mass_rule e := eapply pay_for with (x:=e); [cbn [slit view snap start stop_node fst]|
   cbn [slit view snap start stop_node snd];addmass].
Lemma prelude : start ==p> view [2;2;2;1].
Proof. mass_rule 0. eapply tpad; [apply boot|unfold pulse;lia]. Qed.
Lemma born : forall y, 2<=y ->
   view [2*y;0;0;1] ==p> view (2::38::0::repeat 2 (3*y-3)++[1]).
Proof. intros. mass_rule (2*y). apply rebuild_two;auto. Qed.
Lemma many : forall k y, k+4<=2*y ->
   view (2*y::repeat 0 (k+4)++[1]) ==p>
   view (13::0::repeat 2 k++11::0::repeat 2 (3*y-(k+4))++[1]).
Proof. intros. mass_rule (2*y). apply rebuild;auto. Qed.
Lemma start_four : forall x r,
   view (x::1::0::2::2::r) ==p> view (2::(9*x+24)::0::r).
Proof. intros. mass_rule (x+1). apply (minor_four x (rb r (const S0))). Qed.
Lemma next_four : forall k x r, k+4<=x ->
   view (x::repeat 0 (k+4)++1::0::2::r) ==p>
   view (13::0::repeat 2 k++11::(3*x+4-2*(k+4))::0::r).
Proof.
  intros k x r H. mass_rule x.
  pose proof (major_four k x (rb r (const S0)) H) as L.
  rewrite <- !frame_app in L. cbn [app] in L. repeat rewrite <- app_assoc in L. exact L.
Qed.
Lemma enter_gap : forall a x d r, S a<=x ->
   view (x::repeat 0 (S a)++1::(d+2)::r) ==p>
   slit (repeat 2 a++[8]) (3*x+2-2*a) (d::r).
Proof.
  intros a x d r H. mass_rule x.
  pose proof (solid a x d (rb r (const S0)) H) as L.
  rewrite <- frame_app in L. cbn [app] in L. rewrite <- app_assoc in L. exact L.
Qed.
Lemma go_long : forall k x y r, k+3<=x ->
   slit (x::repeat 0 (k+3)) (y+2) r ==p>
   view (13::0::repeat 2 k++(3*x+1-2*k)::y::r).
Proof.
  intros k x y r H. mass_rule x.
  pose proof (odd_many k x y (rb r (const S0)) H) as L.
  rewrite <- frame_app in L. cbn [app] in L. rewrite <- app_assoc in L. exact L.
Qed.
Lemma go_two : forall x y r, 2<=x ->
   slit [x;0;0] (y+2) r ==p> view (13::(3*x+1)::y::r).
Proof. intros. mass_rule x. apply (odd_two x y (rb r (const S0))); auto. Qed.
Lemma go_one : forall x y r, 1<=x ->
   slit [x;0] (y+4) r ==p> view ((9*x+22)::y::r).
Proof. intros. mass_rule x. apply (odd_one x y (rb r (const S0))); auto. Qed.
Lemma go_none : forall x y d r,
   slit [x] (S y) ((d+2)::r) ==p> view ((3*x+3*S y+6)::d::r).
Proof. intros. mass_rule (x+S y). apply (odd_short x y d (rb r (const S0))). Qed.
Lemma go_even : forall a b d r,
   view (2*a::1::(b+3)::(d+2)::r) ==p> view ((6*(2*a)+3*(b+3)+14)::d::r).
Proof. intros. mass_rule (2*a+(b+3)). apply (edge_even a b d (rb r (const S0))). Qed.
Lemma go_stop : forall a d r,
   view ((2*a+1)::1::(d+2)::r) ==p> stop_node a d r.
Proof. intros. mass_rule (2*a+1). apply edge_halt. Qed.

Lemma simple : forall n x d t, n<=x ->
   view (x::repeat 0 n++(d+2)::t) ==p> view (repeat 2 n++(3*x+6-2*n)::d::t).
Proof. intros. apply pay_R0;auto. Qed.
Lemma firsts : forall k x c r,
   view (x::(c+2*k)::r) ==p> view (iter k (Gq 0) x :: c :: r).
Proof. intros. apply p_R0_iter,pay_R0. Qed.
Lemma unroll : forall x bs rest, Nat.Even x -> Forall Nat.Even bs -> NZ bs -> 1<=x ->
  view (x :: bs ++ rest) ==p> view (clr 0 x bs :: repeat 0 (length bs) ++ rest).
Proof. intros. exact (proj1 (p_Clear (const S0) 0 (pay_R0 _ _) x bs rest H H0 H1 ltac:(auto))). Qed.
