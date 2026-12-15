(** This module links all eight blank-tape theorems, using a single parser.
    Includes the earlier BB7 proof for each of Kropitz's three tables. *)
From BB7 Require KDefs KDefs2 KDefs3 KMain2 KStatement KStatement2 KStatement3.
From H7 Require Export HComparison.
Set Default Goal Selector "!".
Open Scope nat_scope.

Theorem k_one : exact_score KStatement.k1_string KFun.sigmaK1.
Proof.
  apply from_certificate.
  apply (renamed KDefs.tmK1 (parse KStatement.k1_string) (fun q=>q) c0 KFun.sigmaK1);
    [permute_check|exact KStatement.k1_halting_config].
Qed.
Theorem k_two : exact_score KStatement2.k2_string KMain2.sigmaK2.
Proof.
  apply from_certificate.
  apply (renamed KDefs2.tmK2 (parse KStatement2.k2_string) (fun q=>q) c0 KMain2.sigmaK2);
    [permute_check|exact KStatement2.k2_halting_config].
Qed.
Theorem k_three : exact_score KStatement3.k3_string KFun.sigmaK1.
Proof.
  apply from_certificate.
  apply (renamed KDefs3.tmK3 (parse KStatement3.k3_string) (fun q=>q) c0 KFun.sigmaK1);
    [permute_check|exact KStatement3.k3_halting_config].
Qed.
Theorem eight :
  exact_score b_str bscore /\ exact_score f_str bscore /\
  exact_score c_str cscore /\ exact_score KStatement2.k2_string KMain2.sigmaK2 /\
  exact_score KStatement.k1_string KFun.sigmaK1 /\
  exact_score KStatement3.k3_string KFun.sigmaK1 /\
  exact_score h_str hscore /\ exact_score hp_str hscore /\
   bscore<cscore /\ cscore<KMain2.sigmaK2 /\
   KMain2.sigmaK2+1=KFun.sigmaK1 /\ KFun.sigmaK1<claimed /\ claimed<hscore.
Proof.
  split;[exact alternate_b_exact|]. split;[exact alternate_f_exact|].
  split;[exact alternate_c_exact|]. split;[exact k_two|].
  split;[exact k_one|]. split;[exact k_three|].
  split;[exact normalized_exact|]. split;[exact extended_exact|].
  pose proof c_vs_k as J.
  assert (D:KMain2.sigmaK2+1=KFun.sigmaK1) by
      (unfold KMain2.sigmaK2,KFun.sigmaK1;lia).
  split;[exact b_vs_c|]. split;[lia|]. split;[exact D|].
  split;[exact k_vs_claimed|exact h_lower].
Qed.
Print Assumptions eight.
