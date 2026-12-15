(** Published conclusions for the 8-state extension. *)
Require G12.GNorm.
Require G12.GEight.
Require G12.UResult.
Require Tail.TailDigits.
Require Roro.RBound.
Require Roro.Compare.

From Coq Require Import String.
Print G12.GNorm.champion.
Print GCert.Fgh.fin_fgh.
Print GCert.Fgh.omega.

Check G12.GNorm.champion_table.
Print Assumptions G12.GNorm.champion_table.

Check G12.GEight.champion_strong97.
Print Assumptions G12.GEight.champion_strong97.

Check G12.GEight.BB8_lower97.
Print Assumptions G12.GEight.BB8_lower97.

Check G12.GEight.champion_Z_anchor.
Print Assumptions G12.GEight.champion_Z_anchor.

Check G12.UResult.exact_eight.
Print Assumptions G12.UResult.exact_eight.

Check Tail.TailDigits.eight_digits.
Print Assumptions Tail.TailDigits.eight_digits.

Check Roro.RBound.december_run.
Print Assumptions Roro.RBound.december_run.

Check Roro.Compare.december_records.
Print Assumptions Roro.Compare.december_records.
