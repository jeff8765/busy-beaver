(** Seven instances of one recurring shape. *)
From Return Require Switches.
From Round Require Export Data Numerics.
Set Default Goal Selector "!".
Open Scope nat_scope.

Theorem correct1 : correct m1 109 311.
Proof.
 apply (numeric_ok m1 _ _ _ _ _ _ Switches.swing1).
 vm_compute. reflexivity.
Qed.
Print Assumptions correct1.

Theorem correct2 : correct m2 109 311.
Proof.
 apply (numeric_ok m2 _ _ _ _ _ _ Switches.swing2).
 vm_compute. reflexivity.
Qed.
Print Assumptions correct2.

Theorem correct3 : correct m3 109 202.
Proof.
 apply (numeric_ok m3 _ _ _ _ _ _ Switches.swing3).
 vm_compute. reflexivity.
Qed.
Print Assumptions correct3.

Theorem correct4 : correct m4 109 311.
Proof.
 apply (numeric_ok m4 _ _ _ _ _ _ Switches.swing4).
 vm_compute. reflexivity.
Qed.
Print Assumptions correct4.

Theorem correct5 : correct m5 109 202.
Proof.
 apply (numeric_ok m5 _ _ _ _ _ _ Switches.swing5).
 vm_compute. reflexivity.
Qed.
Print Assumptions correct5.

Theorem correct6 : correct m6 109 311.
Proof.
 apply (numeric_ok m6 _ _ _ _ _ _ Switches.swing6).
 vm_compute. reflexivity.
Qed.
Print Assumptions correct6.

Theorem correct7 : correct m7 109 202.
Proof.
 apply (numeric_ok m7 _ _ _ _ _ _ Switches.swing7).
 vm_compute. reflexivity.
Qed.
Print Assumptions correct7.
