(** Repeated 22-operation subruns. An iteration contains three free
    pairs and four resets. Free pairs may precede the first three resets. *)
From GCert Require Export Reset.
Set Default Goal Selector "!".
Open Scope nat_scope.

Fixpoint advance (a:nat) :=
 match a with 0=>[] | S b=>ov 2::ov 2::advance b end.
Definition group (a:nat) := advance a++ov 1::reset.
Definition pattern a b g c := group a++group b++group g++group 0++advance c.

Lemma at_higher : forall H k r e d v j,
 frame H k r e d v -> k<=j -> frame H j r e d v.
Proof.
 intros. eapply frame_lift;[eassumption|eassumption|].
 eapply budget_enlarge;[apply (fbudget H0)|assumption|lia].
Qed.
Lemma free_pair : forall h v, good 4 h ->
 follows [ov 2;ov 2] (State h false v) (State h false (v++[4])).
Proof.
 intros h v [E G]. eapply fol_cons;[apply ps_even;[lia|assumption]|].
 replace (h-2+2) with h by lia.
 eapply fol_cons;[apply ps_even;[lia|assumption]|].
 replace (h-2+2) with h by lia. apply fol_nil.
Qed.
Lemma advance_run : forall H k r e d v h n j,
 frame H k r e d v -> 1<=d -> length v=j+1 -> good 4 h ->
 exists w, frame H k r e d w /\ length w=j+n+1 /\
  hd 0 w=hd 0 v /\ second w=second v /\ follows (advance n) (State h false v) (State h false w).
Proof.
 intros H k r e d v h n. revert v. induction n;intros v j B D L G.
 - exists v. rewrite Nat.add_0_r. split;[exact B|]. split;[exact L|].
   split;[reflexivity|]. split;[reflexivity|constructor].
 - destruct (IHn (v++[4]) (j+1) (frame_push _ _ _ _ _ _ B) D
     ltac:(rewrite length_app,L;cbn [length];lia) G) as [w [F [M [A [C T]]]]].
   destruct (bumped v ltac:(destruct (flower B);lia)) as [U V].
   exists w. split;[exact F|]. split;[lia|]. split;[congruence|]. split;[congruence|].
   exact (follows_cat [ov 2;ov 2] (advance n) _ _ _ (free_pair _ v G) T).
Qed.
Lemma good_new : forall a r, margin r<=a -> good 2 a -> good 4 (a-2).
Proof.
 intros a r F [P G]. destruct (good_m2 _ _ (conj P G)) as [D _].
 split;[exact D|pose proof (margin_lb r);lia].
Qed.
Lemma group_run : forall H k r e d v h a j,
 frame H k r e d v -> 2<=d -> length v=j+1 -> good 4 h -> k<=j+a ->
 exists K s w, sub H K /\ frame K (j+a) s e 3 w /\ length w=j+a+1 /\
   two K e (j+a) (j+a) w /\ good 4 (hd 0 v-2) /\
   follows (group a) (State h false v) (State (hd 0 v-2) false w).
Proof.
 intros H k r e d v h a j T D L G J.
 destruct (advance_run _ _ _ _ _ _ _ a _ T ltac:(lia) L G) as [w [F [N [C [_ S0]]]]].
 destruct w as [|x w];[cbn in N;lia|]. destruct d;[lia|]. change (x=hd 0 v) in C.
 assert (E: Nat.odd (h-1)=true) by (apply back_odd;apply good_weaken with 4;[lia|assumption]).
 pose proof (at_higher _ _ _ _ _ _ _ F J) as U.
 destruct (reset_frame _ _ _ _ _ (h-1) _ _ U ltac:(lia) ltac:(cbn [length] in N;lia) E)
   as [K [Y [V [B P]]]].
 exists K,(r+2*(h-1+1)+4),(resetF (j+a) (h-1) w). split;[exact Y|].
 split;[exact V|]. split;[apply reset_length|]. split;[exact B|].
 rewrite <-C. split.
 - apply (good_new x r);[apply (flower F)|apply (fvalid F)].
 - unfold group. eapply follows_cat;[exact S0|]. destruct G as [I R].
   eapply fol_cons;[apply ps_even;[lia|assumption]|]. replace (h-2+1) with (h-1) by lia. exact P.
Qed.

Lemma pattern_run : forall H k r e d v h a b g c j,
 frame H k r e d v -> 2<=d -> length v=j+1 -> good 4 h -> k<=j+a ->
 exists K s w x, sub H K /\ frame K (j+a+b+g) s e 3 w /\ length w=j+(a+b+g+c)+1 /\
   two K e (j+a+b+g) (j+a+b+g) w /\ raised K e (j+a+b+g) 6 x /\ good 4 (x-2) /\
   follows (pattern a b g c) (State h false v) (State (x-2) false w).
Proof.
 intros H k r e d v h a b g c j F D L G J.
 destruct (group_run _ _ _ _ _ _ _ a j F D L G J) as [A [s1 [v1 [I1 [F1 [L1 [_ [G1 P1]]]]]]]].
 destruct (group_run _ _ _ _ _ _ _ b _ F1 ltac:(lia) L1 G1 ltac:(lia))
   as [B [s2 [v2 [I2 [F2 [L2 [_ [G2 P2]]]]]]]].
 destruct (group_run _ _ _ _ _ _ _ g _ F2 ltac:(lia) L2 G2 ltac:(lia))
   as [C [s3 [v3 [I3 [F3 [L3 [[X _] [G3 P3]]]]]]]].
 destruct (group_run _ _ _ _ _ _ _ 0 _ F3 ltac:(lia) L3 G3 ltac:(lia))
   as [K [s4 [v4 [I4 [F4 [L4 [B4 [G4 P4]]]]]]]].
 rewrite Nat.add_0_r in F4,L4,B4.
 destruct (advance_run _ _ _ _ _ _ _ c _ F4 ltac:(lia) L4 G4) as [w [W [L5 [U [V P5]]]]].
 exists K,s4,w,(hd 0 v3). split.
 - eapply sub_trans;[exact I1|]. eapply sub_trans;[exact I2|]. eapply sub_trans;eassumption.
 - split;[exact W|]. split;[lia|]. split;[unfold two;rewrite U,V;exact B4|].
   split;[exact (raised_sub _ _ _ _ _ _ I4 X)|]. split;[exact G4|].
   unfold pattern.
   eapply follows_cat;[exact P1|]. eapply follows_cat;[exact P2|].
   eapply follows_cat;[exact P3|]. eapply follows_cat;[exact P4|]. exact P5.
Qed.

Lemma patterns : forall a b g c q H k r e d v h j,
 1<=q -> frame H k r e d v -> 2<=d -> length v=j+1 -> good 4 h -> k<=j+a ->
 let endk := j+(q-1)*(a+b+g+c)+a+b+g in
 exists K s w x, sub H K /\ frame K endk s e 3 w /\ length w=j+q*(a+b+g+c)+1 /\
   two K e endk endk w /\ raised K e endk 6 x /\ good 4 (x-2) /\
   times (follows (pattern a b g c)) q (State h false v) (State (x-2) false w).
Proof.
 intros a b g c q. induction q as [|q IH];intros H k r e d v h j Q F D L G J;
 [lia|].
 destruct (pattern_run _ _ _ _ _ _ _ a b g c j F D L G J) as [A [t [u [y [U [B [N [T [R [G0 P]]]]]]]]]].
 destruct q as [|q].
 - cbn [Nat.sub Nat.mul]. rewrite !Nat.add_0_r.
   exists A,t,u,y. split;[exact U|]. split;[exact B|]. split;[assumption|].
   split;[assumption|]. split;[exact R|]. split;[exact G0|].
   eapply ti_cons;[exact P|constructor].
 - destruct (IH _ _ _ _ _ _ _ _ ltac:(lia) B ltac:(lia) N G0 ltac:(lia))
     as [K [s [w [x [I [F2 [L2 [T2 [X [G2 P2]]]]]]]]]].
   cbn zeta.
   replace (j+(S (S q)-1)*(a+b+g+c)+a+b+g) with
        (j+(a+b+g+c)+(S q-1)*(a+b+g+c)+a+b+g) by (cbn [Nat.sub Nat.mul];lia).
   exists K,s,w,x. split;[eapply sub_trans; eassumption|].
   split;[exact F2|]. split;[rewrite Nat.mul_succ_l;lia|].
   split;[exact T2|]. split;[exact X|]. split;[exact G2|].
   eapply ti_cons;eassumption.
Qed.
