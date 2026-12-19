(** A repeated script uses a fixed set of marked counters. When a
    counter can be overwritten, drop its mark before the first copy.
    The length of the vector remains tracked in all cases. *)
From UBudget Require Export Trace.
From UReturn Require Export Join.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque f evalR fin_fgh Nat.iter omega Nat.pow.

Definition keeps_head o := match o with ov _=>true | _=>false end.
Definition keeps_height o :=
  match o with ov _ | op1 _ => true | _ => false end.
Definition seal p os :=
 if forallb keeps_head os then p
 else if forallb keeps_height os then erase p else neither.
Lemma seal_down p os s c :
 tracked p s c -> tracked (seal p os) s c.
Proof.
 intros T. unfold seal. destruct (forallb _ _);[assumption|].
 destruct (forallb _ _);[apply forget_head|apply ignore with (p:=p)];assumption.
Qed.

Lemma steady p os : after (seal p os) os = seal p os.
Proof.
 assert (A:forall o, In o os -> tint o (seal p os)=seal p os).
 { intros o I. unfold seal. destruct (forallb keeps_head os) eqn:H.
   - rewrite forallb_forall in H. specialize (H o I).
     destruct o;try discriminate;reflexivity.
   - destruct (forallb keeps_height os) eqn:K.
     + rewrite forallb_forall in K. specialize (K o I).
       destruct o;try discriminate;reflexivity.
     + destruct o;reflexivity. }
 revert A. generalize (seal p os).
 induction os as [|o os IH];intros m B;[reflexivity|].
 change (after (tint o m) os=m).
 rewrite B by (left;reflexivity). apply IH. intros x I. apply B. now right.
Qed.

Lemma fixed_bound os q c d p s J x :
 after p os=p -> 4<=s -> s+4*(q*length os)<=J -> 100<=x ->
 tracked p s c -> whole x c -> times (follows os) q c d -> forallb cost os=true ->
 tracked p (s+4*(q*length os)) d /\
 whole (Nat.iter (q*length os) (fin_fgh (stepF J)) x) d.
Proof.
 intros A S0 L X T W E F. revert s x S0 L X T W.
 induction E as [c|q c b d D E IH];intros s x S0 L X T W.
 - change (tracked p (s+0) c /\ whole x c). rewrite Nat.add_0_r;auto.
 - rewrite (Nat.mul_succ_l q (length os)) in L |- *.
   destruct (follow_bound os c b p s J x S0 ltac:(lia) X T W D F) as [V U].
   rewrite A in V.
   pose proof (up_f (stepF J) (length os) x ltac:(lia)) as M.
   destruct (IH (s+4*length os) (Nat.iter (length os) (fin_fgh (stepF J)) x) ltac:(lia) ltac:(lia) ltac:(lia) V U) as [R Z].
   split.
   + eapply track_up;[|exact R]. lia.
   + rewrite Nat.iter_add. exact Z.
Qed.
Lemma repeat_bound os q c d p s J x :
 4<=s -> s+4*(q*length os)<=J -> 100<=x ->
 tracked p s c -> whole x c -> times (follows os) q c d -> forallb cost os=true ->
 tracked (seal p os) (s+4*(q*length os)) d /\
 whole (Nat.iter (q*length os) (fin_fgh (stepF J)) x) d.
Proof.
 intros S0 L X T W E F.
 eapply fixed_bound;[apply steady|exact S0|exact L|exact X|apply seal_down,T|exact W|exact E|exact F].
Qed.
Print Assumptions repeat_bound.
