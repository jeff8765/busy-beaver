(** Direct scripts are split before a pop, so one scan suffices for
    each interval in which the exposed power does not change. *)
From PairRound Require Export Pop.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition straight_op o :=
 match o with ov _ | op1 _=>true | _=>false end.
Fixpoint direct m u n s b p : option (N*store) :=
 match p with
 | []=>option_map (pair n) (straight (rev b) s)
 | o::ps=>
   if straight_op o then direct m u n s (o::b) ps else
   match straight (rev b) s with
   | Some t=>match pop m u n t o with
             | Some t'=>direct m u (N.succ n) t' [] ps
             | None=>None end
   | None=>None end
 end.
Lemma direct_ok m u p E s r b n t :
 raw_class -> healthy E -> sound E s r -> direct m u (upto E) s b p=Some (n,t) ->
 exists F d, progress m u E F /\ upto F=n /\ follows (rev b++p) r d /\ sound F t d.
Proof.
 revert E s r b. induction p as [|o p IH];intros E s r b M A B; cbn [direct].
 - destruct (straight (rev b) s) as [z|] eqn:D;[|discriminate].
   intros X;inversion X;subst z n. rewrite app_nil_r.
   destruct (straight_ok _ _ _ _ _ A B D) as (d & U & V).
   exists E,d. split;[apply prog_refl,A|auto].
 - destruct (straight_op o) eqn:O.
   + intro X. specialize (IH _ _ _ (o::b) M A B X).
     cbn [rev] in IH. rewrite <-app_assoc in IH. exact IH.
   + destruct (straight (rev b) s) as [z|] eqn:D;[|discriminate].
     destruct (pop m u (upto E) z o) as [y|] eqn:J;[|discriminate].
     destruct (straight_ok _ _ _ _ _ A B D) as (d & U & V).
     destruct (pop_ok _ _ _ _ _ _ _ M A V J) as (F & d' & P & Q & T & W).
     rewrite <-Q. intros X. destruct (IH _ _ _ [] M (prog_health P) W X)
       as (G & e & K & L & R & H).
     exists G,e. split;[eapply prog_trans;eauto|]. split;[exact L|].
     split; [eapply follows_cat;[exact U|eapply fol_cons; [exact T|exact R]]|exact H].
Qed.
Print Assumptions direct_ok.
