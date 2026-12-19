(** At the last passage there is no next seed to identify.
    Only the height is needed. *)
From URound Require Export Validate.
Set Default Goal Selector "!".
Open Scope nat_scope.
Definition replay_exit m ps :=
 good_exit (replay dormant (fun _=>skip) (output_bank m) ps).
Theorem replay_exit_ok m ps : replay_exit m ps=true -> exit_contract m ps.
Proof.
 unfold replay_exit.
 destruct (replay _ _ _ _) as [b|] eqn:D;[|discriminate].
 intros V w v c H M.
 destruct (replay_ok _ _ _ _ _ D _ _ certified_class (entry_ok _ _ _ _ _ _ H M))
   as (F & d & P & X & R).
 exists d. split;[exact X|].
 eapply exit_large; [exact (progress_history _ _ _ _ P)|reflexivity|
   exact (proj2 (bd_bound _ _ _ _ H))|exact R|exact V].
Qed.
Print Assumptions replay_exit_ok.
