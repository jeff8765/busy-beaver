(** One entry, two recurring programs and five switches.
    The tape certificates check all probe counts and all joins. *)
From PairFive Require Export Finish.
From PairReturn Require Export Join Transcript.
From PairFour Require Import Growth4.
From PairReturn Require Import Growth.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque Nat.iter diagonal.

Record programs := Programs {
  entry_ops : list plan;
  run64 : list plan;
  run75 : list plan;
  pass1 : list plan;
  pass2 : list plan;
  pass3 : list plan;
  pass4 : list plan;
  pass5 : list plan
}.
Definition initial := Reg (State commonA false commonV) [].

Definition arithmetic (ps:programs) : Prop :=
  exists (n m j l u:nat) (a b c d e:nat->nat)
         (r0 r1 r2 r3 r4 r5 r6 r7 r8 r9 r10:registers),
    witness 537 44 106 n a /\
    161<a n /\ restart 67 159 (a n) m b /\
    161<b m /\ restart 44 238 (b m) j c /\
    161<c j /\ restart 44 106 (c j) l d /\
    161<d l /\ restart 67 159 (d l) u e /\
    e u<remH (counters r10) /\
    executes (entry_ops ps) initial r0 /\
    times (executes (run64 ps)) n r0 r1 /\
    executes (pass1 ps) r1 r2 /\
    times (executes (run75 ps)) m r2 r3 /\
    executes (pass2 ps) r3 r4 /\
    times (executes (run64 ps)) j r4 r5 /\
    executes (pass3 ps) r5 r6 /\
    times (executes (run64 ps)) l r6 r7 /\
    executes (pass4 ps) r7 r8 /\
    times (executes (run75 ps)) u r8 r9 /\
    executes (pass5 ps) r9 r10.

Definition tape_checks (ps:programs) : Prop :=
  exists p q r t,
    view p [] = commonLeft /\
    (forall ns, exists powers, view t ns = last_word powers) /\
    checked mode978 40 p (entry_ops ps) q /\
    checked mode978 2 q (run64 ps) q /\
    checked mode978 4 q (pass1 ps) r /\
    checked mode978 1 r (run75 ps) r /\
    checked mode978 23 r (pass2 ps) q /\
    checked mode978 8 q (pass3 ps) q /\
    checked mode978 54 q (pass4 ps) r /\
    checked mode978 39 r (pass5 ps) t.

Lemma initial_ok : register_ok initial.
Proof. exact (proj1 common_path). Qed.

Theorem arithmetic_middle : forall ps,
    tape_checks ps -> arithmetic ps -> middle.
Proof.
  intros ps (p & q & r & t & IN & OUT & H0 & H1 & H2 & H3 & H4 & H6 & H8 & H10)
    (n & m & j & l & u & a & b & c & d & e &
     r0 & r1 & r2 & r3 & r4 & r5 & r6 & r7 & r8 & r9 & r10 &
     W0 & A0 & R1 & B0 & R2 & C0 & R3 & D0 & R4 & Low &
     E0 & E1 & E2 & E3 & E4 & E5 & E6 & E7 & E8 & E9 & E10).
  destruct (checked_run _ _ _ _ _ _ _ H0 E0 initial_ok) as [V0 T0].
  destruct (checked_many _ _ _ _ _ _ _ H1 E1 V0) as [V1 T1].
  destruct (checked_run _ _ _ _ _ _ _ H2 E2 V1) as [V2 T2].
  destruct (checked_many _ _ _ _ _ _ _ H3 E3 V2) as [V3 T3].
  destruct (checked_run _ _ _ _ _ _ _ H4 E4 V3) as [V4 T4].
  destruct (checked_many _ _ _ _ _ _ _ H1 E5 V4) as [V5 T5].
  destruct (checked_run _ _ _ _ _ _ _ H6 E6 V5) as [V6 T6].
  destruct (checked_many _ _ _ _ _ _ _ H1 E7 V6) as [V7 T7].
  destruct (checked_run _ _ _ _ _ _ _ H8 E8 V7) as [V8 T8].
  destruct (checked_many _ _ _ _ _ _ _ H3 E9 V8) as [V9 T9].
  destruct (checked_run _ _ _ _ _ _ _ H10 E10 V9) as [V10 T10].
  destruct (OUT (amounts r10)) as [v LAST].
  exists n. exists m. exists j. exists l. exists u. exists a. exists b.
  exists c. exists d. exists e. exists v. exists (remH (counters r10)).
  exists (flag (counters r10)). exists (vec (counters r10)).
  do 11 (split; [assumption|]).
  assert (S0' : instantiate p initial = checkpoint).
  { unfold instantiate,initial. cbn [amounts counters]. rewrite IN. reflexivity. }
  rewrite <- S0',<-LAST.
  replace (tests n m j l u) with
    (40+(n*2+(4+(m*1+(23+(j*2+(8+(l*2+(54+(u*1+39)))))))))) by (unfold tests;lia).
  do 10 (eapply rt_cat; [eassumption|]). exact T10.
Qed.

(** The hints place 15 explicit copies around each marker. The terminal
    turn uses six. Add the nine remaining copies to the opaque power. *)
Fixpoint add_nine (w:list token) : list token :=
  match w with
  | [] => []
  | bit b::t => bit b::add_nine t
  | mark k i::t => map bit (rep (unitBits k) 9) ++ mark k i::add_nine t
  end.
Lemma add_nine_ok : forall v w,
    render v (add_nine w) = render (fun i=>9+v i) w.
Proof.
  intros v w. induction w as [|[b|k i] w IH].
  - reflexivity.
  - cbn [render add_nine]. rewrite IH. reflexivity.
  - cbn [add_nine]. rewrite w_render_cat,w_render_literal.
    cbn [render expand]. rewrite IH,w_rep_add,app_assoc. reflexivity.
Qed.

Lemma final_link : forall t,
    sameWord (packWord t) (packWord (add_nine final_tokens))=true ->
    forall ns, exists powers, view t ns = last_word powers.
Proof.
  intros t H ns. apply sameWord_ok in H.
  exists (fun i=>9+Z.to_nat (nth i ns 0%Z)).
  unfold view,last_word. rewrite <-add_nine_ok.
  rewrite <- (packWord_ok _ t), H, packWord_ok. reflexivity.
Qed.
