(** Arithmetic certificate for Bridge3. *)
From Round Require Import Validate Data.
From Tape Require Bridge3.
Set Default Goal Selector "!".
Open Scope nat_scope.
Theorem switch3 : bridge_contract m4 m5 480 Bridge3.all_plans.
Proof.
  apply (bridge_sound m4 m5 480 Bridge3.all_plans 3023). vm_compute. reflexivity.
Qed.
Print Assumptions switch3.
