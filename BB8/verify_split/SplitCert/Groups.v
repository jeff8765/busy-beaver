(** Repeated reset blocks for the 321-fold run. *)
From SplitCert Require Export Reset.
Set Default Goal Selector "!".
Open Scope nat_scope.

Fixpoint advance (a:nat) :=
 match a with 0=>[] | S b=>ov 2::ov 2::advance b end.
Definition group (a:nat) := advance a++ov 1::reset.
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

(** A list of free advances before each of the leading resets.
    The penultimate reset follows a more pairs. The final reset
    follows b pairs, leaving c pairs after it. *)
Fixpoint reset_block (xs:list nat) (a b c:nat) :=
 match xs with
 | [] => group a ++ group b ++ advance c
 | x::t => group x ++ reset_block t a b c
 end.

Lemma reset_block_run : forall xs a b c H k r e d v h j,
 frame H k r e d v -> 2<=d -> length v=j+1 -> good 4 h -> k<=j+hd a xs ->
 exists K s w x, sub H K /\ frame K (j+list_sum xs+a+b) s e 3 w /\
   length w=j+(list_sum xs+a+b+c)+1 /\
   two K e (j+list_sum xs+a+b) (j+list_sum xs+a+b) w /\
   raised K e (j+list_sum xs+a) 6 x /\ good 4 (x-2) /\
   follows (reset_block xs a b c) (State h false v) (State (x-2) false w).
Proof.
 induction xs as [|g xs IH];intros a b c H k r e d v h j F D L G J.
 - cbn [list_sum fold_right hd reset_block] in *. rewrite !Nat.add_0_r.
   destruct (group_run _ _ _ _ _ _ _ a j F D L G J)
     as [A [s1 [v1 [I1 [F1 [L1 [[X _] [G1 P1]]]]]]]].
   destruct (group_run _ _ _ _ _ _ _ b _ F1 ltac:(lia) L1 G1 ltac:(lia))
     as [K [s2 [v2 [I2 [F2 [L2 [B2 [G2 P2]]]]]]]].
   destruct (advance_run _ _ _ _ _ _ _ c _ F2 ltac:(lia) L2 G2)
     as [w [W [L3 [U [V P3]]]]].
   exists K,s2,w,(hd 0 v1). split;[eapply sub_trans; eassumption|].
   split;[exact W|]. split;[lia|]. split;[unfold two;rewrite U,V;exact B2|].
   split;[exact (raised_sub _ _ _ _ _ _ I2 X)|]. split;[exact G2|].
   eapply follows_cat;[exact P1|]. eapply follows_cat;eassumption.
 - cbn [hd reset_block] in *.
   destruct (group_run _ _ _ _ _ _ _ g j F D L G J)
     as [A [s1 [v1 [I1 [F1 [L1 [_ [G1 P1]]]]]]]].
   destruct (IH a b c _ _ _ _ _ _ _ _ F1 ltac:(lia) L1 G1 ltac:(lia))
     as [K [t [w [x [V [A0 [N [I [R [Y S0]]]]]]]]]].
   replace (list_sum (g::xs)) with (g+list_sum xs) by reflexivity.
   replace (j+(g+list_sum xs)) with (j+g+list_sum xs) by lia.
   exists K,t,w,x. split;[eapply sub_trans;eassumption|].
   split;[exact A0|]. split;[lia|]. split;[exact I|].
   split;[exact R|]. split;[exact Y|]. eapply follows_cat;eassumption.
Qed.

Lemma reset_blocks : forall xs a b c q H k r e d v h j,
 1<=q -> frame H k r e d v -> 2<=d -> length v=j+1 -> good 4 h -> k<=j+hd a xs ->
 let step := list_sum xs+a+b+c in
 let old := j+(q-1)*step+list_sum xs+a in
 exists K s w x, sub H K /\ frame K (old+b) s e 3 w /\ length w=j+q*step+1 /\
   two K e (old+b) (old+b) w /\ raised K e old 6 x /\ good 4 (x-2) /\
   times (follows (reset_block xs a b c)) q (State h false v) (State (x-2) false w).
Proof.
 intros xs a b c q. induction q as [|q IH];intros H k r e d v h j Q F D L G J;
 [lia|].
 destruct (reset_block_run xs a b c H k r e d v h j F D L G J)
   as [A [t [u [y [U [B [N [T [R [G0 P]]]]]]]]]].
 destruct q as [|q].
 - cbn [Nat.sub Nat.mul]. rewrite !Nat.add_0_r.
   exists A,t,u,y. split;[exact U|]. split;[exact B|]. split;[assumption|].
   split;[assumption|]. split;[exact R|]. split;[exact G0|].
   eapply ti_cons;[exact P|constructor].
 - destruct (IH _ _ _ _ _ _ _ _ ltac:(lia) B ltac:(lia) N G0 ltac:(lia))
     as [K [s [w [x [I [F2 [L2 [T2 [X [G2 P2]]]]]]]]]].
   cbn zeta.
   set (gain:=list_sum xs+a+b+c) in *.
   replace (j+(S (S q)-1)*gain+list_sum xs+a) with
        (j+gain+(S q-1)*gain+list_sum xs+a) by (cbn [Nat.sub Nat.mul];lia).
   exists K,s,w,x. split;[eapply sub_trans; eassumption|].
   split;[exact F2|]. split;[rewrite Nat.mul_succ_l;lia|].
   split;[exact T2|]. split;[exact X|]. split;[exact G2|].
   eapply ti_cons;eassumption.
Qed.
