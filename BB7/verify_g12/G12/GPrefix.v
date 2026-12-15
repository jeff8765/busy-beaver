(** Hints for the finite prefix of the G run. *)
From G12 Require Export GStart.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition gpass000 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0])
  None [make 7].
Definition gpass001 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (76)%Z (16)%Z)) [shift (-27)%Z].
Definition gpass002 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition gpass003 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (17)%Z (5)%Z)) [kill 17;shift (0)%Z].
Definition gpass004 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 10;shift (20)%Z].
Definition gpass005 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (98)%Z (20)%Z)) [shift (-24)%Z;shift (-24)%Z;shift (-74)%Z].
Definition gpass006 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0] ++
[ov 0;ov 0])
  None [shift (45)%Z;shift (36)%Z;shift (-4)%Z;make 23].
Definition gpass007 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (71)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 71;shift (-72)%Z].
Definition gpass008 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2])
  None [shift (113)%Z;shift (97)%Z;shift (162)%Z].
Definition gpass009 : plan := Plan
  ([ov 0;ov 2])
  (Some (Recur [(0)%Z;(-1)%Z;(0)%Z] 2 (4)%Z (1)%Z)) [shift (-25)%Z;kill 4;shift (-21)%Z].
Definition gpass010 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (3)%Z;make 9;shift (4)%Z].
Definition gpass011 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(-5)%Z;(4)%Z;(-4)%Z] 3 (15)%Z (4)%Z)) [shift (-45)%Z;shift (-8)%Z;kill 15].
Definition gpass012 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (1)%Z;shift (29)%Z].
Definition gpass013 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(-5)%Z;(0)%Z] 1 (15)%Z (5)%Z)) [kill 15;shift (-91)%Z].
Definition gpass014 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0])
  None [make 12;make 7;shift (2)%Z].
Definition gpass015 : plan := Plan
  ([ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (77)%Z (20)%Z)) [shift (-22)%Z;shift (-22)%Z;kill 77].
Definition gpass016 : plan := Plan
  ([ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1] ++
[op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0] ++
[ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1] ++
[op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1])
  None [shift (58)%Z;shift (40)%Z].
Definition gpass017 : plan := Plan
  ([op1 1;op1 1])
  (Some (Recur [(0)%Z;(-1)%Z] 2 (4)%Z (1)%Z)) [shift (-17)%Z;kill 4].
Definition gpass018 : plan := Plan
  ([op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (-5)%Z;make 9].
Definition gpass019 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (19)%Z (5)%Z)) [kill 19;shift (0)%Z].
Definition gpass020 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 12;make 5;shift (20)%Z].
Definition gpass021 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (82)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition gpass022 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0] ++
[ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (39)%Z;shift (31)%Z;shift (-6)%Z].
Definition gpass023 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (69)%Z (20)%Z)) [shift (-22)%Z;shift (-22)%Z;kill 69].
Definition gpass024 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2] ++
[ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (59)%Z;shift (18)%Z].
Definition gpass025 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(3)%Z;(-8)%Z] 2 (28)%Z (8)%Z)) [shift (-16)%Z;kill 28].
Definition gpass026 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1])
  None [shift (27)%Z].
Definition gpass027 : plan := Plan
  ([op1 1;op1 1])
  (Some (Recur [(-1)%Z] 1 (4)%Z (1)%Z)) [kill 4].
Definition gpass028 : plan := Plan
  ([op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2])
  None [].
Definition gpass029 : plan := Plan
  ([ov 0;ov 2])
  (Some (Recur [] 0 (10)%Z (2)%Z)) [].
Definition gpass030 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0])
  None [].
Definition gplans := [gpass000;gpass001;gpass002;gpass003;gpass004;gpass005;gpass006;gpass007] ++
[gpass008;gpass009;gpass010;gpass011;gpass012;gpass013;gpass014;gpass015] ++
[gpass016;gpass017;gpass018;gpass019;gpass020;gpass021;gpass022;gpass023] ++
[gpass024;gpass025;gpass026;gpass027;gpass028;gpass029;gpass030].
Definition gfirst := literals prim8.
Definition glast := literals g0.
Definition gvia := [tokens ([literal 2798765%positive;tag XX 0;literal 46421%positive]);tokens ([literal 2798765%positive;tag XX 0;literal 6923062478046436838040661772293461%positive;literal 2901%positive]);tokens ([literal 8590021805%positive;tag YYYY 0;literal 48754589696%positive;tag XZ 1;literal 46509%positive]);tokens ([literal 5192296858534827628530496329307309%positive;literal 23805952%positive;tag XZ 0;literal 46509%positive])] ++
[tokens ([literal 1399661%positive;tag XX 0;literal 2798933%positive;tag XX 1;literal 195063100757%positive;tag XZ 2;literal 46509%positive]);tokens ([literal 1399661%positive;tag XX 0;literal 8870173799996997198739597895750997%positive;literal 42%positive;tag XX 1;literal 8870173799996997198739597895750997%positive;literal 2976426%positive;tag XZ 2;literal 7034724776079443883815511155717549%positive;literal 9547126481822102413749622282759531%positive;literal 8877152693624060139100525982215002%positive;literal 799025740339926%positive]);tokens ([literal 22390829%positive;tag XX 0;literal 12021327130350933%positive;tag XX 1;literal 837789638409099498837%positive;tag XZ 2;literal 7034724776079443883815511155717549%positive;literal 384736001382526315%positive;tag XX 3;literal 199378108503381%positive]);tokens ([literal 22390829%positive;tag XX 0;literal 6923062478046436838040661772293461%positive;literal 6923062478046436838040661772293461%positive;literal 8870173799996997198739597895750997%positive;literal 42%positive;tag XX 1;literal 6923062478046436838040661772293461%positive;literal 6923062478046436838040661772293461%positive;literal 8870173799996997198739597895750997%positive;literal 8877152693624060139100525982214826%positive;literal 8709659246574549570438251907078870%positive;literal 7369711670178465021140059305989813%positive;literal 7034724776079443883815511155717549%positive;literal 423021707144130895438954212715%positive;tag XX 2;literal 6923062478046436838040661772293461%positive;literal 6923062478046436838040661772293461%positive;literal 3677876941462169570209101566530901%positive])] ++
[tokens ([literal 699693%positive;tag XX 0;literal 1049941%positive;tag YYYY 1;literal 715456512%positive;tag XX 2;literal 185685%positive]);tokens ([literal 699693%positive;tag XX 0;literal 6923062478046436838040661772293461%positive;literal 12003368440430592%positive;tag XX 1;literal 3591676700646649970907325748565%positive]);tokens ([literal 1073752109%positive;tag YYYY 0;literal 195018358784%positive;tag XZ 1;literal 2863314349%positive;tag XX 2;literal 11883861%positive]);tokens ([literal 4204589%positive;tag YYYY 0;literal 5192296858534827628530496329220096%positive;literal 9542873718518110934467181730070528%positive;literal 2%positive;tag XZ 1;literal 8653828097558046050650078571836845%positive;literal 6230565890730%positive])] ++
[tokens ([literal 17179879469%positive;tag YYYY 0;literal 24969329246208%positive;tag XZ 1;literal 269923757%positive]);tokens ([literal 5192296858534827628530496329230381%positive;literal 2975744%positive;tag XZ 0;literal 7034724776079443883815511155717549%positive;literal 9547126481822102413749622282759531%positive;literal 8877152693624060139100525982215002%positive;literal 8709659246574549570438251907078870%positive;literal 1105607710389%positive]);tokens ([literal 44705837%positive;tag XX 0;literal 2866107733%positive;tag XX 1;literal 3121010267477%positive;tag XZ 2;literal 7034724776079443883815511155717549%positive;literal 94907755%positive]);tokens ([literal 44705837%positive;tag XX 0;literal 9519210907313850652305909936903509%positive;literal 170%positive;tag XX 1;literal 8870173799996997198739597895750997%positive;literal 7369711670178465021140059305989802%positive;literal 7034724776079443883815511155717549%positive;literal 9547126481822102413749622282759531%positive;literal 8877152693624060139100525982215002%positive;literal 7002956294563787723183446742%positive])] ++
[tokens ([literal 5598509%positive;tag XX 0;literal 1049941%positive;tag YYYY 1;literal 2424832%positive]);tokens ([literal 5598509%positive;tag XX 0;literal 5192296858937802901735372720788821%positive;literal 9472%positive]);tokens ([literal 34360109101%positive;tag YYYY 0;literal 48754589696%positive;tag XZ 1;literal 46509%positive]);tokens ([literal 5192296858534827628530496329590829%positive;literal 24377294848%positive;tag XZ 0;literal 46509%positive])] ++
[tokens ([literal 44705837%positive;tag XX 0;literal 11195733%positive;tag XX 1;literal 47625557%positive;tag XZ 2;literal 46509%positive]);tokens ([literal 44705837%positive;tag XX 0;literal 206524827517499150678971733%positive;tag XX 1;literal 878536467495781143168767317%positive;tag XZ 2;literal 7034724776079443883815511155717549%positive;literal 9547126481822102413749622282759531%positive;literal 3431789423422173141101402%positive]);tokens ([literal 699693%positive;tag XX 0;literal 716526933%positive;tag XX 1;literal 12192142677%positive;tag XZ 2;literal 7034724776079443883815511155717549%positive;literal 2108779%positive]);tokens ([literal 699693%positive;tag XX 0;literal 8870173799996997198739597895750997%positive;literal 42%positive;tag XX 1;literal 8870173799996997198739597895750997%positive;literal 8709659246574549570438251907078870%positive;literal 7369711670178465021140059305989813%positive;literal 7034724776079443883815511155717549%positive;literal 9547126481822102413749622282759531%positive;literal 552803855194%positive])] ++
[tokens ([literal 44705837%positive;tag XX 0;literal 11195733%positive;tag XX 1;literal 51463008241931605%positive]);tokens ([literal 44705837%positive;tag XX 0;literal 8653828097759533684153265411151189%positive;literal 8653828097558046047550827215366826%positive;literal 1533717162%positive]);tokens ([literal 4204589%positive;tag YYYY 0;literal 4849664%positive]);tokens ([literal 1333065489701677101%positive])] ++
[tokens ([literal 1445%positive]);tokens ([literal 1445%positive]);glast].
Lemma groute : route gfirst gplans glast.
Proof. apply (checkRoute_ok _ _ gvia). vm_compute. reflexivity. Qed.
Definition gapprove :=
 match drive machine gplans g_table [] with
 | Some(x,[]) => tailZ x && agrees (regH x) (lit 0) &&
                    less (size x) (lit 4) (indexJ x)
 | _=>false
 end.
Theorem gcomputed : gapprove=true.
Proof. vm_compute. reflexivity. Qed.
Print Assumptions gcomputed.
