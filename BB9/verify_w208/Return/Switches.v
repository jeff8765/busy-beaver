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

Theorem swing1 : swing 41 117 52 lam41 first1 back1.
Proof. exact (instance1 eval41 evalRate initial_defect). Qed.
Print Assumptions swing1.

Theorem swing2 : swing 40 110 58 lam40 first2 back2.
Proof. exact (instance2 eval40 evalRate initial_defect). Qed.
Print Assumptions swing2.

Theorem swing3 : swing 40 70 52 lam40 first3 back3.
Proof. exact (instance3 eval40 evalRate initial_defect). Qed.
Print Assumptions swing3.

Theorem swing4 : swing 40 110 78 lam40 first4 back4.
Proof. exact (instance4 eval40 evalRate initial_defect). Qed.
Print Assumptions swing4.

Theorem swing5 : swing 82 322 160 lam82 first5 back5.
Proof. exact (instance5 eval82 evalRate initial_defect). Qed.
Print Assumptions swing5.
