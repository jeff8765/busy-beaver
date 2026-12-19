(** Numerical conditions for the two recurring shapes. *)
From PairReturn Require Switches.
From PairRound Require Export Data Numerics.
Set Default Goal Selector "!".
Open Scope nat_scope.

Theorem correct1 : correct m1 44 106.
Proof.
 apply (numeric_ok m1 _ _ _ _ _ _ Switches.swing1).
 vm_compute. reflexivity.
Qed.
Print Assumptions correct1.

Theorem correct2 : correct m2 67 159.
Proof.
 apply (numeric_ok m2 _ _ _ _ _ _ Switches.swing2).
 vm_compute. reflexivity.
Qed.
Print Assumptions correct2.

Theorem correct3 : correct m3 44 238.
Proof.
 apply (numeric_ok m3 _ _ _ _ _ _ Switches.swing3).
 vm_compute. reflexivity.
Qed.
Print Assumptions correct3.

Theorem correct4 : correct m4 44 106.
Proof.
 apply (numeric_ok m4 _ _ _ _ _ _ Switches.swing4).
 vm_compute. reflexivity.
Qed.
Print Assumptions correct4.

Theorem correct5 : correct m5 67 159.
Proof.
 apply (numeric_ok m5 _ _ _ _ _ _ Switches.swing5).
 vm_compute. reflexivity.
Qed.
Print Assumptions correct5.
