(** Both printed tables, the FGH conventions, and the comparison.
    Resolve the logical names against this build's own manifest. *)
Require Meter.Compare.
From Coq Require Import String.

Print Relay.GNorm.champion.
Print Bank.GNorm.champion.
Print GCert.Fgh.fin_fgh.
Print GCert.Fgh.omega.
Print Bank.BPower.diagonal.

Check Relay.GNorm.champion_table.
Print Assumptions Relay.GNorm.champion_table.

Check Relay.RPhases.first_countdown.
Print Assumptions Relay.RPhases.first_countdown.

Check Relay.RResult.relay_result.
Print Assumptions Relay.RResult.relay_result.

Check Relay.RResult.relay_explicit.
Print Assumptions Relay.RResult.relay_explicit.

Check Relay.RResult.BB9_lower.
Print Assumptions Relay.RResult.BB9_lower.

Check Bank.GNorm.champion_table.
Print Assumptions Bank.GNorm.champion_table.

Check Meter.BCeiling.bank_time.
Print Assumptions Meter.BCeiling.bank_time.

Check Meter.Compare.compare_relay.
Print Assumptions Meter.Compare.compare_relay.
