(** Time and score on the two printed eight-state tables. *)
Require Detour.DResult.
From Coq Require Import String.

Print Detour.DTable.detour.
Print Split.GNorm.champion.
Print GCert.Fgh.fin_fgh.
Print GCert.Fgh.omega.
Print Split.UResult.F_omega_plus_one.

Check Detour.DTable.detour_table.
Print Assumptions Detour.DTable.detour_table.

Check Split.GNorm.champion_table.
Print Assumptions Split.GNorm.champion_table.

Check Detour.DCredit.counted_simulation.
Print Assumptions Detour.DCredit.counted_simulation.

Check Detour.DTrace.at_halt.
Print Assumptions Detour.DTrace.at_halt.

Check Detour.DResult.detour_link.
Print Assumptions Detour.DResult.detour_link.

Check Detour.DResult.detour_result.
Print Assumptions Detour.DResult.detour_result.

Check Split.UResult.BB8_lower172.
Print Assumptions Split.UResult.BB8_lower172.
