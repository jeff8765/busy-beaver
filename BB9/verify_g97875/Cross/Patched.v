(** An exceptional pass can discard all old derivatives on entry.
    The last part of an arriving pass starts a fresh set of derivatives.
    One intermediate marker may need a backward-checked interval. *)
From Repair Require Import Cancellation.
From Round Require Export Assess.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque Nat.iter f big pulse Nat.pow evalR Z.pow Q0 factorM.

Definition mute_out m :=
 if contains prim (outgoing m)
 then refresh false (outgoing m) (outgoing m) prim (output_bank m)
 else None.
Lemma mute_out_ok m b w v c :
 boundary (layout m) w v c -> matches (outgoing m) v (state1 m) ->
 mute_out m=Some b -> realizes (mute (boundary_env w v (state1 m))) b c.
Proof.
 intros A B. unfold mute_out.
 destruct (contains _ _) eqn:G;[|discriminate]. intro H.
 pose proof (ready_boundary _ _ _ w B G) as D.
 assert (P:congr prim Q0 Q0).
 { unfold congr. rewrite Z.sub_diag. apply fits_zero. }
 destruct (D Q0 P) as (y & M & _ & T).
 exact (refresh_ok false _ _ _ _ _ _ _ (ex_intro _ y (conj M T))
         (entry_ok _ _ _ _ _ _ A B) H).
Qed.

Lemma cat_history u E F G :
 history u E F -> history u F G -> history u E G.
Proof.
 intros A [X Y Z0]. apply (cat_muted _ _ _ _ A). constructor;assumption.
Qed.
Lemma unmute_history u E F :
 history u (mute E) F -> history u E F.
Proof. intros [X Y Z0]. constructor;assumption. Qed.

Definition segment := schedule -> bank -> list plan -> option bank.
Definition checked_segment (g:segment) :=
 forall u b ps t,g u b ps=Some t -> passage dormant u b ps t.
Lemma ordinary_segment : checked_segment (replay dormant).
Proof. intros u b ps t;apply replay_ok. Qed.
Lemma repaired_segment : checked_segment repair.
Proof. intros u b ps t;apply repair_ok. Qed.
Lemma exit_segment : checked_segment repair_exit.
Proof. intros u b ps t;apply repair_exit_ok. Qed.

Definition enter (g:segment) m u cut ps :=
 match mute_out m with
 | Some b=>g u b (firstn cut ps)
 | None=>None
 end.
Theorem enter_ok g m u cut ps w v c a :
 checked_segment g -> boundary (layout m) w v c ->
 matches (outgoing m) v (state1 m) -> enter g m u cut ps=Some a ->
 exists E d,history u (boundary_env w v (state1 m)) E /\
    executes (firstn cut ps) c d /\ realizes E a d.
Proof.
 intros G A B. unfold enter. destruct (mute_out m) as [b|] eqn:T;[|discriminate].
 intro H. destruct (G _ _ _ _ H _ _ certified_class (mute_out_ok _ _ _ _ _ A B T))
   as (E & d & P & L & R).
 exists E,d. split; [apply unmute_history,progress_history with (m:=dormant),P|].
 split;assumption.
Qed.

Definition patched_bridge (g:segment) m k ps cut tail :=
 match enter g m (jump_route k) cut ps with
 | Some a=>follow_focus (jump_route k) a (skipn cut ps) tail k
 | None=>None end.
Theorem patched_bridge_ok g m m' k ps cut tail :
 checked_segment g -> (1<k)%N ->
 good_arrival m' k (patched_bridge g m k ps cut tail)=true ->
 bridge_contract m m' k ps.
Proof.
 intros G K. unfold patched_bridge.
 destruct (enter _ _ _ _ _) as [a|] eqn:T;[|discriminate].
 destruct (follow_focus _ _ _ _ _) as [b|] eqn:L;[|discriminate].
 cbn [good_arrival]. rewrite andb_true_iff,N.ltb_lt. intros [R A] w v c X Y.
 destruct (enter_ok _ _ _ _ _ _ _ _ _ G X Y T) as (E & d & P & U & V).
 destruct (follow_focus_ok _ _ _ _ _ _ _ _ certified_class V L)
    as (F & e & S0 & W & D & B).
 exists F,e. split; [exact (cat_history _ _ _ _ P S0)|]. split.
 - rewrite <- (firstn_skipn cut ps). eapply executes_cat;eassumption.
 - split; [exact B|]. split; [rewrite (proj1 (proj2 D));split;assumption|].
   exact (match_bank_ok _ _ _ _ _ D A).
Qed.

Definition any_route : schedule := fun _=>skip.
Definition patched_exit (g:segment) m ps cut :=
 match enter g m any_route cut ps with
 | Some a=>replay dormant any_route a (skipn cut ps)
 | None=>None end.
Theorem patched_exit_ok g m ps cut :
 checked_segment g ->
 good_exit (patched_exit g m ps cut)=true ->
 exit_contract m ps.
Proof.
 intros G. unfold patched_exit.
 destruct (enter _ _ _ _ _) as [a|] eqn:T;[|discriminate].
 destruct (replay _ _ _ _) as [b|] eqn:L;[|discriminate].
 cbn [good_exit]. intros A w v c X Y.
 destruct (enter_ok _ _ _ _ _ _ _ _ _ G X Y T) as (E & d & P & U & V).
 destruct (replay_ok _ _ _ _ _ L _ _ certified_class V)
   as (F & e & S0 & W & D).
 exists e. split.
 - rewrite <- (firstn_skipn cut ps). eapply executes_cat;eassumption.
 - exact (exit_large _ _ _ _ _ _ (cat_history _ _ _ _ P (progress_history _ _ _ _ S0))
         eq_refl (proj2 (bd_bound _ _ _ _ X)) D A).
Qed.
Print Assumptions patched_bridge_ok.
Print Assumptions patched_exit_ok.
