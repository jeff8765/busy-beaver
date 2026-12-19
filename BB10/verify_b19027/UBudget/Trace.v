(** At most one earlier vector entry need be retained for the estimate.
    A marked height or head is still on the smaller of the two scales. *)
From UBudget Require Export Funds.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque f evalR fin_fgh Nat.iter omega Nat.pow.

Record marks := Paint { heightOK:bool; headOK:bool }.
Definition both := Paint true true.
Definition neither := Paint false false.
Definition erase p := Paint (heightOK p) false.
Definition tint o p :=
  match o with
  | ov _=>p
  | op1 _=>erase p
  | _=>Paint (headOK p) false
  end.
Definition cost o := match o with ov x | op1 x => x <=? 3 | _=>true end.
Definition tracked p s c :=
  length (vec c)<=s /\
  (heightOK p=true -> remH c<=s) /\
  (headOK p=true -> hd 4 (vec c)<=s).
Definition whole x c := remH c<=x /\ below x (vec c).
Definition both_cap s c := tracked both s c /\ whole s c.

Lemma track_up p s t c : s<=t -> tracked p s c -> tracked p t c.
Proof. intros H (A & B & C). split;[lia|]. split;intro K.
 - specialize (B K). lia.
 - specialize (C K). lia.
Qed.
Lemma whole_up x y c : x<=y -> whole x c -> whole y c.
Proof.
  intros L [A B]. split;[lia|]. exact (below_cut _ _ _ L B).
Qed.
Lemma track_recover p s x c : s<=x -> 4<=x -> tracked p s c -> whole x c ->
  tracked both x c.
Proof.
  intros L X (A & _ & _) (B & C). split;[lia|]. split;[auto|].
  intros _. exact (below_hd4 x _ X C).
Qed.
Lemma ignore p s c : tracked p s c -> tracked neither s c.
Proof. intros [A _]. split;[assumption|]. split;discriminate. Qed.
Lemma forget_head p s c : tracked p s c -> tracked (erase p) s c.
Proof. intros (A & B & _). split;[exact A|]. split;[exact B|discriminate]. Qed.
Lemma pad_hd v : hd 4 (v++[4])=hd 4 v.
Proof. destruct v; reflexivity. Qed.
Lemma pad_below x v : 4<=x -> below x v -> below x (v++[4]).
Proof.
  intros X V. apply Forall_app. split;[exact V|]. constructor;[exact X|constructor].
Qed.
Lemma len_it d n v : length v=d+1 -> length (Nat.iter n (f d) v)=d+1.
Proof. intro H. induction n;[exact H|rewrite its;apply f_length]. Qed.

Lemma track_one o c d p s :
  4<=s -> tracked p s c -> pulse_step o c d -> cost o=true ->
  tracked (tint o p) (s+4) d.
Proof.
  intros S0 (A & B & C) V. destruct V; unfold tracked;
  cbn [cost remH vec length hd tint erase headOK heightOK] in *.
  - intros _. split;[lia|]. split;[intro First;specialize (C First);lia|discriminate].
  - rewrite Nat.leb_le. intro D. split.
    + destruct z;[rewrite length_app;cbn [length]|];lia.
    + split.
      * intro H1. specialize (B H1). lia.
      * intro H1. specialize (C H1). destruct z;[rewrite pad_hd|];lia.
  - rewrite Nat.leb_le. intro D. split.
    + rewrite f_length. unfold vlevel. lia.
    + split;[intro H1;specialize (B H1);lia|discriminate].
  - intros _. split.
    + rewrite len_it;[lia|rewrite length_app;reflexivity].
    + split;[intro H1;specialize (C H1);lia|discriminate].
Qed.

Lemma whole_one o c d p s J x :
  tracked p s c -> s<=J -> 100<=x -> whole x c ->
  pulse_step o c d -> cost o=true -> whole (fin_fgh (stepF J) x) d.
Proof.
  intros (A & _ & _) L X (H & V) E.
  pose proof (many_times (stepF J) x ltac:(unfold stepF;lia) ltac:(lia)) as G.
  destruct E;unfold whole;cbn [cost vec remH length] in *.
  - intros _. inversion V; subst. split;[lia|]. eapply below_cut;[|eassumption]. lia.
  - rewrite Nat.leb_le. intro D. split;[lia|].
    destruct z; eapply (below_cut x);try lia;[apply pad_below;[lia|exact V]|exact V].
  - rewrite Nat.leb_le. intro D. split;[lia|].
    exact (run_level J (vlevel false v) 1 v x
      ltac:(unfold vlevel;lia) X ltac:(lia) V).
  - intros _. inversion V; subst. split;[lia|].
    apply run_level;[lia|assumption|lia|apply pad_below;[lia|assumption]].
Qed.

Definition after (p:marks) (os:list op) :=
  fold_left (fun a o=>tint o a) os p.
Lemma follow_bound os c d p s J x :
  4<=s -> s+4*length os<=J -> 100<=x ->
  tracked p s c -> whole x c -> follows os c d -> forallb cost os=true ->
  tracked (after p os) (s+4*length os) d /\
  whole (Nat.iter (length os) (fin_fgh (stepF J)) x) d.
Proof.
  intros S0 L X T W E. revert p s x S0 L X T W.
  induction E as [c|o os c e d V E IH];intros p s x S0 L X T W.
  - intros _. change (tracked p (s+0) c /\ whole x c).
    rewrite Nat.add_0_r;auto.
  - cbn [length forallb] in L |- *. rewrite andb_true_iff. intros [A B].
    pose proof (track_one _ _ _ _ _ S0 T V A) as U.
    pose proof (whole_one _ _ _ _ _ J _ T ltac:(lia) X W V A) as Q.
    pose proof (grow_f (stepF J) x ltac:(lia)).
    destruct (IH (tint o p) (s+4) (fin_fgh (stepF J) x) ltac:(lia) ltac:(lia) ltac:(lia) U Q B) as [R Z].
    split.
    + eapply track_up;[|exact R]. lia.
    + rewrite itr. exact Z.
Qed.
Print Assumptions follow_bound.
