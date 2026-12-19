(** A cut restores bounds on the two leading coordinates. Coq
    checks the proposed partition against the original word hints. *)
From UBudget Require Export Blocks.
From UTape Require Prefix Base1 Bridge1 Bridge2 Bridge3 Bridge4 Bridge5 Bridge6.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition groups := [
  8;13;8;22;28;26;53;28;20;30;52;47;24;8;17;8;12;27;
  26;4;22;41;29;20;7;16;7;39;24;7;26;15;79;24;17;26;
  16;55;57;98;116;22;43;26;64;38;25;26;74;47;35;30;8;12;
  24;25;59;48;7;16;23;17;40;72;36;8;34;27;42;7;105;24;
  8;31;54;30;4;17;9;12;7;16;59;24;10;62;20;7;30;30;
  20;25;14;29;29;7;14;8;13;44;21;43;33;36;68;73;4;24;
  27;22;13;17;7;30;24;10;25;4;29;24;25;78;75;24;37;44;
  75;22;48;26;50;102;30;29;20;25;24;22;11;36;35;53;21;47;
  32;24;22;34;14;11;29;8;32;57;18;23;27;16;4;28;31;8;
  33;10;12;26;67;26;19;52;24;41;81;11;31;19;60;34;21;95;
  27;26;28;43;31;45;37;8;32;52;4;52;52;12;8;12;8;42;
  18;21;21;23;72;32;63;41;10;22;24;46;24;35;19;8;13;21;
  24;35;16;24;51;21;67;24;7;17;24;18;64;90;53;28;29;40;
  32;57;36;27;44;28;29;23;15;41;32;33;13;8;30;35;39;13;
  39;120;37;18;54;26;8;13;38;10;16;26;38;28;40;22;23;23;
  16;29;8;55;21;61;62;13;27;22;202;29;8;22;20;42;108;47;
  58;37;28;13;8;60;8;17;20;21;24;29;16;28;23;37;8;34;
  24;18;28;54;7;12;35;17;124;53;38;16;20;14;8;13;23;45;
  4;65;94;8;29;8;16;8;27;8;16;139;73;21;20;21;41;8;
  12;8;29;20;13;24;17;22;50;16;62;180;29;23;11;59;20;33;
  26;13;8;27;18;8;33;123;148;21;7;34;24;28;8;40;7;28;
  43;23;39;16;66;8;17;23;22;34;32;27;21;8;36;7;35;21;
  8;28;14;20;4;53;8;13;8;20;8;15;4;27;26;4;22;42;
  35;8;14;19;9;38;4;7;18;44;8;55;21;27;33;111;67;8;
  15;4;21;26;25;16;11;44;16;26;37;4;42;41;12;7;31;11;
  20;7;15;19;20;19;22;11;21;33;24;8;16;22;63;97;24;39;
  57;8;14;64;16;28;22;8;10;20;42;8;26;34;67;49;26;16;
  33;41;52;25;20;75;12;7;25;21;25;25;54;77;8;14;20;21;
  27;35;39;29;16;44;50;25;7;27;65;7;79;8;30;11;45;25;
  83;26;25;35;39;70;31;10;25;17;113;24;45;2].

Lemma groups_length : length groups=536.
Proof. reflexivity. Qed.
Theorem verified_prefix : partition_ok groups Prefix.all_plans=true.
Proof. vm_compute. reflexivity. Qed.
Print Assumptions verified_prefix.

Theorem verified_Base1 : route_ok Base1.all_plans=true.
Proof. vm_compute. reflexivity. Qed.
Print Assumptions verified_Base1.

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


Theorem verified_Bridge6 : route_ok Bridge6.all_plans=true.
Proof. vm_compute. reflexivity. Qed.
Print Assumptions verified_Bridge6.
