(** Exact switch inputs following from the normalized pulse defect. *)
From Return Require Export SwingChecks SwingCases Pulse5.
From Coq Require Import ZArith Lia Ring.
Open Scope Z_scope.
Set Default Goal Selector "!".
Local Notation I := Z.of_nat.
Local Opaque Nat.iter Z.pow rate U c5.

Theorem initial_defect : SwingApply.pulse_defect.
Proof.
  intros j v J V. destruct (defect5 _ _ J V) as [m E0].
  fold (raw j v) in E0. unfold near5. exists m.
  rewrite E0,(Z.pow_add_r 5 (I (K j v)+1) 960) by lia. ring.
Qed.

Theorem swing1 : swing 109 311 203 lam109 first1 back1.
Proof. exact (instance1 evalA evalRate initial_defect). Qed.
Print Assumptions swing1.

Theorem swing2 : swing 109 311 169 lam109 first2 back2.
Proof. exact (instance2 evalA evalRate initial_defect). Qed.
Print Assumptions swing2.

Theorem swing3 : swing 109 202 180 lam109 first3 back3.
Proof. exact (instance3 evalB evalRate initial_defect). Qed.
Print Assumptions swing3.

Theorem swing4 : swing 109 311 207 lam109 first4 back4.
Proof. exact (instance4 evalA evalRate initial_defect). Qed.
Print Assumptions swing4.

Theorem swing5 : swing 109 202 152 lam109 first5 back5.
Proof. exact (instance5 evalB evalRate initial_defect). Qed.
Print Assumptions swing5.

Theorem swing6 : swing 109 311 204 lam109 first6 back6.
Proof. exact (instance6 evalA evalRate initial_defect). Qed.
Print Assumptions swing6.

Theorem swing7 : swing 109 202 123 lam109 first7 back7.
Proof. exact (instance7 evalB evalRate initial_defect). Qed.
Print Assumptions swing7.
