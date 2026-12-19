(** The whole W208-I prefix is divided just before a repeated
    script would consume an untracked height. Every cut and every
    shrinking test is checked against the same programs as the run. *)
From Budget Require Export Blocks.
From Tape Require Prefix Base1 Base2 Base5 Bridge1 Bridge2 Bridge3 Bridge4 Bridge5.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition groups := [
  8;13;8;22;28;26;53;28;20;30;52;47;24;8;17;8;12;27;
  26;4;22;41;29;20;7;16;7;39;24;7;26;15;79;24;17;26;
  16;55;43;29;22;18;43;7;32;8;14;21;21;8;13;25;18;21;
  40;4;31;27;20;7;13;8;35;25;29;23;53;12;44;69;24;23;
  36;38;37;24;36;8;16;19;30;39;21;17;51;25;77;13;44;8;
  19;35;38;29;75;34;54;40;42;21;74;26;63;24;12;20;35;14;
  11;12;39;7;13;55;8;31;10;12;8;32;7;31;21;8;14;11;
  106;64;23;22;23;36;17;8;34;23;16;17;36;73;22;60;27;63;
  37;41;31;23;11;36;24;14;22;13;78;18;43;61;8;14;22;22;
  8;28;101;27;23;35;21;87;22;16;39;21;24;29;7;29;8;27;
  26;40;8;13;24;43;41;21;17;38;8;17;8;56;16;26;7;33;
  8;13;24;17;16;64;20;94;79;101;43;15;21;30;24;47;68;16;
  20;24;29;8;11;42;34;19;47;22;29;18;18;27;9;16;8;21;
  13;44;20;23;40;29;7;24;21;20;8;30;78;7;13;8;36;23;
  10;36;12;29;8;32;38;16;36;16;24;49;8;31;8;19;27;65;
  74;20;12;24;8;44;53;20;28;37;23;35;27;41;27;28;8;13;
  22;19;26;36;7;15;20;21;8;36;16;29;21;38;21;42;11;28;
  26;8;69;41;25;8;15;4;21;38;8;21;8;30;52;37;8;12;
  26;20;16;7;16;42;119;23;23;41;55;7;30;26;16;31;8;50;
  47;43;16;11;16;19;75;34;35;4;28;28;22;8;11;19;142;52;
  40;37;23;56;74;44;8;16;20;26;8;56;51;21;30;33;33;23;
  51;8;74;27;126;66;11;38;24;23;27;32;32;20;8;16;28;25;
  20;8;13;26;43;23;22;14;46;16;2].

Lemma groups_length : length groups=407.
Proof. reflexivity. Qed.
Theorem verified_prefix : partition_ok groups Prefix.all_plans=true.
Proof. vm_compute. reflexivity. Qed.
Print Assumptions verified_prefix.

Theorem verified_Base1 : route_ok Base1.all_plans=true.
Proof. vm_compute. reflexivity. Qed.
Print Assumptions verified_Base1.

Theorem verified_Base2 : route_ok Base2.all_plans=true.
Proof. vm_compute. reflexivity. Qed.
Print Assumptions verified_Base2.

Theorem verified_Base5 : route_ok Base5.all_plans=true.
Proof. vm_compute. reflexivity. Qed.
Print Assumptions verified_Base5.

Theorem verified_Bridge1 : route_ok Bridge1.all_plans=true.
Proof. vm_compute. reflexivity. Qed.
Print Assumptions verified_Bridge1.

Theorem verified_Bridge2 : route_ok Bridge2.all_plans=true.
Proof. vm_compute. reflexivity. Qed.
Print Assumptions verified_Bridge2.

Theorem verified_Bridge3 : route_ok Bridge3.all_plans=true.
Proof. vm_compute. reflexivity. Qed.
Print Assumptions verified_Bridge3.

Theorem verified_Bridge4 : route_ok Bridge4.all_plans=true.
Proof. vm_compute. reflexivity. Qed.
Print Assumptions verified_Bridge4.

Theorem verified_Bridge5 : route_ok Bridge5.all_plans=true.
Proof. vm_compute. reflexivity. Qed.
Print Assumptions verified_Bridge5.
