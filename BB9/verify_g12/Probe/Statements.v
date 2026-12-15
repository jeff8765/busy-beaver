(** Published conclusions for the 9-state extension. *)
Require G12.GNorm.
Require G12.ZResult.
Require G12.ZCeiling.
Require G12.ZNine.
Require Compare.Scores.
Require Compare.Faster.

From Coq Require Import String.
Print G12.GNorm.champion.
Print GCert.Fgh.fin_fgh.
Print GCert.Fgh.omega.

Check G12.GNorm.champion_table.
Print Assumptions G12.GNorm.champion_table.

Check G12.ZResult.countdown_halts.
Print Assumptions G12.ZResult.countdown_halts.

Check G12.ZResult.BB9_lower.
Print Assumptions G12.ZResult.BB9_lower.

Check G12.ZResult.exact_rounds_Z.
Print Assumptions G12.ZResult.exact_rounds_Z.

Check G12.ZCeiling.countdown_scale.
Print Assumptions G12.ZCeiling.countdown_scale.

Check G12.ZCeiling.level_ten.
Print Assumptions G12.ZCeiling.level_ten.

Check G12.ZCeiling.explicit_nine.
Print Assumptions G12.ZCeiling.explicit_nine.

Check G12.ZNine.exact_countdown.
Print Assumptions G12.ZNine.exact_countdown.

Check G12.ZNine.score_and_time.
Print Assumptions G12.ZNine.score_and_time.

Check Compare.Scores.q9_upper.
Print Assumptions Compare.Scores.q9_upper.

Check Compare.Faster.both_records.
Print Assumptions Compare.Faster.both_records.
