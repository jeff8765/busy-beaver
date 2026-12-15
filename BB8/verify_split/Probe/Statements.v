(** Published conclusions for G12-8S. *)
Require Split.GNorm.
Require Split.UResult.
Require Split.Digits.

From Coq Require Import String.
Print Split.GNorm.champion.
Print GCert.Fgh.fin_fgh.
Print GCert.Fgh.omega.

Check Split.GNorm.champion_table.
Print Assumptions Split.GNorm.champion_table.

Check Split.UResult.exact_split.
Print Assumptions Split.UResult.exact_split.

Check Split.UResult.BB8_lower172.
Print Assumptions Split.UResult.BB8_lower172.

Check Split.Digits.split_digits.
Print Assumptions Split.Digits.split_digits.
