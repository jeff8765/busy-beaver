(** The price of a single plan. One finite-level step pays for
    all copies of its body. Keep a separate estimate on the vector
    length and the marked counters, which control future repetitions. *)
From UBudget Require Export Shifts.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque f evalR fin_fgh Nat.iter omega Nat.pow.

Definition fits_plan p a :=
  smallN (length (script a)) && forallb cost (script a) &&
  forallb small_glue (joins a) &&
  match recur a with
  | None=>true
  | Some r=>forallb smallZ (shifts r) && allowed p (script a) r
  end.
Definition mark_plan p a :=
  match recur a with
  | None=>after p (script a)
  | Some _=>seal p (script a)
  end.
Definition limited p s x c :=
  tracked p s (counters c) /\ whole x (counters c) /\ light s (amounts c).
Lemma plan_budget p s J x a c d :
 batchBound<=s -> fin_fgh 2 s<=J -> J<=x ->
 fits_plan p a=true -> limited p s x c -> applied a c d ->
 limited (mark_plan p a) (fin_fgh 2 s) (fin_fgh (planF J) x) d.
Proof.
 intros S0 J0 X F L H.
 unfold fits_plan in F. rewrite !andb_true_iff in F.
 destruct F as [[[C A] B] R]. apply smallN_ok in C.
 pose proof batchMin as BM. pose proof (grow_f 2 s ltac:(lia)) as GROW.
 destruct H as [c d xs ys R0 E D G M|r q c d xs ys us R0 E D K G M T];
   unfold mark_plan;rewrite R0 in R |- *;
   unfold limited in *;cbn [counters amounts] in L |- *;
   destruct L as [U [V W]].
 - destruct (room_one _ _ S0 C) as [H1 H2].
   destruct (follow_bound (script a) c d p s J x ltac:(lia) ltac:(lia) ltac:(lia) U V E A)
       as [OO P].
   split;[eapply track_up;[exact H1|exact OO]|]. split.
   + exact (whole_up _ _ _ (pay_all (stepF J) (length (script a)) x ltac:(lia) ltac:(lia)) P).
   + eapply light_up;[|exact (aligned_light _ _ _ _ D B W)].
     pose proof (square_budget s ltac:(lia)). nia.
 - rewrite andb_true_iff in R. destruct R as [F R].
   pose proof (count_ok p s r _ _ _ _ _ _ R U W M E D) as Q.
   destruct (room_many _ _ _ S0 C Q) as [H1 [H2 H3]].
   destruct (repeat_bound (script a) q c d p s J x ltac:(lia) ltac:(lia) ltac:(lia) U V E A)
       as [OO P].
   split;[eapply track_up;[exact H1|exact OO]|]. split.
   + exact (whole_up _ _ _ (pay_all (stepF J) (q*length (script a)) x ltac:(lia) ltac:(lia)) P).
   + exact (light_up _ _ _ H3
      (aligned_light _ _ _ _ K B (adjusted_light _ _ _ _ _ D F W))).
Qed.
Print Assumptions plan_budget.
