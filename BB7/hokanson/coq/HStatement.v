(** All statements use the original table strings, the actual all-blank start c0,
    and BusyCoq's unbounded machine semantics. The undefined instruction (---)
    reads a one, so replacing it by 1RZ preserves the score. *)
From H7 Require Export HOriginal HUpper.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Definition exact_score (s:String.string) N :=
   halts (parse s) c0 /\
   certificate (parse s) c0 N /\
   forall c n, c0 -[parse s]->* c -> halted (parse s) c -> ones c n -> n=N.

Lemma from_certificate : forall s N, certificate (parse s) c0 N -> exact_score s N.
Proof.
  intros s N C0. split;[|split;[exact C0|]].
  - destruct C0 as [u [R0 [H _]]]. exact (halted_evstep_halts _ _ _ R0 H).
  - destruct C0 as [u [R0 [H J]]]. exact (score_of _ _ _ R0 H J).
Qed.

Theorem normalized_exact : exact_score h_str hscore.
Proof. apply from_certificate,original_h. Qed.
Theorem extended_exact : exact_score hp_str hscore.
Proof. apply from_certificate,original_plus. Qed.
Theorem alternate_b_exact : exact_score b_str bscore.
Proof. apply from_certificate,original_b. Qed.
Theorem alternate_c_exact : exact_score c_str cscore.
Proof. apply from_certificate,original_c. Qed.
Theorem alternate_f_exact : exact_score f_str bscore.
Proof. apply from_certificate,original_f. Qed.

Theorem december :
   forall s, s=h_str \/ s=hp_str ->
   halts (parse s) c0 /\
   forall c n, c0 -[parse s]->* c -> halted (parse s) c -> ones c n ->
     n=hscore /\ omega (omega (omega (arrow 5 2 (arrow 3 2 9)))) < n.
Proof.
  intros s E0.
  assert (X:exact_score s hscore) by
    (destruct E0 as [->| ->];[exact normalized_exact|exact extended_exact]).
  destruct X as [T [_ P]]. split;[exact T|].
  intros c n R0 H J. rewrite (P c n R0 H J). split;[reflexivity|exact h_lower].
Qed.
Theorem ranked : exact_score b_str bscore /\ exact_score f_str bscore /\
                 exact_score c_str cscore /\ exact_score h_str hscore /\
                 bscore < cscore /\ cscore < hscore.
Proof.
  split;[exact alternate_b_exact|]. split;[exact alternate_f_exact|].
  split;[exact alternate_c_exact|]. split;[exact normalized_exact|exact order].
Qed.
Print Assumptions ranked.
Print Assumptions december.
Print Assumptions normalized_exact.
Print Assumptions extended_exact.
Print Assumptions alternate_b_exact.
Print Assumptions alternate_c_exact.
Print Assumptions alternate_f_exact.
