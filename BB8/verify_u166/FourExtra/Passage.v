(** From the certified symbolic route to the W211 segment used by
    Four.Finish. Success on A0 in the reflected machine takes two steps
    and requires zero on the adjoining cell. *)
From Four Require Export Growth4 Terminal Finish.
From Return Require Export Join Transcript.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque Nat.iter diagonal.

Lemma shared_core q b w d p :
  Seven.GMachine.gm (q,b)=Some (w,d,p) ->
  FourTM.GMachine.gm (q,b)=Some (w,d,p).
Proof. destruct q,b; intros H;try discriminate;exact H. Qed.

Lemma core_step c d :
  c -[Seven.GMachine.gm]-> d -> c -[FourTM.GMachine.gm]-> d.
Proof.
  intros H. destruct H as [q p x w l r J|q p x w l r J].
  - apply @step_left. apply shared_core,J.
  - apply @step_right. apply shared_core,J.
Qed.

Lemma gate_step c d : procedure mode211 c d -> c -[FourTM.GMachine.gm]->> 2 / d.
Proof.
  intros H. inversion H;subst.
  eapply multistep_S; [apply @step_left;reflexivity|].
  eapply multistep_S; [apply @step_left;reflexivity|constructor].
Qed.

Theorem run211 k c d : route mode211 k c d ->
  exists n, named c -[parse table211]->> n / named d.
Proof.
  intros H. cut (exists n, c -[FourTM.GMachine.gm]->> n / d).
  { intros [n X]. exists n. apply transferR,X. }
  induction H as [a|a b e m J _ [n IH]|a b e m J _ [n IH]].
  - exists 0. constructor.
  - exists (S n). eapply multistep_S;[exact (core_step _ _ J)|exact IH].
  - exists (2+n). exact (multistep_trans _ _ _ _ _ _ (gate_step _ _ J) IH).
Qed.

Record programs := Programs {
  entry_ops : list plan;
  fold55 : list plan;
  fold46 : list plan;
  fold95 : list plan;
  pass1 : list plan;
  pass2 : list plan;
  pass3 : list plan;
  pass4 : list plan
}.
Definition initial := Reg (State commonA false commonV) [].

Definition arithmetic (ps:programs) : Prop :=
  exists (n m j l:nat) (a b c d:nat->nat)
         (r0 r1 r2 r3 r4 r5 r6 r7 r8:registers),
    witness 272 41 117 n a /\
    161<a n /\ restart 40 70 (a n) m b /\
    161<b m /\ restart 40 110 (b m) j c /\
    161<c j /\ restart 82 322 (c j) l d /\
    d l<remH (counters r8) /\ flag (counters r8)=true /\
    executes (entry_ops ps) initial r0 /\
    times (executes (fold55 ps)) n r0 r1 /\
    executes (pass1 ps) r1 r2 /\
    times (executes (fold46 ps)) m r2 r3 /\
    executes (pass2 ps) r3 r4 /\
    times (executes (fold46 ps)) j r4 r5 /\
    executes (pass3 ps) r5 r6 /\
    times (executes (fold95 ps)) l r6 r7 /\
    executes (pass4 ps) r7 r8.

Definition tape_checks (ps:programs) : Prop :=
  exists p q r s t,
    view p []=commonLeft /\
    (forall ns, exists x, view t ns=exit211 x) /\
    checked mode211 36 p (entry_ops ps) q /\
    checked mode211 4 q (fold55 ps) q /\
    checked mode211 39 q (pass1 ps) r /\
    checked mode211 2 r (fold46 ps) r /\
    checked mode211 34 r (pass2 ps) r /\
    checked mode211 11 r (pass3 ps) s /\
    checked mode211 1 s (fold95 ps) s /\
    checked mode211 55 s (pass4 ps) t.

Lemma initial_ok : register_ok initial.
Proof. exact (proj1 common_path). Qed.

(** The number of successful probes is also the number of H0 visits.
    The four ordinary programs contribute 4, 2, 2, 1 per return,
    and the opening and four exceptional programs add 175. *)
Definition counted : Prop :=
 exists (n m j l:nat) (a b c d:nat->nat) (x h:nat) (v:list nat),
    witness 272 41 117 n a /\
    161<a n /\ restart 40 70 (a n) m b /\
    161<b m /\ restart 40 110 (b m) j c /\
    161<c j /\ restart 82 322 (c j) l d /\
    d l<h /\ valid v /\
    route mode211 (4*n+2*m+2*j+l+175) checkpoint211
      (DD (pl blank (exit211 x)) h true v).

Theorem arithmetic_route : forall ps,
    tape_checks ps -> arithmetic ps -> counted.
Proof.
  intros ps (p & q & r & s & t & IN & OUT & H0 & H1 & H2 & H3 & H4 & H6 & H7 & H8)
    (n & m & j & l & a & b & c & d &
     r0 & r1 & r2 & r3 & r4 & r5 & r6 & r7 & r8 &
     W0 & A0 & R1 & B0 & R2 & C0 & R3 & Low & Flag &
     E0 & E1 & E2 & E3 & E4 & E5 & E6 & E7 & E8).
  destruct (checked_run _ _ _ _ _ _ _ H0 E0 initial_ok) as [V0 T0].
  destruct (checked_many _ _ _ _ _ _ _ H1 E1 V0) as [V1 T1].
  destruct (checked_run _ _ _ _ _ _ _ H2 E2 V1) as [V2 T2].
  destruct (checked_many _ _ _ _ _ _ _ H3 E3 V2) as [V3 T3].
  destruct (checked_run _ _ _ _ _ _ _ H4 E4 V3) as [V4 T4].
  destruct (checked_many _ _ _ _ _ _ _ H3 E5 V4) as [V5 T5].
  destruct (checked_run _ _ _ _ _ _ _ H6 E6 V5) as [V6 T6].
  destruct (checked_many _ _ _ _ _ _ _ H7 E7 V6) as [V7 T7].
  destruct (checked_run _ _ _ _ _ _ _ H8 E8 V7) as [V8 T8].
  destruct (OUT (amounts r8)) as [x LAST].
  assert (Z0 : route mode211
    (36+(n*4+(39+(m*2+(34+(j*2+(11+(l*1+55))))))))
    (instantiate p initial) (instantiate t r8)).
  { do 8 (eapply rt_cat;[eassumption|]). exact T8. }
  assert (S0' : instantiate p initial=checkpoint211).
  { unfold instantiate,initial. cbn [amounts counters]. rewrite IN. reflexivity. }
  rewrite S0' in Z0. unfold instantiate,dd in Z0. rewrite LAST,Flag in Z0.
  exists n,m,j,l. exists a,b,c,d.
  exists x,(remH (counters r8)),(vec (counters r8)).
  do 8 (split;[assumption|]). split;[exact V8|].
  replace (4*n+2*m+2*j+l+175) with
    (36+(n*4+(39+(m*2+(34+(j*2+(11+(l*1+55)))))))) by lia. exact Z0.
Qed.

Theorem arithmetic_middle : forall ps,
    tape_checks ps -> arithmetic ps -> Four.Finish.middle.
Proof.
  intros ps W X.
  destruct (arithmetic_route _ W X) as
    (n & m & j & l & a & b & c & d & x & h & v &
     W0 & A0 & R1 & B0 & R2 & C0 & R3 & Low & V & H).
  destruct (run211 _ _ _ H) as [u U].
  exists n,m,j,l. exists a,b,c,d. exists u,x,h,v.
  do 8 (split;[assumption|]). split;assumption.
Qed.
Print Assumptions arithmetic_middle.
