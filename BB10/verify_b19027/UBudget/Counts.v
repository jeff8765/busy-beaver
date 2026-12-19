(** Bound repetition counts using the actual shrinking coordinate.
    If the left word supplies no decreasing counter, the script must
    strictly decrease a marked height. *)
From UBudget Require Export Repeat.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque f evalR fin_fgh Nat.iter omega Nat.pow.

Definition light s := Forall (fun z:Z=>(z<=Z.of_nat s)%Z).
Definition negative ds := existsb (fun z=>Z.ltb z 0) ds.
Lemma light_up s t xs : s<=t -> light s xs -> light t xs.
Proof.
 intros H A. induction A;constructor; [lia|assumption].
Qed.

Lemma field_count q ds xs ys s :
 adjusted q ds xs ys -> negative ds=true -> light s xs -> safe ys -> q<=s.
Proof.
 intro D. induction D as [|d ds a b x K IH];[discriminate|].
 unfold negative in *. cbn [existsb]. rewrite orb_true_iff,Z.ltb_lt.
 intros [H|H] E F; inversion E;inversion F;subst.
 - apply Nat2Z.inj_le. nia.
 - exact (IH H ltac:(assumption) ltac:(assumption)).
Qed.

Definition mild o := match o with
 | ov x=>x<=?2 | op1 x=>x<=?1 | _=>false end.
Definition falls o := match o with
 | ov x=>x<?2 | op1 x=>x<?1 | _=>false end.
Definition descends os := forallb mild os && existsb falls os.
Lemma step_height o c d : pulse_step o c d -> mild o=true ->
  remH d<=remH c /\ (falls o=true -> remH d<remH c).
Proof.
 intros H. destruct H;cbn [mild falls remH];try discriminate.
 - rewrite Nat.leb_le,Nat.ltb_lt.
   match goal with A:Nat.even _=true |- _ => apply Nat.even_spec in A;destruct A end.
   lia.
 - rewrite Nat.leb_le,Nat.ltb_lt.
   match goal with A:Nat.odd _=true |- _ => apply Nat.odd_spec in A;destruct A end.
   lia.
Qed.
Lemma script_height os c d : follows os c d -> forallb mild os=true ->
 remH d<=remH c /\ (existsb falls os=true -> remH d<remH c).
Proof.
 intro H. induction H as [c|o os c b d T V IH].
 - cbn [existsb]. split;[lia|discriminate].
 - cbn [forallb existsb]. rewrite andb_true_iff,orb_true_iff.
   intros [A B]. destruct (step_height _ _ _ T A) as [C D].
   destruct (IH B) as [E F]. split;[lia|intros [L|L];[specialize (D L)|specialize (F L)];lia].
Qed.
Lemma height_count os q c d : times (follows os) q c d -> descends os=true ->
 q+remH d<=remH c.
Proof.
 intros H. unfold descends. rewrite andb_true_iff. intros [M S0].
 induction H as [|q c b d E X IH];[lia|].
 pose proof (proj2 (script_height _ _ _ E M) S0). lia.
Qed.
Definition allowed p os r := negative (shifts r) ||
 (heightOK p && descends os).
Lemma count_ok p s r os q xs ys c d :
 allowed p os r=true -> tracked p s c -> light s xs -> safe ys ->
 times (follows os) q c d -> adjusted q (shifts r) xs ys -> q<=s.
Proof.
 unfold allowed. rewrite orb_true_iff,andb_true_iff.
 intros [H|[M H]] (A & B & C) L S0 T D.
 - exact (field_count _ _ _ _ _ D H L S0).
 - specialize (B M). pose proof (height_count _ _ _ _ T H). lia.
Qed.
Print Assumptions count_ok.
