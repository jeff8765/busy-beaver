(** Restore the true interval for a marker whose leading coefficients
    cancel. The pullback through the actual plans is checked separately
    from the forward execution. All the assumptions about the first
    and last markers are checked by the two components of the patch. *)
From PairRepair Require Export Paint.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque Nat.iter f big pulse Nat.pow evalR factorM Q0.

Section Fix.
Variable fixup : patch.
Definition finish_box (s:box) (u:schedule) (b:bank) (p:plan) : option bank :=
  let ts:=fields b in let a:=slots b in
  match recur p with
  | None=>None
  | Some r=>
    match quotient (exact_count (heightC a)::ts) r with
    | None=>None
    | Some q=>
      match copies dormant u (rank b) a r q (script p),
          adjust_all (rest (Some (which r))) r q ts (shifts r) with
      | Some (k,t), Some vs=>
        match Amounts.align (joins p) vs with
        | Some ws=>
          match repaint (target fixup) (div_box (factor fixup) s) ws with
          | Some ys=>if reversible (joins p) && ample ys then Some (Bank k t ys) else None
          | None=>None
          end
        | None=>None
        end
      | _,_=>None
      end
    end
  end.

Lemma finish_box_ok u E b c p a s l :
  raw_class -> realizes E b c ->
  covers (upto E) (table E) s (apply_form l (amounts c)) ->
  undo_step p (dst fixup)=Some l ->
  finish_box s u b p=Some a ->
  exists F d, progress dormant u E F /\ applied p c d /\ realizes F a d.
Proof.
  destruct b as [n t ts],c as [k xs]. intros M (A & B & S0 & D & L) H0 U0.
  unfold finish_box. cbn [rank slots fields counters amounts] in *. subst n.
  destruct (recur p) as [r|] eqn:C; [|discriminate].
  destruct (quotient _ _) as [q|] eqn:Q; [|discriminate].
  destruct (copies _ _ _ _ _ _ _) as [[j v]|] eqn:J;[|discriminate].
  destruct (adjust_all _ _ _ _ _) as [vs|] eqn:K;[|discriminate].
  destruct (Amounts.align _ _) as [ws|] eqn:Y;[|discriminate].
  destruct (repaint _ _ _) as [zs|] eqn:W;[|discriminate].
  destruct (reversible _ && ample _) eqn:G;[|discriminate]. intros H.
  inversion H;subst a. apply andb_true_iff in G as [G1 G2].
  assert (D0:tally E (exact_count (heightC t)::ts) (Z.of_nat (remH k)::xs)).
  { constructor;[exact (proj1 S0)|exact D]. }
  destruct (quotient_ok _ _ _ _ _ A D0 Q) as (e & T & N0 & R).
  destruct (adjust_all_ok E _ r e q ts xs _ vs A D (fixed_rest _ _ _ _ _ R) T K)
     as (ys & V & W0).
  destruct (align_ok _ _ _ _ _ A V Y) as (us & Y0 & Y1).
  rewrite (undo_many_ok _ _ _ _ _ _ _ _ C W0 Y1 U0),(valid_end fixup) in H0.
  pose proof (repaint_ok _ _ _ _ _ _ Y0 (div_ok _ _ _ (factor fixup) _ (valid_factor fixup) H0) W) as L0.
  pose proof (ample_ok _ _ _ A L0 G2) as L1.
  destruct (copies_ok _ _ _ _ _ _ _ _ _ _ _ _ M A S0 T ltac:(lia) R J)
     as (F & d & P & F0 & Z0 & S1).
  exists F,(Reg d us). split;[exact P|]. split.
  - exact (applied_many _ _ _ _ _ _ _ _ C Z0 W0 Y1 L (reverse_safe _ _ _ Y1 G1 L1) L1).
  - unfold realizes. cbn [rank slots fields counters amounts].
    split;[exact (prog_health P)|]. split;[exact F0|]. split;[exact S1|].
    split; [exact (tally_later _ _ _ _ (prog_later P) L0)|exact L1].
Qed.

Definition start_test f :=
  if list_eq_dec Z.eq_dec (fst f) (fst (src fixup))
  then Z.eqb (snd f) (snd (src fixup)) else false.
Lemma start_test_ok f : start_test f=true -> f=(src fixup).
Proof.
  unfold start_test. destruct f as [cs c]. cbn [fst snd].
  destruct (list_eq_dec _ _ _) as [G|]; [|discriminate].
  intro H. apply Z.eqb_eq in H. subst cs c. destruct (src fixup);reflexivity.
Qed.

Definition bridge_patch u b ps p :=
  match estimator fixup (fields b),undo_step p (dst fixup) with
  | Some s,Some l=>
    match pullback ps l,replay dormant u b ps with
    | Some f,Some a=>if start_test f then finish_box s u a p else None
    | _,_=>None
    end
  | _,_=>None
  end.
Theorem bridge_patch_ok u b ps p t :
  bridge_patch u b ps p=Some t -> passage dormant u b (ps++[p]) t.
Proof.
  unfold bridge_patch.
  destruct (estimator fixup _) as [s|] eqn:A;[|discriminate].
  destruct (undo_step _ _) as [l|] eqn:B;[|discriminate].
  destruct (pullback _ _) as [v|] eqn:C;[|discriminate].
  destruct (replay _ _ _ _) as [a|] eqn:D;[|discriminate].
  destruct (start_test v) eqn:J;[|discriminate]. apply start_test_ok in J. subst v.
  intros H E c M R.
  destruct (replay_ok _ _ _ _ _ D E c M R) as (F & d & P & U & V).
  pose proof (valid_begin fixup _ _ _ _ (proj1 R) (proj1 (proj2 (proj2 (proj2 R)))) A) as X.
  rewrite (pullback_ok _ _ _ _ _ U C) in X.
  pose proof (cover_later _ _ _ _ _ _ (ex_table (prog_later P)) X) as Y.
  destruct (finish_box_ok _ _ _ _ _ _ _ _ M V Y B H) as (G & e & L & W & T).
  exists G,e. split; [eapply prog_trans;eauto|]. split;[|exact T].
  eapply executes_cat;[exact U|]. eapply ex_cons;[exact W|constructor].
Qed.

Definition restore_at k n u b ps :=
  match replay dormant u b (firstn k ps),skipn n (skipn k ps) with
  | Some a,[p]=>bridge_patch u a (firstn n (skipn k ps)) p
  | _,_=>None
  end.
Theorem restore_at_ok k n u b ps t :
  restore_at k n u b ps=Some t -> passage dormant u b ps t.
Proof.
  unfold restore_at.
  destruct (replay _ _ _ _) as [a|] eqn:H;[|discriminate].
  destruct (skipn n _) as [|p [|q r]] eqn:J;try discriminate.
  intro K. rewrite <- (firstn_skipn k ps).
  eapply passage_join;[apply replay_ok,H|].
  rewrite <- (firstn_skipn n (skipn k ps)),J. apply bridge_patch_ok,K.
Qed.

End Fix.
Definition repair_at := restore_at w208_patch.
Theorem repair_at_ok k n u b ps t :
  repair_at k n u b ps=Some t -> passage dormant u b ps t.
Proof. apply restore_at_ok. Qed.
Definition repair := repair_at 5499 92.
Theorem repair_ok u b ps t :
  repair u b ps=Some t -> passage dormant u b ps t.
Proof. apply repair_at_ok. Qed.
Print Assumptions repair_ok.

Definition exit_at := restore_at u166_patch.
Theorem exit_at_ok k n u b ps t :
  exit_at k n u b ps=Some t -> passage dormant u b ps t.
Proof. apply restore_at_ok. Qed.
Definition repair_exit := exit_at 21157 27.
Theorem repair_exit_ok u b ps t :
  repair_exit u b ps=Some t -> passage dormant u b ps t.
Proof. apply exit_at_ok. Qed.
Print Assumptions repair_exit_ok.
