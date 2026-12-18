(** Arithmetic certificate for Exit. *)
From Round Require Import Staged Data.
From Tape Require Exit.
Set Default Goal Selector "!".
Open Scope nat_scope.
Theorem final_pass : exit_contract m5 Exit.all_plans.
Proof.
  apply (last_sound m5 Exit.all_plans
    (Prec 1040 320 537) (Prec 1041 320 537)
    (Prec 660 300 318) (Prec 661 300 318) 13000 6000 2157 27). vm_compute. reflexivity.
Qed.
Print Assumptions final_pass.
