From Coq Require Import String.
Open Scope string_scope.
Require Four.More Four.Columns Four.Stable Seven.GEntry GCert.Origin.
Require FourExtra.U166.
Print Four.More.u166.
Print Four.Finish.table205.
Print Four.Opening.table211.
Print Four.Finish.middle.
Check Four.More.same_tape.
Check Four.More.exact_transfer.
Check Four.More.four_stage_u166.
Print FourExtra.Counts.clocks.
Check FourExtra.U166.three_machines.
Check FourExtra.U166.five_iterates.

Print Assumptions Four.More.u166_slots.
Print Assumptions Four.More.visits_all.
Print Assumptions Four.More.same_tape.
Print Assumptions Four.More.extra_two.
Print Assumptions Four.More.exact_transfer.
Print Assumptions Four.Opening.from_blank.
Print Assumptions Seven.GEntry.common_path.
Print Assumptions Four.Columns.next_column.
Print Assumptions Four.Stable.stable_long.
Print Assumptions Four.Growth4.four_stages.
Print Assumptions Four.Terminal.terminal211.
Print Assumptions Four.Finish.detour_score.
Print Assumptions Four.Finish.conditional_pair.
Print Assumptions Four.More.conditional_166.
Print Assumptions Four.More.four_stage_u166.
Print Assumptions Return.Join.checked_run.
Print Assumptions Return.Pulse5.defect5.
Print Assumptions Return.Pulse23.common_mod.
Print Assumptions Round.RoundTrip.first_round.
Print Assumptions Round.RoundTrip.next_round.
Print Assumptions FourExtra.Verified.four_programs.
Print Assumptions FourExtra.Combine.four_returns.
Print Assumptions FourExtra.U166.middle_closed.
Print Assumptions FourExtra.U166.exact_times.
Print Assumptions FourExtra.U166.three_machines.
Print Assumptions FourExtra.U166.prior_ceiling.
Print Assumptions FourExtra.U166.five_iterates.
