(** Both tables use the same run_Z in the comparison. *)
Require Bank.BCompare.
Require R4.RLink.
From Coq Require Import String.

Print Bank.GNorm.champion.
Print R4.RLink.r4_string.
Print GCert.Fgh.fin_fgh.
Print GCert.Fgh.omega.
Print Bank.BPower.diagonal.
Print Bank.BSeed.r3.

Check Bank.GNorm.champion_table.
Print Assumptions Bank.GNorm.champion_table.

Check Bank.BFinish.bank_result.
Print Assumptions Bank.BFinish.bank_result.

Check Bank.BFinish.bank_explicit.
Print Assumptions Bank.BFinish.bank_explicit.

Check Bank.BFinish.BB9_lower.
Print Assumptions Bank.BFinish.BB9_lower.

Check Bank.BCompare.compare_countdowns.
Print Assumptions Bank.BCompare.compare_countdowns.

Check Bank.BCompare.bank_graham.
Print Assumptions Bank.BCompare.bank_graham.

Check R4.RLink.r4_table.
Print Assumptions R4.RLink.r4_table.

Check R4.RResult.r4_records.
Print Assumptions R4.RResult.r4_records.

Check R4.RLink.compare_r4.
Print Assumptions R4.RLink.compare_r4.
