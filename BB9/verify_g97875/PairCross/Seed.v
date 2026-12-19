(** The opening requires a joint precision checkpoint. Use one free
    column for the common center and one for the initial raw power.
    The latter is fixed by the starting configuration. *)
From PairRound Require Export Validate.
Set Default Goal Selector "!".
Open Scope Z_scope.
Local Notation I := Z.of_nat.
Local Opaque Nat.iter f big pulse Nat.pow evalR Z.pow Q0 factorM.
Definition starting_env := mark_env initial_env 1
    (prepend (I R0-Q0) (fun _=>0)).
Lemma seed_ready : ready_for starting_env prim.
Proof.
  intros c C. exists (prepend (c-Q0) (prepend (I R0-Q0) (fun _=>0))).
  split;[intros j;reflexivity|]. split;[reflexivity|].
  intros [|[|j]].
  - unfold congr,fits in C. rewrite Z.mul_1_l in C. exact C.
  - exact common_mod.
  - apply Z.divide_0_r.
Qed.
Lemma lifted_opening : realizes starting_env (activate 1 opening) blank_state.
Proof.
  assert (D:congr prim (I R0) Q0).
  { unfold congr,fits. rewrite Z.mul_1_l. exact common_mod. }
  assert (A:natural starting_env (high Q0 (center 0) prim (basis_row 1)) R0).
  { split; [exact (direct_box 0 (fun _=>R0) 0 ltac:(lia))|]. split; [exact D|].
    intros H y Y. rewrite basis_dot.
    assert (B:y 1%nat=I R0-Q0) by exact (Y O).
    rewrite B,Z.sub_diag. apply fits_zero. }
  assert (T:healthy starting_env) by exact rank0_ok.
  split;[exact T|]. split;[reflexivity|]. split;[|split;constructor].
  split.
  - pose proof (plus_ok starting_env _ _ (-10) T A) as G.
    replace (I R0 + -10) with (I commonA) in G by (unfold R0;lia). exact G.
  - split;[reflexivity|]. split.
    + change (I (vlevel false commonV)=3).
      unfold vlevel. rewrite common_length. reflexivity.
    + exists unseen,unseen. split;[constructor|]. split;[constructor|exact initial_kept].
Qed.

Definition first_refresh q ps :=
 match replay moving first_route (activate 1 opening) ps with
 | Some b=>refresh false prim q q b
 | None=>None end.
Lemma first_refresh_ok q ps b :
 first_refresh q ps=Some b ->
 exists F d, history first_route initial_env F /\
             executes ps blank_state d /\ realizes (mute F) b d.
Proof.
 unfold first_refresh.
 destruct (replay _ _ _ _) as [a|] eqn:D;[|discriminate].
 intros L.
 destruct (replay_ok _ _ _ _ _ D _ _ certified_class lifted_opening)
   as (F & d & P & X & R).
 pose proof (moving_ready _ _ _ _ certified_five P seed_ready) as Q.
 exists F,d. split.
 - destruct (progress_history _ _ _ _ P) as [E H A]. constructor;assumption.
 - split;[exact X|exact (refresh_ok false _ _ _ _ _ _ _ Q R L)].
Qed.

Definition extended_check m ps n q cut :=
 match first_refresh q (firstn n ps) with
 | Some b=>good_arrival m 3898 (follow_focus first_route b (skipn n ps) cut 3898)
 | None=>false end.
Theorem extended_sound m ps n q cut :
 extended_check m ps n q cut=true -> first_contract m ps.
Proof.
 unfold extended_check.
 destruct (first_refresh _ _) as [b|] eqn:P;[|discriminate].
 destruct (follow_focus _ _ _ _ _) as [a|] eqn:D;[|discriminate].
 intros B. destruct (first_refresh_ok _ _ _ P) as (E & e & T & U & I0).
 destruct (follow_focus_ok _ _ _ _ _ _ _ _ certified_class I0 D)
   as (F & z & Y & X & R & V).
 destruct (arrival_read _ _ _ _ _ R B) as [W G].
 exists F,z. split;[exact (cat_muted _ _ _ _ T Y)|].
 split;[rewrite <- (firstn_skipn n ps);eapply executes_cat;eauto|].
 split;[exact V|]. split;assumption.
Qed.
Print Assumptions extended_sound.
