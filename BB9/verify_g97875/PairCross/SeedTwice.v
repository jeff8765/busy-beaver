(** A second checkpoint in the opening. The initial raw power is a
    separate variable. All later powers have a common center at the
    precision needed by both recoveries. *)
From PairCross Require Export Seed.
Set Default Goal Selector "!".
Open Scope Z_scope.
Local Opaque Nat.iter f big pulse Nat.pow evalR Z.pow Q0 factorM.

Lemma later_ready u F G :
 progress moving u starting_env F -> progress moving u (raised F) G ->
 can_refresh G prim.
Proof.
 intros X Y.
 pose proof (progress_history _ _ _ _ X) as P.
 pose proof (progress_history _ _ _ _ Y) as T.
 pose proof (hist_ext P) as J. pose proof (hist_ext T) as L.
 cbn [raised upto table] in L.
 destruct (triple_center _ _ _ certified_five (proj1 lifted_opening)
             (cat_raised _ _ _ _ P T)) as (q & U & C).
 destruct (seed_ready _ U) as (y & M & E & I0).
 exists y. split;[|exact I0].
 eapply moving_input with (c:=q);[exact Y| |exact E|].
 - apply stronger.
   assert (M' : forall H,cond starting_env H y).
   { intros H. unfold starting_env,mark_env in M|-*. cbn [cond] in M|-*. exact M. }
   eapply moving_input with (c:=q); [exact X|apply M'|exact E|].
   intros i I1. unfold weight. rewrite <- (ext_eq L i (proj2 I1)).
   apply C. pose proof (ext_ge L). lia.
 - intros i I1. cbn [raised upto] in I1.
   eapply Z.divide_trans;[apply Z.divide_factor_l|apply C].
   pose proof (ext_ge J). lia.
Qed.

Definition two_refresh p q ps ts :=
 match replay moving first_route (activate 1 opening) ps with
 | Some b=>match refresh true prim p p b with
   | Some d=>match replay moving first_route d ts with
     | Some z=>refresh false prim q q z
     | None=>None end
   | None=>None end
 | None=>None end.
Lemma two_refresh_ok p q ps ts b :
 two_refresh p q ps ts=Some b ->
 exists F d, history first_route initial_env F /\
             executes (ps++ts) blank_state d /\ realizes (mute F) b d.
Proof.
 unfold two_refresh.
 destruct (replay _ _ _ _) as [a|] eqn:D;[|discriminate].
 destruct (refresh _ _ _ _ _) as [h|] eqn:T;[|discriminate].
 destruct (replay moving _ h ts) as [z|] eqn:U;[|discriminate].
 intros L.
 destruct (replay_ok _ _ _ _ _ D _ _ certified_class lifted_opening)
   as (E & e & P & X & R).
 pose proof (moving_ready _ _ _ _ certified_five P seed_ready) as Q.
 assert (K:realizes (raised E) h e) by exact (refresh_ok true _ _ _ _ _ _ _ Q R T).
 destruct (replay_ok _ _ _ _ _ U _ _ certified_class K)
   as (F & d & Y & A & V).
 pose proof (later_ready _ _ _ P Y) as W.
 exists F,d. split.
 - destruct (cat_raised _ _ _ _ (progress_history _ _ _ _ P)
                       (progress_history _ _ _ _ Y)) as [Z0 H B].
   constructor;assumption.
 - split;[eapply executes_cat;eauto|exact (refresh_ok false _ _ _ _ _ _ _ W V L)].
Qed.

Definition check_two m ps j p n q cut :=
 match two_refresh p q (firstn j ps) (firstn n (skipn j ps)) with
 | Some b=>good_arrival m 3898
   (follow_focus first_route b (skipn n (skipn j ps)) cut 3898)
 | None=>false end.
Theorem two_sound m ps j p n q cut :
 check_two m ps j p n q cut=true -> first_contract m ps.
Proof.
 unfold check_two.
 destruct (two_refresh _ _ _ _) as [b|] eqn:P;[|discriminate].
 destruct (follow_focus _ _ _ _ _) as [a|] eqn:D;[|discriminate].
 intros B. destruct (two_refresh_ok _ _ _ _ _ P) as (E & e & T & U & I0).
 destruct (follow_focus_ok _ _ _ _ _ _ _ _ certified_class I0 D)
   as (F & z & Y & X & R & V).
 destruct (arrival_read _ _ _ _ _ R B) as [W G].
 exists F,z. split;[exact (cat_muted _ _ _ _ T Y)|].
 split.
 - pose proof (executes_cat _ _ _ _ _ U X) as H.
   rewrite <-app_assoc,firstn_skipn,firstn_skipn in H. exact H.
 - split;[exact V|]. split;assumption.
Qed.
Print Assumptions two_sound.
