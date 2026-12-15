(** Reuse the numerical proof for multiple initial tapes. A single
    scalar execution works simultaneously for every successful word
    presentation, including the two that differ by a P block. *)
From G12 Require Export GOtherRoute.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition stable (P0:bits->regs->Prop) :=
  forall i a b r s, strip_step i a b -> pulse_step i r s -> P0 a r -> P0 b s.
Lemma stable_script : forall P0, stable P0 -> forall p a b r s,
    plays p a b -> follows p r s -> P0 a r -> P0 b s.
Proof.
  intros P0 H p a b r s Y. revert r s.
  induction Y as [a|i t a b c R0 U I]; intros r s K J; inversion K; subst.
  - exact J.
  - eapply I; [eassumption|]. eapply H; eassumption.
Qed.
Lemma stable_times : forall P0, stable P0 -> forall p q a b r s,
    times (plays p) q a b -> times (follows p) q r s ->
    P0 a r -> P0 b s.
Proof.
  intros P0 H p q a b r s Y. revert r s.
  induction Y as [a|q a b c R0 U I]; intros r s K J; inversion K; subst.
  - exact J.
  - eapply I; [eassumption|]. eapply stable_script; eassumption.
Qed.

Section Transport.
Context {A0:Type} (E:engine A0) (ok:A0->list Z->regs->Prop) (cert:sound E ok).

Lemma transport_one : forall a x m y n l r,
   ok x l r -> safe (vals l m) -> advance_plan E a x m=Some (y,n) ->
   exists t s, ok y t s /\ safe (vals t n) /\
     forall w w', left_ok w a w'=true -> forall P0, stable P0 ->
       P0 (view w (vals l m)) r -> P0 (view w' (vals t n)) s.
Proof.
  intros a x m y n l r H K J.
  unfold advance_plan in J.
  destruct (recur a) as [d|] eqn:Rec.
  - destruct (loop_count (nvar E x) (headH E x) m d) as [u|] eqn:U;
       [|discriminate].
    destruct (shift_marks u (shifts d) m) as [m2|] eqn:F; [|discriminate].
    destruct (marks_safe (nvar E x) m2) eqn:I; [|discriminate].
    destruct (jump E (script a) u x m2) as [[b v]|] eqn:V; [|discriminate].
    destruct (denoted _ _ cert _ _ _ H) as [D [L _]].
    destruct (loop_count_ok _ _ _ _ _ U _ D L) as [q [Q C]].
    pose proof (marks_safe_ok _ _ _ I D L) as T.
    pose proof (shift_marks_ok _ _ _ _ F _ q C) as Sh.
    destruct (jump_ok _ _ cert _ _ _ _ _ _ _ _ _ H Q C V)
      as [t [s [B [M Z0]]]].
    destruct (close_marks_ok E ok cert _ _ _ _ _ _ _ B J) as [Y [N G]].
    rewrite M in G. exists t,s. split; [exact Y|]. split; [exact N|].
    intros w w' P0 I0 S0x K0. unfold left_ok in P0. rewrite Rec in P0.
    exact (stable_times I0 S0x _ _ _ _ _ _ (word_many _ _ _ _ _ _ _ _ _ P0 Sh G K T N) Z0 K0).
  - destruct (pass E (script a) x m) as [[b v]|] eqn:V; [|discriminate].
    destruct (pass_ok _ _ cert _ _ _ _ _ _ _ H V) as [t [s [B [M Z0]]]].
    destruct (close_marks_ok E ok cert _ _ _ _ _ _ _ B J) as [Y [N G]].
    rewrite M in G. exists t,s. split; [exact Y|]. split; [exact N|].
    intros w w' P0 I0 S0x K0. unfold left_ok in P0. rewrite Rec in P0.
    exact (stable_script I0 S0x _ _ _ _ _ (word_once _ _ _ _ _ _ P0 G K N) Z0 K0).
Qed.


Theorem simultaneous : forall ps x m y n l r,
    ok x l r -> safe (vals l m) -> drive E ps x m=Some (y,n) ->
    exists t s, ok y t s /\ safe (vals t n) /\
      forall w w', route w ps w' -> forall P0, stable P0 ->
        P0 (view w (vals l m)) r -> P0 (view w' (vals t n)) s.
Proof.
  induction ps as [|a ps I]; intros x m y n l r H K D0.
  - injection D0 as <- <-. exists l,r. split; [exact H|]. split; [exact K|].
    intros w w' T0. inversion T0; subst. auto.
  - cbn [drive] in D0. destruct (advance_plan E a x m) as [[b v]|] eqn:B0;
      [|discriminate].
    destruct (transport_one _ _ _ _ _ _ _ H K B0) as [l' [r' [J [L0 Q0]]]].
    destruct (I _ _ _ _ _ _ J L0 D0) as [t [s [O [N V0]]]].
    exists t,s. split; [exact O|]. split; [exact N|].
    intros w w' T0 P0 A1 M. inversion T0; subst.
    eapply V0; [eassumption|exact A1|]. eapply Q0; eassumption.
Qed.
End Transport.
Print Assumptions simultaneous.
