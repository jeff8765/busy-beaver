(** From a certified opening to the last incoming state of its round.
    The return count is obtained from the actual pivotal configuration. *)
From PairRound Require Export Thread.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque Nat.iter f big pulse Nat.pow evalR Z.pow Q0 factorM.

Lemma pivot_data E F u k j v :
 history u E F -> (upto E<k<=upto F)%N ->
 source (table F (N.pred k)) j v -> table F k=raw j v ->
 100000<=K j v /\ horizon F k (K j v) /\ K j v<=current F.
Proof.
 intros H L S0 J. pose proof (src_bound _ _ _ S0) as D.
 split.
 - pose proof (coarse_age F (N.pred k) (hist_order H) ltac:(lia)).
   pose proof (space_lb (table F (N.pred k))). pose proof (src_space S0).
   pose proof large_100k. pose proof large_10k. lia.
 - split.
   + eapply beyond;[exact certified_five|exact H|lia|now rewrite J].
   + unfold current. rewrite <-J in D.
     eapply Nat.le_trans;[exact D|eapply ord_le;[exact (hist_order H)|lia]].
Qed.

Lemma through_returns m loss off qs E F u k j v c z :
 correct m loss off -> regular_contract m qs ->
 history u E F -> (upto E<k<=upto F)%N ->
 source (table F (N.pred k)) j v -> table F k=raw j v ->
 focused F k -> ready F (layout m) z c -> coincides F (layout m) z (arrival m) ->
 exists n a d, K j v=loss*n+off /\ a 0=size z /\
   grows_by_returns n a /\ 161<a n /\
   times (executes qs) n c d /\ finished m (a n) d.
Proof.
 intros C R H L S0 J P B A.
 destruct (pivot_data _ _ _ _ _ _ H L S0 J) as (D & Y & G).
 destruct (choose_policy _ _ _ _ _ C (src_level S0) (src_input S0) D)
    as (n & g & T & V).
 pose proof (from_focus _ _ _ _ _ P A Y) as I0.
 unfold weight in I0. rewrite J in I0.
 destruct (finish_many _ _ _ _ _ _ _ _ _ R V I0 B ltac:(rewrite reline_last;exact G))
   as (a & d & W).
 exists n,a,d. split;assumption.
Qed.

Theorem first_round m ps qs :
 correct m 44 106 -> layout m=fold64 ->
 first_contract m ps -> regular_contract m qs -> first_result m ps qs.
Proof.
 intros C L (F & r & H & X & G & U & z & B & A) R.
 pose proof (coincide_size _ _ _ _ A) as W.
 rewrite L in U,W.
 destruct (history_first _ _ H U W) as (j & v & S0 & J & T & I0).
 assert (D:(upto initial_env<3898<=upto F)%N).
 { cbn [initial_env upto]. unfold peak in U. lia. }
 destruct (through_returns _ _ _ _ _ _ _ _ _ _ _ _ C R H D S0 J G B A)
   as (n & a & s & Eq & Z0 & Y & Y0 & E & M).
 exists n,a,r,s. split.
 - eapply growth_first;[exact S0|exact T|exact Eq|now rewrite Z0|exact Y].
 - split;[exact Y0|]. split;[exact X|]. split;assumption.
Qed.

Theorem next_round m m' k loss off ps qs :
 correct m' loss off -> bridge_contract m m' k ps -> regular_contract m' qs ->
 next_result m m' loss off ps qs.
Proof.
 intros C D R low c (w & y & B & M & ->).
 destruct (D _ _ _ B M) as (F & r & H & X & G & U & z & V & A).
 destruct (history_next (layout m') _ _ _ y z H eq_refl
    (proj2 (bd_bound _ _ _ _ B)) U (coincide_size _ _ _ _ A))
     as (j & v & S0 & J & T & I0).
 assert (L:(upto (boundary_env w y (state1 m))<k<=upto F)%N).
 { cbn [boundary_env upto]. unfold peak in U;lia. }
 destruct (through_returns _ _ _ _ _ _ _ _ _ _ _ _ C R H L S0 J G V A)
   as (n & a & s & Eq & Z0 & Y & Y0 & E & H0).
 exists n,a,r,s. split.
 - eapply growth_next;[exact S0|exact T|exact Eq|now rewrite Z0|exact Y].
 - split;[exact Y0|]. split;[exact X|]. split;assumption.
Qed.
Print Assumptions first_round.
Print Assumptions next_round.
