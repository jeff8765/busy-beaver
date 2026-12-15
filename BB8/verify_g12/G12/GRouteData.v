(** Word certificate for the 8-state extension. Untrusted hints.
    Input JSON SHA-256 225df531f4a0dc46541a765ebcd2d2ef0e25a5713af08253aad710129cd6fec1. *)
From G12 Require Export GPlan.
Open Scope nat_scope.

Definition pass0000 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [make 7].
Definition pass0001 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (68)%Z (16)%Z)) [shift (-27)%Z].
Definition pass0002 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass0003 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (17)%Z (5)%Z)) [kill 17;shift (0)%Z].
Definition pass0004 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 7;shift (19)%Z].
Definition pass0005 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (84)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-66)%Z].
Definition pass0006 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (36)%Z;shift (26)%Z;shift (-12)%Z;make 23].
Definition pass0007 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (70)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 70;shift (-72)%Z].
Definition pass0008 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (115)%Z;shift (77)%Z;shift (178)%Z].
Definition pass0009 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(10)%Z] 2 (28)%Z (8)%Z)) [shift (-16)%Z;kill 28;shift (-16)%Z].
Definition pass0010 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2])
  None [shift (26)%Z;shift (68)%Z].
Definition pass0011 : plan := Plan
  ([ov 0;ov 2])
  (Some (Recur [(-1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-40)%Z].
Definition pass0012 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2])
  None [shift (44)%Z].
Definition pass0013 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2])
  (Some (Recur [(3)%Z] 0 (72)%Z (16)%Z)) [shift (-26)%Z].
Definition pass0014 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass0015 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (18)%Z (5)%Z)) [kill 18;shift (0)%Z].
Definition pass0016 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 8;make 5;shift (19)%Z].
Definition pass0017 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (100)%Z (20)%Z)) [shift (-24)%Z;shift (-24)%Z;shift (-74)%Z].
Definition pass0018 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2] ++
[ov 0;ov 0;ov 0])
  None [shift (46)%Z;shift (36)%Z;shift (-4)%Z;make 23].
Definition pass0019 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (54)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 54;shift (-72)%Z].
Definition pass0020 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (113)%Z;shift (72)%Z;shift (166)%Z].
Definition pass0021 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(10)%Z] 2 (27)%Z (8)%Z)) [shift (-16)%Z;kill 27;shift (-16)%Z].
Definition pass0022 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2])
  None [shift (27)%Z;shift (67)%Z].
Definition pass0023 : plan := Plan
  ([ov 0;ov 2])
  (Some (Recur [(-1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-60)%Z].
Definition pass0024 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [make 7;shift (16)%Z].
Definition pass0025 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(3)%Z;(-8)%Z] 2 (29)%Z (8)%Z)) [shift (-16)%Z;kill 29].
Definition pass0026 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1])
  None [shift (30)%Z].
Definition pass0027 : plan := Plan
  ([op1 1;op1 1])
  (Some (Recur [(-1)%Z] 1 (4)%Z (1)%Z)) [kill 4].
Definition pass0028 : plan := Plan
  ([op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [make 7].
Definition pass0029 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (78)%Z (16)%Z)) [shift (-27)%Z].
Definition pass0030 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass0031 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (17)%Z (5)%Z)) [kill 17;shift (0)%Z].
Definition pass0032 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 35;make 5;shift (18)%Z].
Definition pass0033 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (94)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-66)%Z].
Definition pass0034 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (38)%Z;shift (27)%Z;shift (-12)%Z;make 23].
Definition pass0035 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (65)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 65;shift (-72)%Z].
Definition pass0036 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0] ++
[ov 2;ov 0;ov 2])
  None [shift (110)%Z;shift (94)%Z;shift (154)%Z].
Definition pass0037 : plan := Plan
  ([ov 0;ov 2])
  (Some (Recur [(0)%Z;(-1)%Z;(0)%Z] 2 (4)%Z (1)%Z)) [shift (-30)%Z;kill 4;shift (-28)%Z].
Definition pass0038 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (13)%Z;shift (15)%Z].
Definition pass0039 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(-3)%Z;(-2)%Z] 2 (0)%Z (2)%Z)) [shift (-54)%Z;kill 0].
Definition pass0040 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1] ++
[oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0])
  None [shift (35)%Z].
Definition pass0041 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0])
  (Some (Recur [(-3)%Z] 1 (8)%Z (3)%Z)) [kill 8].
Definition pass0042 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1] ++
[oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0] ++
[ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [make 7].
Definition pass0043 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (74)%Z (16)%Z)) [shift (-27)%Z].
Definition pass0044 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ow;ov 2;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass0045 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (16)%Z (5)%Z)) [kill 16;shift (0)%Z].
Definition pass0046 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 6;shift (18)%Z].
Definition pass0047 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (96)%Z (20)%Z)) [shift (-24)%Z;shift (-24)%Z;shift (-74)%Z].
Definition pass0048 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0] ++
[ov 0])
  None [shift (44)%Z;shift (36)%Z;shift (-4)%Z;make 23].
Definition pass0049 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (65)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 65;shift (-72)%Z].
Definition pass0050 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0] ++
[ov 2;ov 0;ov 2])
  None [shift (110)%Z;shift (94)%Z;shift (154)%Z].
Definition pass0051 : plan := Plan
  ([ov 0;ov 2])
  (Some (Recur [(0)%Z;(-1)%Z;(0)%Z] 2 (4)%Z (1)%Z)) [shift (-30)%Z;kill 4;shift (-28)%Z].
Definition pass0052 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (13)%Z;shift (15)%Z].
Definition pass0053 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(-3)%Z;(-2)%Z] 2 (0)%Z (2)%Z)) [shift (-53)%Z;kill 0].
Definition pass0054 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1])
  None [shift (39)%Z].
Definition pass0055 : plan := Plan
  ([op1 1;op1 1])
  (Some (Recur [(-1)%Z] 1 (4)%Z (1)%Z)) [kill 4].
Definition pass0056 : plan := Plan
  ([op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [make 7].
Definition pass0057 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (74)%Z (16)%Z)) [shift (-27)%Z].
Definition pass0058 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ow;ov 2;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass0059 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (19)%Z (5)%Z)) [kill 19;shift (0)%Z].
Definition pass0060 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 5;shift (20)%Z].
Definition pass0061 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (82)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-66)%Z].
Definition pass0062 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (36)%Z;shift (26)%Z;shift (-12)%Z;make 23].
Definition pass0063 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (71)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 71;shift (-72)%Z].
Definition pass0064 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2])
  None [shift (112)%Z;shift (96)%Z;shift (159)%Z].
Definition pass0065 : plan := Plan
  ([ov 0;ov 2])
  (Some (Recur [(0)%Z;(-1)%Z;(0)%Z] 2 (4)%Z (1)%Z)) [shift (-25)%Z;kill 4;shift (-21)%Z].
Definition pass0066 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (3)%Z;make 9;shift (4)%Z].
Definition pass0067 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(-5)%Z;(4)%Z;(-4)%Z] 3 (16)%Z (4)%Z)) [shift (-47)%Z;shift (-8)%Z;kill 16].
Definition pass0068 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (1)%Z;shift (30)%Z].
Definition pass0069 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(-5)%Z;(0)%Z] 1 (14)%Z (5)%Z)) [kill 14;shift (-226)%Z].
Definition pass0070 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0])
  None [make 11;make 85;shift (-6)%Z].
Definition pass0071 : plan := Plan
  ([ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (71)%Z (20)%Z)) [shift (-22)%Z;shift (-24)%Z;kill 71].
Definition pass0072 : plan := Plan
  ([ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1] ++
[op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0] ++
[ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (62)%Z;shift (16)%Z;make 21].
Definition pass0073 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(10)%Z] 2 (25)%Z (8)%Z)) [shift (-27)%Z;kill 25;shift (-24)%Z].
Definition pass0074 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9;shift (72)%Z].
Definition pass0075 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z;(0)%Z] 1 (20)%Z (5)%Z)) [kill 20;shift (0)%Z;shift (0)%Z].
Definition pass0076 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 12;make 5;shift (21)%Z;shift (0)%Z].
Definition pass0077 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z] 0 (88)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-16)%Z;shift (-40)%Z].
Definition pass0078 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (38)%Z;shift (30)%Z;shift (16)%Z;shift (6)%Z;make 21].
Definition pass0079 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(-10)%Z;(10)%Z] 4 (35)%Z (10)%Z)) [shift (-80)%Z;shift (-80)%Z;shift (-123)%Z;kill 35;shift (-80)%Z].
Definition pass0080 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0] ++
[ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0])
  None [shift (84)%Z;shift (74)%Z;shift (36)%Z;shift (61)%Z].
Definition pass0081 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(-15)%Z] 3 (51)%Z (20)%Z)) [shift (-196)%Z;shift (-196)%Z;kill 51;shift (-258)%Z].
Definition pass0082 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2] ++
[ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0] ++
[ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2] ++
[ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (249)%Z;shift (207)%Z;shift (212)%Z].
Definition pass0083 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(3)%Z;(-8)%Z;(0)%Z] 2 (18)%Z (8)%Z)) [shift (-72)%Z;kill 18;shift (-73)%Z].
Definition pass0084 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0])
  None [shift (90)%Z;shift (80)%Z].
Definition pass0085 : plan := Plan
  ([ov 2;ov 0])
  (Some (Recur [(-1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-16)%Z].
Definition pass0086 : plan := Plan
  ([ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;shift (24)%Z].
Definition pass0087 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z] 0 (88)%Z (20)%Z)) [shift (-8)%Z;shift (-16)%Z].
Definition pass0088 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (22)%Z;shift (3)%Z;make 9].
Definition pass0089 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(4)%Z] 2 (18)%Z (5)%Z)) [shift (-6)%Z;kill 18;shift (0)%Z].
Definition pass0090 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (-1)%Z;make 3;shift (20)%Z].
Definition pass0091 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(-1)%Z;(1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (0)%Z;shift (0)%Z].
Definition pass0092 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 8;make 5;shift (10)%Z;shift (0)%Z].
Definition pass0093 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z] 0 (86)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass0094 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1] ++
[op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (40)%Z;shift (31)%Z;shift (14)%Z;shift (-6)%Z].
Definition pass0095 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(0)%Z;(-20)%Z] 4 (73)%Z (20)%Z)) [shift (-22)%Z;shift (-22)%Z;shift (-43)%Z;kill 73].
Definition pass0096 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 2] ++
[ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (61)%Z;shift (48)%Z;shift (14)%Z].
Definition pass0097 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(3)%Z;(2)%Z;(-10)%Z] 3 (37)%Z (10)%Z)) [shift (-8)%Z;shift (-8)%Z;kill 37].
Definition pass0098 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1])
  None [shift (25)%Z;shift (12)%Z].
Definition pass0099 : plan := Plan
  ([op1 1;op1 1])
  (Some (Recur [(0)%Z;(-1)%Z] 2 (4)%Z (1)%Z)) [shift (-2)%Z;kill 4].
Definition pass0100 : plan := Plan
  ([op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2])
  None [shift (8)%Z].
Definition pass0101 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2])
  (Some (Recur [(3)%Z] 0 (66)%Z (16)%Z)) [shift (-28)%Z].
Definition pass0102 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ow;ov 2;ov 3;oz;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass0103 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (20)%Z (5)%Z)) [kill 20;shift (0)%Z].
Definition pass0104 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 5;shift (22)%Z].
Definition pass0105 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (96)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass0106 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2] ++
[ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (41)%Z;shift (32)%Z;shift (-6)%Z].
Definition pass0107 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (75)%Z (20)%Z)) [shift (-22)%Z;shift (-22)%Z;kill 75].
Definition pass0108 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (57)%Z;shift (22)%Z;make 9].
Definition pass0109 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(4)%Z] 2 (20)%Z (5)%Z)) [shift (-24)%Z;kill 20;shift (-16)%Z].
Definition pass0110 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (11)%Z;make 15;shift (36)%Z].
Definition pass0111 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-3)%Z;(8)%Z;(0)%Z] 1 (9)%Z (3)%Z)) [kill 9;shift (2)%Z;shift (2)%Z].
Definition pass0112 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;shift (59)%Z;shift (0)%Z].
Definition pass0113 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (100)%Z (20)%Z)) [shift (-24)%Z;shift (-24)%Z;shift (-74)%Z].
Definition pass0114 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2] ++
[ov 0;ov 0;ov 0])
  None [shift (46)%Z;shift (36)%Z;shift (-4)%Z;make 23].
Definition pass0115 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (65)%Z (20)%Z)) [shift (-72)%Z;shift (-74)%Z;kill 65;shift (-72)%Z].
Definition pass0116 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (118)%Z;shift (72)%Z;make 21;shift (154)%Z].
Definition pass0117 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(10)%Z;(0)%Z] 2 (32)%Z (8)%Z)) [shift (-41)%Z;kill 32;shift (-40)%Z;shift (-40)%Z].
Definition pass0118 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (35)%Z;make 9;shift (97)%Z;shift (40)%Z].
Definition pass0119 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z;(0)%Z;(0)%Z] 1 (19)%Z (5)%Z)) [kill 19;shift (0)%Z;shift (0)%Z;shift (0)%Z].
Definition pass0120 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 8;make 5;shift (22)%Z;shift (0)%Z;shift (0)%Z].
Definition pass0121 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z;(0)%Z] 0 (90)%Z (20)%Z)) [shift (-8)%Z;shift (-8)%Z;shift (-8)%Z;shift (-8)%Z;shift (-25)%Z].
Definition pass0122 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (23)%Z;shift (17)%Z;shift (8)%Z;shift (8)%Z;shift (3)%Z;make 9].
Definition pass0123 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(0)%Z;(-5)%Z;(4)%Z] 5 (18)%Z (5)%Z)) [shift (0)%Z;shift (0)%Z;shift (-1)%Z;shift (-6)%Z;kill 18;shift (0)%Z].
Definition pass0124 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (1)%Z;shift (0)%Z;shift (0)%Z;shift (-1)%Z;make 3;shift (19)%Z].
Definition pass0125 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(-1)%Z;(1)%Z;(0)%Z] 4 (4)%Z (1)%Z)) [shift (-40)%Z;shift (-40)%Z;shift (-93)%Z;kill 4;shift (-119)%Z;shift (-41)%Z].
Definition pass0126 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (46)%Z;shift (43)%Z;shift (12)%Z;make 23;shift (-8)%Z;make 110;shift (32)%Z].
Definition pass0127 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z;(-40)%Z;(50)%Z;(0)%Z] 5 (113)%Z (40)%Z)) [shift (-72)%Z;shift (-72)%Z;shift (-135)%Z;shift (-72)%Z;kill 113;shift (-72)%Z;shift (-73)%Z].
Definition pass0128 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (105)%Z;shift (97)%Z;shift (80)%Z;shift (135)%Z;shift (287)%Z;make 3;shift (80)%Z].
Definition pass0129 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(-1)%Z;(0)%Z;(1)%Z;(0)%Z] 4 (4)%Z (1)%Z)) [shift (-40)%Z;shift (-40)%Z;shift (-83)%Z;kill 4;shift (-40)%Z;shift (-40)%Z;shift (-40)%Z].
Definition pass0130 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (46)%Z;shift (40)%Z;shift (12)%Z;shift (61)%Z;shift (67)%Z;shift (32)%Z].
Definition pass0131 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z;(10)%Z;(0)%Z] 3 (67)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 67;shift (-72)%Z;shift (-72)%Z;shift (-72)%Z].
Definition pass0132 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (111)%Z;shift (92)%Z;make 3;shift (157)%Z;shift (133)%Z;shift (80)%Z].
Definition pass0133 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(0)%Z;(-1)%Z;(1)%Z;(0)%Z;(0)%Z;(0)%Z] 2 (4)%Z (1)%Z)) [shift (-7)%Z;kill 4;shift (-2)%Z;shift (-2)%Z;shift (-2)%Z;shift (-2)%Z].
Definition pass0134 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (1)%Z;shift (12)%Z;shift (6)%Z;shift (2)%Z;shift (2)%Z].
Definition pass0135 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(-1)%Z;(0)%Z;(1)%Z;(0)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-24)%Z;shift (-24)%Z;shift (-24)%Z;shift (-24)%Z].
Definition pass0136 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (29)%Z;shift (50)%Z;shift (24)%Z;shift (24)%Z].
Definition pass0137 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z] 0 (96)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-16)%Z;shift (-66)%Z].
Definition pass0138 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0] ++
[ov 0])
  None [shift (38)%Z;shift (27)%Z;shift (8)%Z;shift (-12)%Z;make 23].
Definition pass0139 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(0)%Z;(-20)%Z;(15)%Z] 4 (60)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;shift (-89)%Z;kill 60;shift (-72)%Z].
Definition pass0140 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (109)%Z;shift (99)%Z;shift (75)%Z;make 9;shift (150)%Z].
Definition pass0141 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(-5)%Z;(4)%Z;(0)%Z] 3 (16)%Z (5)%Z)) [shift (-2)%Z;shift (-23)%Z;kill 16;shift (-2)%Z;shift (-2)%Z].
Definition pass0142 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (9)%Z;shift (-6)%Z;make 21;shift (21)%Z;shift (2)%Z].
Definition pass0143 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(10)%Z;(0)%Z;(0)%Z] 2 (26)%Z (8)%Z)) [shift (-25)%Z;kill 26;shift (-24)%Z;shift (-24)%Z;shift (-24)%Z].
Definition pass0144 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9;shift (72)%Z;shift (24)%Z;shift (24)%Z].
Definition pass0145 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z;(0)%Z;(0)%Z;(0)%Z] 1 (18)%Z (5)%Z)) [kill 18;shift (0)%Z;shift (0)%Z;shift (0)%Z;shift (0)%Z].
Definition pass0146 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 43;make 5;shift (18)%Z;shift (0)%Z;shift (0)%Z;shift (0)%Z].
Definition pass0147 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z;(0)%Z;(0)%Z] 0 (100)%Z (20)%Z)) [shift (-8)%Z;shift (-8)%Z;shift (-8)%Z;shift (-8)%Z;shift (-9)%Z;shift (-24)%Z].
Definition pass0148 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (23)%Z;shift (19)%Z;shift (8)%Z;shift (8)%Z;shift (8)%Z;shift (3)%Z;make 9].
Definition pass0149 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(0)%Z;(0)%Z;(-5)%Z;(4)%Z] 6 (20)%Z (5)%Z)) [shift (-8)%Z;shift (-8)%Z;shift (-8)%Z;shift (-8)%Z;shift (-59)%Z;kill 20;shift (-8)%Z].
Definition pass0150 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (15)%Z;shift (10)%Z;shift (0)%Z;shift (0)%Z;shift (-20)%Z;make 25;make 13;shift (21)%Z].
Definition pass0151 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(0)%Z;(0)%Z;(-20)%Z;(15)%Z;(10)%Z;(0)%Z] 5 (68)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;shift (-73)%Z;shift (-75)%Z;kill 68;shift (-72)%Z;shift (-72)%Z;shift (-72)%Z].
Definition pass0152 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (113)%Z;shift (100)%Z;shift (80)%Z;shift (79)%Z;shift (159)%Z;shift (135)%Z;shift (80)%Z].
Definition pass0153 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(-1)%Z;(0)%Z;(1)%Z;(0)%Z] 4 (4)%Z (1)%Z)) [shift (-40)%Z;shift (-40)%Z;shift (-89)%Z;kill 4;shift (-134)%Z;shift (-40)%Z;shift (-40)%Z].
Definition pass0154 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (46)%Z;shift (42)%Z;shift (12)%Z;make 23;shift (-8)%Z;shift (161)%Z;shift (32)%Z].
Definition pass0155 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z;(-40)%Z;(50)%Z;(0)%Z] 5 (120)%Z (40)%Z)) [shift (-72)%Z;shift (-72)%Z;shift (-139)%Z;shift (-72)%Z;kill 120;shift (-72)%Z;shift (-73)%Z].
Definition pass0156 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (105)%Z;shift (98)%Z;shift (80)%Z;shift (138)%Z;shift (296)%Z;make 3;shift (80)%Z].
Definition pass0157 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(-1)%Z;(0)%Z;(1)%Z;(0)%Z] 4 (4)%Z (1)%Z)) [shift (-40)%Z;shift (-40)%Z;shift (-89)%Z;kill 4;shift (-134)%Z;shift (-40)%Z;shift (-40)%Z].
Definition pass0158 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (47)%Z;shift (41)%Z;shift (12)%Z;make 23;shift (-8)%Z;shift (161)%Z;shift (32)%Z].
Definition pass0159 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z;(-40)%Z;(50)%Z;(0)%Z] 5 (120)%Z (40)%Z)) [shift (-72)%Z;shift (-72)%Z;shift (-139)%Z;shift (-72)%Z;kill 120;shift (-72)%Z;shift (-73)%Z].
Definition pass0160 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (107)%Z;shift (97)%Z;shift (80)%Z;shift (137)%Z;shift (296)%Z;make 3;shift (80)%Z].
Definition pass0161 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(-1)%Z;(0)%Z;(1)%Z;(0)%Z] 4 (4)%Z (1)%Z)) [shift (-40)%Z;shift (-40)%Z;shift (-83)%Z;kill 4;shift (-40)%Z;shift (-40)%Z;shift (-40)%Z].
Definition pass0162 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (45)%Z;shift (41)%Z;shift (12)%Z;shift (61)%Z;shift (68)%Z;shift (32)%Z].
Definition pass0163 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z;(10)%Z;(0)%Z] 3 (71)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 71;shift (-72)%Z;shift (-72)%Z;shift (-72)%Z].
Definition pass0164 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (118)%Z;shift (76)%Z;shift (180)%Z;shift (132)%Z;shift (80)%Z].
Definition pass0165 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(10)%Z;(0)%Z;(0)%Z] 2 (25)%Z (8)%Z)) [shift (-16)%Z;kill 25;shift (-16)%Z;shift (-16)%Z;shift (-16)%Z].
Definition pass0166 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (24)%Z;shift (65)%Z;shift (20)%Z;shift (16)%Z].
Definition pass0167 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(-1)%Z;(0)%Z;(1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-40)%Z;shift (-40)%Z;shift (-40)%Z].
Definition pass0168 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (44)%Z;shift (69)%Z;shift (40)%Z].
Definition pass0169 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (88)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-66)%Z].
Definition pass0170 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (38)%Z;shift (26)%Z;shift (-12)%Z;make 23].
Definition pass0171 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (62)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 62;shift (-72)%Z].
Definition pass0172 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (113)%Z;shift (75)%Z;shift (172)%Z].
Definition pass0173 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(10)%Z] 2 (26)%Z (8)%Z)) [shift (-16)%Z;kill 26;shift (-16)%Z].
Definition pass0174 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2])
  None [shift (27)%Z;shift (65)%Z].
Definition pass0175 : plan := Plan
  ([ov 0;ov 2])
  (Some (Recur [(-1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-60)%Z].
Definition pass0176 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [make 7;shift (16)%Z].
Definition pass0177 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(3)%Z;(-8)%Z] 2 (32)%Z (8)%Z)) [shift (-40)%Z;kill 32].
Definition pass0178 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2] ++
[ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0])
  None [shift (45)%Z].
Definition pass0179 : plan := Plan
  ([ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0])
  (Some (Recur [(-3)%Z] 1 (9)%Z (3)%Z)) [kill 9].
Definition pass0180 : plan := Plan
  ([ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1] ++
[oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 3;op1 1;op1 0;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [make 7].
Definition pass0181 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (76)%Z (16)%Z)) [shift (-27)%Z].
Definition pass0182 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass0183 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (16)%Z (5)%Z)) [kill 16;shift (0)%Z].
Definition pass0184 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 5;shift (19)%Z].
Definition pass0185 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (100)%Z (20)%Z)) [shift (-24)%Z;shift (-24)%Z;shift (-74)%Z].
Definition pass0186 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2] ++
[ov 0;ov 0;ov 0])
  None [shift (46)%Z;shift (36)%Z;shift (-4)%Z;make 23].
Definition pass0187 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (58)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 58;shift (-72)%Z].
Definition pass0188 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2] ++
[ov 2;ov 2;ov 2])
  None [shift (106)%Z;shift (66)%Z;shift (140)%Z].
Definition pass0189 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(3)%Z;(-8)%Z;(0)%Z] 2 (23)%Z (8)%Z)) [shift (-72)%Z;kill 23;shift (-73)%Z].
Definition pass0190 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2])
  None [shift (93)%Z;shift (80)%Z].
Definition pass0191 : plan := Plan
  ([ov 0;ov 2])
  (Some (Recur [(-1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-27)%Z].
Definition pass0192 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0])
  None [shift (17)%Z].
Definition pass0193 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0])
  (Some (Recur [(-3)%Z] 1 (7)%Z (3)%Z)) [kill 7].
Definition pass0194 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [make 7].
Definition pass0195 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (68)%Z (16)%Z)) [shift (-27)%Z].
Definition pass0196 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass0197 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (19)%Z (5)%Z)) [kill 19;shift (0)%Z].
Definition pass0198 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 12;make 5;shift (20)%Z].
Definition pass0199 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (82)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass0200 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0] ++
[ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (39)%Z;shift (31)%Z;shift (-6)%Z].
Definition pass0201 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (61)%Z (20)%Z)) [shift (-22)%Z;shift (-22)%Z;kill 61].
Definition pass0202 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (56)%Z;shift (17)%Z].
Definition pass0203 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(3)%Z;(-8)%Z] 2 (31)%Z (8)%Z)) [shift (-16)%Z;kill 31].
Definition pass0204 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1])
  None [shift (28)%Z].
Definition pass0205 : plan := Plan
  ([op1 1;op1 1])
  (Some (Recur [(-1)%Z] 1 (4)%Z (1)%Z)) [kill 4].
Definition pass0206 : plan := Plan
  ([op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 3;op1 1;op1 0;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [make 7].
Definition pass0207 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (74)%Z (16)%Z)) [shift (-27)%Z].
Definition pass0208 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ow;ov 2;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass0209 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (20)%Z (5)%Z)) [kill 20;shift (0)%Z].
Definition pass0210 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 9;make 5;shift (22)%Z].
Definition pass0211 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (88)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-66)%Z].
Definition pass0212 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (38)%Z;shift (26)%Z;shift (-12)%Z;make 23].
Definition pass0213 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (53)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 53;shift (-72)%Z].
Definition pass0214 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2])
  None [shift (105)%Z;shift (92)%Z;shift (145)%Z].
Definition pass0215 : plan := Plan
  ([ov 0;ov 2])
  (Some (Recur [(0)%Z;(-1)%Z;(0)%Z] 2 (4)%Z (1)%Z)) [shift (-30)%Z;kill 4;shift (-28)%Z].
Definition pass0216 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (13)%Z;shift (14)%Z].
Definition pass0217 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(-3)%Z;(-2)%Z] 2 (0)%Z (2)%Z)) [shift (-53)%Z;kill 0].
Definition pass0218 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1])
  None [shift (39)%Z].
Definition pass0219 : plan := Plan
  ([op1 1;op1 1])
  (Some (Recur [(-1)%Z] 1 (4)%Z (1)%Z)) [kill 4].
Definition pass0220 : plan := Plan
  ([op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [make 7].
Definition pass0221 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (66)%Z (16)%Z)) [shift (-29)%Z].
Definition pass0222 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass0223 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (19)%Z (5)%Z)) [kill 19;shift (0)%Z].
Definition pass0224 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 8;make 5;shift (22)%Z].
Definition pass0225 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (90)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-66)%Z].
Definition pass0226 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (37)%Z;shift (27)%Z;shift (-12)%Z;make 23].
Definition pass0227 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (53)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 53;shift (-72)%Z].
Definition pass0228 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (108)%Z;shift (95)%Z;shift (147)%Z].
Definition pass0229 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(0)%Z;(-1)%Z;(1)%Z] 2 (4)%Z (1)%Z)) [shift (-33)%Z;kill 4;shift (-16)%Z].
Definition pass0230 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0])
  None [shift (7)%Z;shift (18)%Z].
Definition pass0231 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0])
  (Some (Recur [(-5)%Z;(-3)%Z] 1 (14)%Z (5)%Z)) [kill 14;shift (-100)%Z].
Definition pass0232 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2] ++
[ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (75)%Z].
Definition pass0233 : plan := Plan
  ([ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(-3)%Z] 1 (9)%Z (3)%Z)) [kill 9].
Definition pass0234 : plan := Plan
  ([ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0])
  None [].
Definition pass0235 : plan := Plan
  ([ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0])
  (Some (Recur [] 0 (30)%Z (6)%Z)) [].
Definition pass0236 : plan := Plan
  ([ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ow;ov 2;ov 2;ov 0;ov 2;ov 2;ov 2;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0] ++
[ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [make 7].
Definition pass0237 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (78)%Z (16)%Z)) [shift (-27)%Z].
Definition pass0238 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass0239 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (19)%Z (5)%Z)) [kill 19;shift (0)%Z].
Definition pass0240 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 10;shift (22)%Z].
Definition pass0241 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (84)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass0242 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (40)%Z;shift (30)%Z;shift (-6)%Z].
Definition pass0243 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (67)%Z (20)%Z)) [shift (-22)%Z;shift (-22)%Z;kill 67].
Definition pass0244 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0])
  None [shift (52)%Z;shift (22)%Z;make 9].
Definition pass0245 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(4)%Z] 2 (19)%Z (5)%Z)) [shift (-17)%Z;kill 19;shift (0)%Z].
Definition pass0246 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (-5)%Z;make 9;shift (22)%Z].
Definition pass0247 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z;(0)%Z] 1 (19)%Z (5)%Z)) [kill 19;shift (0)%Z;shift (0)%Z].
Definition pass0248 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 5;shift (21)%Z;shift (0)%Z].
Definition pass0249 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z] 0 (82)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass0250 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0] ++
[ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (39)%Z;shift (30)%Z;shift (14)%Z;shift (-6)%Z].
Definition pass0251 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(0)%Z;(-20)%Z] 4 (71)%Z (20)%Z)) [shift (-38)%Z;shift (-38)%Z;shift (-88)%Z;kill 71].
Definition pass0252 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (76)%Z;shift (62)%Z;shift (12)%Z;make 23].
Definition pass0253 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (68)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 68;shift (-72)%Z].
Definition pass0254 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (112)%Z;shift (77)%Z;make 9;shift (156)%Z].
Definition pass0255 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(4)%Z;(0)%Z] 2 (17)%Z (5)%Z)) [shift (-8)%Z;kill 17;shift (-8)%Z;shift (-8)%Z].
Definition pass0256 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (20)%Z;make 5;shift (28)%Z;shift (8)%Z].
Definition pass0257 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z] 0 (96)%Z (20)%Z)) [shift (-8)%Z;shift (-8)%Z;shift (-9)%Z;shift (-24)%Z].
Definition pass0258 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (23)%Z;shift (18)%Z;shift (8)%Z;shift (3)%Z;make 9].
Definition pass0259 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(-5)%Z;(4)%Z] 4 (16)%Z (5)%Z)) [shift (-8)%Z;shift (-8)%Z;shift (-58)%Z;kill 16;shift (-8)%Z].
Definition pass0260 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (15)%Z;shift (10)%Z;shift (-20)%Z;make 24;make 13;shift (18)%Z].
Definition pass0261 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z;(10)%Z;(0)%Z] 3 (58)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 58;shift (-72)%Z;shift (-72)%Z;shift (-72)%Z].
Definition pass0262 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (109)%Z;shift (92)%Z;shift (150)%Z;shift (130)%Z;shift (80)%Z].
Definition pass0263 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(0)%Z;(-1)%Z;(0)%Z;(1)%Z;(0)%Z] 2 (4)%Z (1)%Z)) [shift (-30)%Z;kill 4;shift (-28)%Z;shift (-24)%Z;shift (-24)%Z].
Definition pass0264 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (13)%Z;shift (14)%Z;shift (47)%Z;shift (16)%Z].
Definition pass0265 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-3)%Z;(-2)%Z;(10)%Z;(0)%Z] 2 (0)%Z (2)%Z)) [shift (-57)%Z;kill 0;shift (-32)%Z;shift (-33)%Z].
Definition pass0266 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (39)%Z;shift (115)%Z;make 3;shift (40)%Z].
Definition pass0267 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(-1)%Z;(0)%Z;(1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-8)%Z;shift (-8)%Z;shift (-8)%Z].
Definition pass0268 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;shift (17)%Z;shift (18)%Z;shift (8)%Z].
Definition pass0269 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z] 0 (90)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass0270 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1] ++
[op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (39)%Z;shift (32)%Z;shift (14)%Z;shift (-6)%Z].
Definition pass0271 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(0)%Z;(-20)%Z] 4 (66)%Z (20)%Z)) [shift (-14)%Z;shift (-14)%Z;shift (-18)%Z;kill 66].
Definition pass0272 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1])
  None [shift (46)%Z;shift (34)%Z;shift (15)%Z].
Definition pass0273 : plan := Plan
  ([op1 1;op1 1])
  (Some (Recur [(0)%Z;(0)%Z;(-1)%Z] 3 (4)%Z (1)%Z)) [shift (0)%Z;shift (-17)%Z;kill 4].
Definition pass0274 : plan := Plan
  ([op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (1)%Z;shift (-5)%Z;make 9].
Definition pass0275 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(4)%Z] 2 (18)%Z (5)%Z)) [shift (-7)%Z;kill 18;shift (0)%Z].
Definition pass0276 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (-1)%Z;make 3;shift (20)%Z].
Definition pass0277 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(-1)%Z;(1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (0)%Z;shift (0)%Z].
Definition pass0278 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;shift (20)%Z;shift (0)%Z].
Definition pass0279 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (92)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass0280 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2] ++
[ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (40)%Z;shift (32)%Z;shift (-6)%Z].
Definition pass0281 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (73)%Z (20)%Z)) [shift (-22)%Z;shift (-22)%Z;kill 73].
Definition pass0282 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 2] ++
[ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (60)%Z;shift (19)%Z].
Definition pass0283 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(3)%Z;(-8)%Z] 2 (32)%Z (8)%Z)) [shift (-16)%Z;kill 32].
Definition pass0284 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1])
  None [shift (29)%Z].
Definition pass0285 : plan := Plan
  ([op1 1;op1 1])
  (Some (Recur [(-1)%Z] 1 (4)%Z (1)%Z)) [kill 4].
Definition pass0286 : plan := Plan
  ([op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [make 7].
Definition pass0287 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (72)%Z (16)%Z)) [shift (-27)%Z].
Definition pass0288 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 2;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass0289 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (19)%Z (5)%Z)) [kill 19;shift (0)%Z].
Definition pass0290 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 8;make 5;shift (20)%Z].
Definition pass0291 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (98)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass0292 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2] ++
[ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (42)%Z;shift (32)%Z;shift (-6)%Z].
Definition pass0293 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (77)%Z (20)%Z)) [shift (-22)%Z;shift (-22)%Z;kill 77].
Definition pass0294 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (62)%Z;shift (20)%Z].
Definition pass0295 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(3)%Z;(-8)%Z] 2 (27)%Z (8)%Z)) [shift (-16)%Z;kill 27].
Definition pass0296 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1])
  None [shift (25)%Z].
Definition pass0297 : plan := Plan
  ([op1 1;op1 1])
  (Some (Recur [(-1)%Z] 1 (4)%Z (1)%Z)) [kill 4].
Definition pass0298 : plan := Plan
  ([op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 3;op1 1;op1 0;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [make 7].
Definition pass0299 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (80)%Z (16)%Z)) [shift (-25)%Z].
Definition pass0300 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass0301 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (20)%Z (5)%Z)) [kill 20;shift (0)%Z].
Definition pass0302 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 8;make 5;shift (23)%Z].
Definition pass0303 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (96)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass0304 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2] ++
[ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (41)%Z;shift (32)%Z;shift (-6)%Z].
Definition pass0305 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (72)%Z (20)%Z)) [shift (-22)%Z;shift (-22)%Z;kill 72].
Definition pass0306 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (62)%Z;shift (16)%Z;make 21].
Definition pass0307 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(10)%Z] 2 (27)%Z (8)%Z)) [shift (-16)%Z;kill 27;shift (-16)%Z].
Definition pass0308 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0])
  None [shift (29)%Z;shift (66)%Z].
Definition pass0309 : plan := Plan
  ([ov 2;ov 0])
  (Some (Recur [(-1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-30)%Z].
Definition pass0310 : plan := Plan
  ([ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0])
  None [shift (17)%Z].
Definition pass0311 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0])
  (Some (Recur [(-3)%Z] 1 (7)%Z (3)%Z)) [kill 7].
Definition pass0312 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [make 7].
Definition pass0313 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (76)%Z (16)%Z)) [shift (-27)%Z].
Definition pass0314 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass0315 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (17)%Z (5)%Z)) [kill 17;shift (0)%Z].
Definition pass0316 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 12;shift (19)%Z].
Definition pass0317 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (84)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass0318 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (40)%Z;shift (30)%Z;shift (-6)%Z].
Definition pass0319 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (76)%Z (20)%Z)) [shift (-22)%Z;shift (-22)%Z;kill 76].
Definition pass0320 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (63)%Z;shift (16)%Z;make 21].
Definition pass0321 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(10)%Z] 2 (26)%Z (8)%Z)) [shift (-27)%Z;kill 26;shift (-24)%Z].
Definition pass0322 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9;shift (73)%Z].
Definition pass0323 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z;(0)%Z] 1 (18)%Z (5)%Z)) [kill 18;shift (0)%Z;shift (0)%Z].
Definition pass0324 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 12;shift (21)%Z;shift (0)%Z].
Definition pass0325 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z] 0 (98)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-16)%Z;shift (-40)%Z].
Definition pass0326 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (39)%Z;shift (31)%Z;shift (16)%Z;shift (6)%Z;make 21].
Definition pass0327 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(-10)%Z;(10)%Z] 4 (36)%Z (10)%Z)) [shift (-80)%Z;shift (-80)%Z;shift (-123)%Z;kill 36;shift (-80)%Z].
Definition pass0328 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2] ++
[ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0])
  None [shift (83)%Z;shift (75)%Z;shift (36)%Z;shift (62)%Z].
Definition pass0329 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(-15)%Z] 3 (51)%Z (20)%Z)) [shift (-196)%Z;shift (-196)%Z;kill 51;shift (-238)%Z].
Definition pass0330 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2] ++
[ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0] ++
[ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 0] ++
[ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (257)%Z;shift (216)%Z;shift (220)%Z].
Definition pass0331 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(10)%Z] 2 (28)%Z (8)%Z)) [shift (-16)%Z;kill 28;shift (-16)%Z].
Definition pass0332 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0])
  None [shift (29)%Z;shift (67)%Z].
Definition pass0333 : plan := Plan
  ([ov 2;ov 0])
  (Some (Recur [(-1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-58)%Z].
Definition pass0334 : plan := Plan
  ([ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [make 7;shift (16)%Z].
Definition pass0335 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(3)%Z;(-8)%Z] 2 (28)%Z (8)%Z)) [shift (-16)%Z;kill 28].
Definition pass0336 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1])
  None [shift (29)%Z].
Definition pass0337 : plan := Plan
  ([op1 1;op1 1])
  (Some (Recur [(-1)%Z] 1 (4)%Z (1)%Z)) [kill 4].
Definition pass0338 : plan := Plan
  ([op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [make 7].
Definition pass0339 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (72)%Z (16)%Z)) [shift (-27)%Z].
Definition pass0340 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 2;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass0341 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (20)%Z (5)%Z)) [kill 20;shift (0)%Z].
Definition pass0342 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 8;make 5;shift (23)%Z].
Definition pass0343 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (92)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass0344 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2] ++
[ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (42)%Z;shift (31)%Z;shift (-6)%Z].
Definition pass0345 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (72)%Z (20)%Z)) [shift (-22)%Z;shift (-22)%Z;kill 72].
Definition pass0346 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (60)%Z;shift (17)%Z;make 21].
Definition pass0347 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(10)%Z] 2 (29)%Z (8)%Z)) [shift (-16)%Z;kill 29;shift (-16)%Z].
Definition pass0348 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0])
  None [shift (30)%Z;shift (68)%Z].
Definition pass0349 : plan := Plan
  ([ov 2;ov 0])
  (Some (Recur [(-1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-30)%Z].
Definition pass0350 : plan := Plan
  ([ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0])
  None [shift (17)%Z].
Definition pass0351 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0])
  (Some (Recur [(-3)%Z] 1 (7)%Z (3)%Z)) [kill 7].
Definition pass0352 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [make 7].
Definition pass0353 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (80)%Z (16)%Z)) [shift (-25)%Z].
Definition pass0354 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass0355 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (19)%Z (5)%Z)) [kill 19;shift (0)%Z].
Definition pass0356 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 12;shift (21)%Z].
Definition pass0357 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (94)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass0358 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (40)%Z;shift (32)%Z;shift (-6)%Z].
Definition pass0359 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (74)%Z (20)%Z)) [shift (-22)%Z;shift (-22)%Z;kill 74].
Definition pass0360 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 2] ++
[ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1])
  None [shift (57)%Z;shift (39)%Z].
Definition pass0361 : plan := Plan
  ([op1 1;op1 1])
  (Some (Recur [(0)%Z;(-1)%Z] 2 (4)%Z (1)%Z)) [shift (-16)%Z;kill 4].
Definition pass0362 : plan := Plan
  ([op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (-5)%Z;make 9].
Definition pass0363 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (19)%Z (5)%Z)) [kill 19;shift (0)%Z].
Definition pass0364 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 10;shift (21)%Z].
Definition pass0365 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (86)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass0366 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1] ++
[op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (39)%Z;shift (31)%Z;shift (-6)%Z].
Definition pass0367 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (70)%Z (20)%Z)) [shift (-22)%Z;shift (-22)%Z;kill 70].
Definition pass0368 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1] ++
[op1 1])
  None [shift (55)%Z;shift (39)%Z].
Definition pass0369 : plan := Plan
  ([op1 1;op1 1])
  (Some (Recur [(0)%Z;(-1)%Z] 2 (4)%Z (1)%Z)) [shift (-16)%Z;kill 4].
Definition pass0370 : plan := Plan
  ([op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (-5)%Z;make 9].
Definition pass0371 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (18)%Z (5)%Z)) [kill 18;shift (0)%Z].
Definition pass0372 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 8;make 5;shift (21)%Z].
Definition pass0373 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (88)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass0374 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1] ++
[op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (41)%Z;shift (31)%Z;shift (-6)%Z].
Definition pass0375 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (74)%Z (20)%Z)) [shift (-22)%Z;shift (-27)%Z;kill 74].
Definition pass0376 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 2] ++
[ov 0;ov 2;ov 1;oz;op1 1;op1 0;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (56)%Z;shift (19)%Z;make 7].
Definition pass0377 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(3)%Z] 2 (19)%Z (5)%Z)) [shift (-28)%Z;kill 19;shift (-16)%Z].
Definition pass0378 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2])
  None [shift (11)%Z;shift (40)%Z].
Definition pass0379 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2])
  (Some (Recur [(-5)%Z;(3)%Z] 1 (18)%Z (5)%Z)) [kill 18;shift (-16)%Z].
Definition pass0380 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;shift (45)%Z].
Definition pass0381 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z] 0 (88)%Z (20)%Z)) [shift (-8)%Z;shift (-17)%Z].
Definition pass0382 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (22)%Z;shift (3)%Z;make 9].
Definition pass0383 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(4)%Z] 2 (19)%Z (5)%Z)) [shift (-17)%Z;kill 19;shift (0)%Z].
Definition pass0384 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (-5)%Z;make 9;shift (22)%Z].
Definition pass0385 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z;(0)%Z] 1 (19)%Z (5)%Z)) [kill 19;shift (0)%Z;shift (0)%Z].
Definition pass0386 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 11;shift (21)%Z;shift (0)%Z].
Definition pass0387 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z] 0 (86)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass0388 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1] ++
[op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (39)%Z;shift (31)%Z;shift (14)%Z;shift (-6)%Z].
Definition pass0389 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(0)%Z;(-20)%Z] 4 (63)%Z (20)%Z)) [shift (-38)%Z;shift (-38)%Z;shift (-88)%Z;kill 63].
Definition pass0390 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (74)%Z;shift (60)%Z;shift (12)%Z;make 23].
Definition pass0391 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (60)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 60;shift (-72)%Z].
Definition pass0392 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (109)%Z;shift (77)%Z;make 9;shift (133)%Z].
Definition pass0393 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(0)%Z;(-5)%Z;(4)%Z;(-4)%Z] 4 (13)%Z (4)%Z)) [shift (-16)%Z;shift (-62)%Z;shift (-16)%Z;kill 13].
Definition pass0394 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (14)%Z;shift (9)%Z;shift (36)%Z;make 5].
Definition pass0395 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(0)%Z;(3)%Z] 2 (16)%Z (5)%Z)) [shift (-39)%Z;kill 16;shift (-38)%Z;shift (-22)%Z].
Definition pass0396 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9;shift (20)%Z;shift (52)%Z].
Definition pass0397 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z;(-4)%Z;(3)%Z] 3 (15)%Z (4)%Z)) [shift (-87)%Z;shift (-40)%Z;kill 15;shift (-52)%Z].
Definition pass0398 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2] ++
[ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (33)%Z;shift (62)%Z;make 5;shift (30)%Z].
Definition pass0399 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(-5)%Z;(0)%Z;(3)%Z;(-8)%Z] 4 (26)%Z (8)%Z)) [shift (-71)%Z;shift (-38)%Z;shift (-38)%Z;kill 26].
Definition pass0400 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz] ++
[op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2])
  None [shift (33)%Z;shift (38)%Z;shift (44)%Z].
Definition pass0401 : plan := Plan
  ([ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(-5)%Z;(0)%Z;(-3)%Z] 3 (8)%Z (3)%Z)) [shift (-89)%Z;shift (-38)%Z;kill 8].
Definition pass0402 : plan := Plan
  ([ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2] ++
[ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 2;ov 2;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (33)%Z;shift (40)%Z;make 5].
Definition pass0403 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(0)%Z;(3)%Z] 1 (17)%Z (5)%Z)) [kill 17;shift (-148)%Z;shift (-78)%Z].
Definition pass0404 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 1;shift (52)%Z;shift (139)%Z].
Definition pass0405 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (69)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 69;shift (-72)%Z].
Definition pass0406 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0] ++
[ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0] ++
[ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (117)%Z;shift (76)%Z;shift (177)%Z].
Definition pass0407 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(10)%Z] 2 (29)%Z (8)%Z)) [shift (-16)%Z;kill 29;shift (-16)%Z].
Definition pass0408 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2])
  None [shift (28)%Z;shift (69)%Z].
Definition pass0409 : plan := Plan
  ([ov 0;ov 2])
  (Some (Recur [(-1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-46)%Z].
Definition pass0410 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [make 7;shift (8)%Z].
Definition pass0411 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(3)%Z;(-8)%Z] 2 (30)%Z (8)%Z)) [shift (-24)%Z;kill 30].
Definition pass0412 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz] ++
[op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (29)%Z].
Definition pass0413 : plan := Plan
  ([ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(-3)%Z] 1 (9)%Z (3)%Z)) [kill 9].
Definition pass0414 : plan := Plan
  ([ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2] ++
[ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 3;op1 1;op1 0;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0] ++
[ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [make 7].
Definition pass0415 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (66)%Z (16)%Z)) [shift (-29)%Z].
Definition pass0416 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass0417 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (18)%Z (5)%Z)) [kill 18;shift (0)%Z].
Definition pass0418 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 13;shift (21)%Z].
Definition pass0419 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (94)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass0420 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (40)%Z;shift (32)%Z;shift (-6)%Z].
Definition pass0421 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (74)%Z (20)%Z)) [shift (-22)%Z;shift (-27)%Z;kill 74].
Definition pass0422 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 2] ++
[ov 2;ov 2;ov 0;ov 2;ov 1;oz;op1 1;op1 0;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (58)%Z;shift (19)%Z;make 7].
Definition pass0423 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(3)%Z] 2 (17)%Z (5)%Z)) [shift (-33)%Z;kill 17;shift (-16)%Z].
Definition pass0424 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (11)%Z;make 9;shift (33)%Z].
Definition pass0425 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z;(0)%Z] 1 (19)%Z (5)%Z)) [kill 19;shift (0)%Z;shift (0)%Z].
Definition pass0426 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 8;make 5;shift (22)%Z;shift (0)%Z].
Definition pass0427 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z] 0 (88)%Z (20)%Z)) [shift (-8)%Z;shift (-8)%Z;shift (-9)%Z;shift (-24)%Z].
Definition pass0428 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (23)%Z;shift (17)%Z;shift (8)%Z;shift (3)%Z;make 9].
Definition pass0429 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(-5)%Z;(4)%Z] 4 (19)%Z (5)%Z)) [shift (-8)%Z;shift (-8)%Z;shift (-59)%Z;kill 19;shift (-8)%Z].
Definition pass0430 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (15)%Z;shift (10)%Z;shift (-20)%Z;make 24;make 13;shift (21)%Z].
Definition pass0431 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z;(10)%Z;(0)%Z] 3 (59)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 59;shift (-72)%Z;shift (-72)%Z;shift (-72)%Z].
Definition pass0432 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (105)%Z;shift (67)%Z;shift (142)%Z;shift (142)%Z;shift (72)%Z].
Definition pass0433 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(0)%Z;(10)%Z;(0)%Z] 2 (17)%Z (8)%Z)) [shift (-72)%Z;kill 17;shift (-73)%Z;shift (-72)%Z;shift (-72)%Z].
Definition pass0434 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (93)%Z;shift (80)%Z;shift (130)%Z;shift (80)%Z].
Definition pass0435 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(-1)%Z;(0)%Z;(1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-16)%Z;shift (-16)%Z;shift (-16)%Z].
Definition pass0436 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (22)%Z;shift (35)%Z;shift (16)%Z].
Definition pass0437 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (92)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass0438 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2] ++
[ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (41)%Z;shift (31)%Z;shift (-6)%Z].
Definition pass0439 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (70)%Z (20)%Z)) [shift (-14)%Z;shift (-14)%Z;kill 70].
Definition pass0440 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1])
  None [shift (47)%Z;shift (30)%Z].
Definition pass0441 : plan := Plan
  ([op1 1;op1 1])
  (Some (Recur [(0)%Z;(-1)%Z] 2 (4)%Z (1)%Z)) [shift (-16)%Z;kill 4].
Definition pass0442 : plan := Plan
  ([op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (-5)%Z;make 9].
Definition pass0443 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (19)%Z (5)%Z)) [kill 19;shift (0)%Z].
Definition pass0444 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 10;shift (21)%Z].
Definition pass0445 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (86)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass0446 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1] ++
[op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (39)%Z;shift (31)%Z;shift (-6)%Z].
Definition pass0447 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (62)%Z (20)%Z)) [shift (-14)%Z;shift (-14)%Z;kill 62].
Definition pass0448 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1])
  None [shift (44)%Z;shift (30)%Z].
Definition pass0449 : plan := Plan
  ([op1 1;op1 1])
  (Some (Recur [(0)%Z;(-1)%Z] 2 (4)%Z (1)%Z)) [shift (-17)%Z;kill 4].
Definition pass0450 : plan := Plan
  ([op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (-5)%Z;make 9].
Definition pass0451 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (19)%Z (5)%Z)) [kill 19;shift (0)%Z].
Definition pass0452 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 8;make 5;shift (22)%Z].
Definition pass0453 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (100)%Z (20)%Z)) [shift (-24)%Z;shift (-24)%Z;shift (-74)%Z].
Definition pass0454 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2] ++
[ov 0;ov 0;ov 0])
  None [shift (46)%Z;shift (36)%Z;shift (-4)%Z;make 23].
Definition pass0455 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (65)%Z (20)%Z)) [shift (-72)%Z;shift (-73)%Z;kill 65;shift (-72)%Z].
Definition pass0456 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (117)%Z;shift (72)%Z;make 21;shift (154)%Z].
Definition pass0457 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(10)%Z;(0)%Z] 2 (26)%Z (8)%Z)) [shift (-27)%Z;kill 26;shift (-24)%Z;shift (-24)%Z].
Definition pass0458 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9;shift (73)%Z;shift (24)%Z].
Definition pass0459 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z;(0)%Z;(0)%Z] 1 (17)%Z (5)%Z)) [kill 17;shift (0)%Z;shift (0)%Z;shift (0)%Z].
Definition pass0460 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 35;shift (19)%Z;shift (0)%Z;shift (0)%Z].
Definition pass0461 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z;(0)%Z] 0 (92)%Z (20)%Z)) [shift (-8)%Z;shift (-8)%Z;shift (-8)%Z;shift (-8)%Z;shift (-25)%Z].
Definition pass0462 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (22)%Z;shift (18)%Z;shift (8)%Z;shift (8)%Z;shift (3)%Z;make 9].
Definition pass0463 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(0)%Z;(-5)%Z;(4)%Z] 5 (18)%Z (5)%Z)) [shift (0)%Z;shift (0)%Z;shift (-1)%Z;shift (-6)%Z;kill 18;shift (0)%Z].
Definition pass0464 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (0)%Z;shift (0)%Z;shift (0)%Z;shift (-1)%Z;make 3;shift (19)%Z].
Definition pass0465 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(-1)%Z;(1)%Z;(0)%Z] 4 (4)%Z (1)%Z)) [shift (-40)%Z;shift (-40)%Z;shift (-93)%Z;kill 4;shift (-119)%Z;shift (-41)%Z].
Definition pass0466 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (49)%Z;shift (42)%Z;shift (12)%Z;make 23;shift (-8)%Z;make 110;shift (32)%Z].
Definition pass0467 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z;(-40)%Z;(50)%Z;(0)%Z] 5 (125)%Z (40)%Z)) [shift (-72)%Z;shift (-72)%Z;shift (-142)%Z;shift (-72)%Z;kill 125;shift (-72)%Z;shift (-73)%Z].
Definition pass0468 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (107)%Z;shift (98)%Z;shift (80)%Z;shift (140)%Z;shift (301)%Z;make 3;shift (80)%Z].
Definition pass0469 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(-1)%Z;(0)%Z;(1)%Z;(0)%Z] 4 (4)%Z (1)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-66)%Z;kill 4;shift (-16)%Z;shift (-16)%Z;shift (-16)%Z].
Definition pass0470 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (23)%Z;shift (18)%Z;shift (-12)%Z;make 23;shift (35)%Z;shift (20)%Z;shift (8)%Z].
Definition pass0471 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z;(10)%Z;(0)%Z;(0)%Z] 3 (62)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 62;shift (-72)%Z;shift (-72)%Z;shift (-72)%Z;shift (-72)%Z].
Definition pass0472 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (105)%Z;shift (68)%Z;shift (143)%Z;shift (143)%Z;shift (72)%Z;shift (72)%Z].
Definition pass0473 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(0)%Z;(10)%Z;(0)%Z;(0)%Z] 2 (17)%Z (8)%Z)) [shift (-72)%Z;kill 17;shift (-73)%Z;shift (-72)%Z;shift (-72)%Z;shift (-72)%Z].
Definition pass0474 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (93)%Z;shift (80)%Z;shift (129)%Z;shift (80)%Z;shift (80)%Z].
Definition pass0475 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(-1)%Z;(0)%Z;(1)%Z;(0)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-55)%Z;shift (-24)%Z;shift (-24)%Z;shift (-24)%Z].
Definition pass0476 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;shift (16)%Z;shift (78)%Z;shift (24)%Z;shift (24)%Z].
Definition pass0477 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(10)%Z;(0)%Z;(0)%Z] 2 (31)%Z (8)%Z)) [shift (-16)%Z;kill 31;shift (-16)%Z;shift (-16)%Z;shift (-16)%Z].
Definition pass0478 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (30)%Z;shift (71)%Z;shift (18)%Z;shift (16)%Z].
Definition pass0479 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(-1)%Z;(0)%Z;(1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-28)%Z;shift (-24)%Z;shift (-24)%Z].
Definition pass0480 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (17)%Z;shift (48)%Z;shift (20)%Z].
Definition pass0481 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-3)%Z;(8)%Z;(0)%Z] 1 (7)%Z (3)%Z)) [kill 7;shift (-4)%Z;shift (-5)%Z].
Definition pass0482 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (68)%Z;make 5;shift (8)%Z].
Definition pass0483 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (88)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-66)%Z].
Definition pass0484 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (36)%Z;shift (27)%Z;shift (-12)%Z;make 23].
Definition pass0485 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (55)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 55;shift (-72)%Z].
Definition pass0486 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2])
  None [shift (107)%Z;shift (93)%Z;shift (147)%Z].
Definition pass0487 : plan := Plan
  ([ov 0;ov 2])
  (Some (Recur [(0)%Z;(-1)%Z;(0)%Z] 2 (4)%Z (1)%Z)) [shift (-25)%Z;kill 4;shift (-21)%Z].
Definition pass0488 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (3)%Z;make 9;shift (4)%Z].
Definition pass0489 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(-5)%Z;(4)%Z;(-4)%Z] 3 (14)%Z (4)%Z)) [shift (-44)%Z;shift (-8)%Z;kill 14].
Definition pass0490 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (1)%Z;shift (28)%Z].
Definition pass0491 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(-5)%Z;(0)%Z] 1 (15)%Z (5)%Z)) [kill 15;shift (-78)%Z].
Definition pass0492 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0])
  None [make 11;make 8;shift (-6)%Z].
Definition pass0493 : plan := Plan
  ([ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (77)%Z (20)%Z)) [shift (-22)%Z;shift (-27)%Z;kill 77].
Definition pass0494 : plan := Plan
  ([ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 1;oz;op1 1;op1 0;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (56)%Z;shift (19)%Z;make 7].
Definition pass0495 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(3)%Z] 2 (20)%Z (5)%Z)) [shift (-19)%Z;kill 20;shift (-16)%Z].
Definition pass0496 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0])
  None [shift (15)%Z;shift (36)%Z].
Definition pass0497 : plan := Plan
  ([ov 2;ov 0])
  (Some (Recur [(-1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-47)%Z].
Definition pass0498 : plan := Plan
  ([ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [make 7;shift (8)%Z].
Definition pass0499 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(3)%Z;(-8)%Z] 2 (32)%Z (8)%Z)) [shift (-16)%Z;kill 32].
Definition pass0500 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1])
  None [shift (29)%Z].
Definition pass0501 : plan := Plan
  ([op1 1;op1 1])
  (Some (Recur [(-1)%Z] 1 (4)%Z (1)%Z)) [kill 4].
Definition pass0502 : plan := Plan
  ([op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [make 7].
Definition pass0503 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (80)%Z (16)%Z)) [shift (-25)%Z].
Definition pass0504 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass0505 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (17)%Z (5)%Z)) [kill 17;shift (0)%Z].
Definition pass0506 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 11;make 5;shift (20)%Z].
Definition pass0507 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (100)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass0508 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0] ++
[ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (41)%Z;shift (33)%Z;shift (-6)%Z].
Definition pass0509 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (69)%Z (20)%Z)) [shift (-22)%Z;shift (-22)%Z;kill 69].
Definition pass0510 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2] ++
[ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (61)%Z;shift (17)%Z].
Definition pass0511 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(3)%Z;(-8)%Z] 2 (27)%Z (8)%Z)) [shift (-33)%Z;kill 27].
Definition pass0512 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 1;oz;op1 1;op1 0;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 7].
Definition pass0513 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(3)%Z] 1 (16)%Z (5)%Z)) [kill 16;shift (-24)%Z].
Definition pass0514 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2])
  None [shift (45)%Z].
Definition pass0515 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2])
  (Some (Recur [(3)%Z] 0 (66)%Z (16)%Z)) [shift (-28)%Z].
Definition pass0516 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass0517 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (17)%Z (5)%Z)) [kill 17;shift (0)%Z].
Definition pass0518 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 12;shift (19)%Z].
Definition pass0519 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (86)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-66)%Z].
Definition pass0520 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (37)%Z;shift (26)%Z;shift (-12)%Z;make 23].
Definition pass0521 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (70)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 70;shift (-72)%Z].
Definition pass0522 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (107)%Z;shift (70)%Z;shift (149)%Z].
Definition pass0523 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(3)%Z;(-8)%Z;(0)%Z] 2 (20)%Z (8)%Z)) [shift (-72)%Z;kill 20;shift (-73)%Z].
Definition pass0524 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2])
  None [shift (93)%Z;shift (80)%Z].
Definition pass0525 : plan := Plan
  ([ov 0;ov 2])
  (Some (Recur [(-1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-27)%Z].
Definition pass0526 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0])
  None [shift (17)%Z].
Definition pass0527 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0])
  (Some (Recur [(-3)%Z] 1 (7)%Z (3)%Z)) [kill 7].
Definition pass0528 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0])
  None [].
Definition pass0529 : plan := Plan
  ([ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0])
  (Some (Recur [] 0 (26)%Z (6)%Z)) [].
Definition pass0530 : plan := Plan
  ([ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0] ++
[ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [make 7].
Definition pass0531 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (68)%Z (16)%Z)) [shift (-27)%Z].
Definition pass0532 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass0533 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (19)%Z (5)%Z)) [kill 19;shift (0)%Z].
Definition pass0534 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 12;make 5;shift (20)%Z].
Definition pass0535 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (94)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass0536 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (42)%Z;shift (31)%Z;shift (-6)%Z].
Definition pass0537 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (65)%Z (20)%Z)) [shift (-22)%Z;shift (-22)%Z;kill 65].
Definition pass0538 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (56)%Z;shift (19)%Z].
Definition pass0539 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(3)%Z;(-8)%Z] 2 (31)%Z (8)%Z)) [shift (-16)%Z;kill 31].
Definition pass0540 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1])
  None [shift (28)%Z].
Definition pass0541 : plan := Plan
  ([op1 1;op1 1])
  (Some (Recur [(-1)%Z] 1 (4)%Z (1)%Z)) [kill 4].
Definition pass0542 : plan := Plan
  ([op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 3;op1 1;op1 0;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [make 7].
Definition pass0543 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (72)%Z (16)%Z)) [shift (-27)%Z].
Definition pass0544 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 2;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass0545 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (18)%Z (5)%Z)) [kill 18;shift (0)%Z].
Definition pass0546 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 5;shift (19)%Z].
Definition pass0547 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (98)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass0548 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2] ++
[ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (42)%Z;shift (32)%Z;shift (-6)%Z].
Definition pass0549 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (60)%Z (20)%Z)) [shift (-14)%Z;shift (-23)%Z;kill 60].
Definition pass0550 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 1;oz;op1 1;op1 0;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0] ++
[ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (44)%Z;shift (11)%Z;make 7].
Definition pass0551 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(3)%Z] 2 (19)%Z (5)%Z)) [shift (-34)%Z;kill 19;shift (-16)%Z].
Definition pass0552 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (11)%Z;make 9;shift (35)%Z].
Definition pass0553 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z;(0)%Z] 1 (20)%Z (5)%Z)) [kill 20;shift (0)%Z;shift (0)%Z].
Definition pass0554 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 6;shift (21)%Z;shift (0)%Z].
Definition pass0555 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z] 0 (100)%Z (20)%Z)) [shift (-8)%Z;shift (-8)%Z;shift (-8)%Z;shift (-25)%Z].
Definition pass0556 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (24)%Z;shift (18)%Z;shift (8)%Z;shift (3)%Z;make 9].
Definition pass0557 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(-5)%Z;(4)%Z] 4 (17)%Z (5)%Z)) [shift (-8)%Z;shift (-8)%Z;shift (-60)%Z;kill 17;shift (-8)%Z].
Definition pass0558 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (14)%Z;shift (11)%Z;shift (-20)%Z;make 24;make 13;shift (20)%Z].
Definition pass0559 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z;(10)%Z;(0)%Z] 3 (54)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 54;shift (-72)%Z;shift (-72)%Z;shift (-72)%Z].
Definition pass0560 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (108)%Z;shift (91)%Z;shift (147)%Z;shift (129)%Z;shift (80)%Z].
Definition pass0561 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(0)%Z;(-1)%Z;(0)%Z;(1)%Z;(0)%Z] 2 (4)%Z (1)%Z)) [shift (-30)%Z;kill 4;shift (-28)%Z;shift (-24)%Z;shift (-24)%Z].
Definition pass0562 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (13)%Z;shift (14)%Z;shift (47)%Z;shift (16)%Z].
Definition pass0563 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-3)%Z;(-2)%Z;(10)%Z;(0)%Z] 2 (0)%Z (2)%Z)) [shift (-54)%Z;kill 0;shift (-32)%Z;shift (-33)%Z].
Definition pass0564 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (39)%Z;shift (111)%Z;make 3;shift (40)%Z].
Definition pass0565 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(-1)%Z;(0)%Z;(1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-8)%Z;shift (-8)%Z;shift (-8)%Z].
Definition pass0566 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;shift (17)%Z;shift (18)%Z;shift (8)%Z].
Definition pass0567 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z] 0 (98)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass0568 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2] ++
[ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (42)%Z;shift (32)%Z;shift (14)%Z;shift (-6)%Z].
Definition pass0569 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(0)%Z;(-20)%Z] 4 (64)%Z (20)%Z)) [shift (-14)%Z;shift (-14)%Z;shift (-39)%Z;kill 64].
Definition pass0570 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 1;oz;op1 1;op1 0;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0] ++
[ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (44)%Z;shift (34)%Z;shift (11)%Z;make 7].
Definition pass0571 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(-5)%Z;(3)%Z] 3 (20)%Z (5)%Z)) [shift (-16)%Z;shift (-32)%Z;kill 20;shift (-16)%Z].
Definition pass0572 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (22)%Z;shift (8)%Z;shift (54)%Z].
Definition pass0573 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(10)%Z] 2 (29)%Z (8)%Z)) [shift (-26)%Z;kill 29;shift (-24)%Z].
Definition pass0574 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9;shift (78)%Z].
Definition pass0575 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z;(0)%Z] 1 (17)%Z (5)%Z)) [kill 17;shift (0)%Z;shift (0)%Z].
Definition pass0576 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 12;shift (19)%Z;shift (0)%Z].
Definition pass0577 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z] 0 (98)%Z (20)%Z)) [shift (-8)%Z;shift (-8)%Z;shift (-9)%Z;shift (-24)%Z].
Definition pass0578 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (24)%Z;shift (18)%Z;shift (8)%Z;shift (3)%Z;make 9].
Definition pass0579 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(-5)%Z;(4)%Z] 4 (19)%Z (5)%Z)) [shift (-8)%Z;shift (-8)%Z;shift (-59)%Z;kill 19;shift (-8)%Z].
Definition pass0580 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (15)%Z;shift (10)%Z;shift (-20)%Z;make 24;make 13;shift (21)%Z].
Definition pass0581 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z;(10)%Z;(0)%Z] 3 (68)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 68;shift (-72)%Z;shift (-72)%Z;shift (-72)%Z].
Definition pass0582 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (112)%Z;shift (95)%Z;shift (160)%Z;shift (135)%Z;shift (80)%Z].
Definition pass0583 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(0)%Z;(-1)%Z;(0)%Z;(1)%Z;(0)%Z] 2 (4)%Z (1)%Z)) [shift (-16)%Z;kill 4;shift (-32)%Z;shift (-16)%Z;shift (-16)%Z].
Definition pass0584 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (22)%Z;shift (8)%Z;shift (47)%Z;shift (16)%Z].
Definition pass0585 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(10)%Z;(0)%Z] 2 (29)%Z (8)%Z)) [shift (-16)%Z;kill 29;shift (-16)%Z;shift (-17)%Z].
Definition pass0586 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (26)%Z;shift (67)%Z;make 3;shift (16)%Z].
Definition pass0587 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(-1)%Z;(0)%Z;(1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-16)%Z;shift (-16)%Z;shift (-16)%Z].
Definition pass0588 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (21)%Z;shift (35)%Z;shift (16)%Z].
Definition pass0589 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (82)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass0590 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0] ++
[ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (40)%Z;shift (30)%Z;shift (-6)%Z].
Definition pass0591 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (77)%Z (20)%Z)) [shift (-22)%Z;shift (-22)%Z;kill 77].
Definition pass0592 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (61)%Z;shift (20)%Z].
Definition pass0593 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(3)%Z;(-8)%Z] 2 (27)%Z (8)%Z)) [shift (-16)%Z;kill 27].
Definition pass0594 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1])
  None [shift (27)%Z].
Definition pass0595 : plan := Plan
  ([op1 1;op1 1])
  (Some (Recur [(-1)%Z] 1 (4)%Z (1)%Z)) [kill 4].
Definition pass0596 : plan := Plan
  ([op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [make 7].
Definition pass0597 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (70)%Z (16)%Z)) [shift (-27)%Z].
Definition pass0598 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass0599 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (18)%Z (5)%Z)) [kill 18;shift (0)%Z].
Definition pass0600 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 43;make 5;shift (18)%Z].
Definition pass0601 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (94)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass0602 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (42)%Z;shift (31)%Z;shift (-6)%Z].
Definition pass0603 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (59)%Z (20)%Z)) [shift (-14)%Z;shift (-14)%Z;kill 59].
Definition pass0604 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (42)%Z;shift (12)%Z;make 9].
Definition pass0605 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(4)%Z] 2 (19)%Z (5)%Z)) [shift (-8)%Z;kill 19;shift (0)%Z].
Definition pass0606 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (-1)%Z;make 3;shift (20)%Z].
Definition pass0607 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(-1)%Z;(1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-24)%Z;shift (-25)%Z].
Definition pass0608 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (23)%Z;make 15;shift (22)%Z].
Definition pass0609 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-3)%Z;(8)%Z;(0)%Z] 1 (8)%Z (3)%Z)) [kill 8;shift (-22)%Z;shift (-23)%Z].
Definition pass0610 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (62)%Z;make 15;shift (22)%Z].
Definition pass0611 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-3)%Z;(8)%Z;(0)%Z] 1 (9)%Z (3)%Z)) [kill 9;shift (-22)%Z;shift (-23)%Z].
Definition pass0612 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (66)%Z;make 15;shift (22)%Z].
Definition pass0613 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-3)%Z;(8)%Z;(0)%Z] 1 (8)%Z (3)%Z)) [kill 8;shift (2)%Z;shift (2)%Z].
Definition pass0614 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;shift (58)%Z;shift (0)%Z].
Definition pass0615 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (96)%Z (20)%Z)) [shift (-24)%Z;shift (-24)%Z;shift (-74)%Z].
Definition pass0616 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0] ++
[ov 0])
  None [shift (45)%Z;shift (36)%Z;shift (-4)%Z;make 23].
Definition pass0617 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (64)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 64;shift (-72)%Z].
Definition pass0618 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2] ++
[ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (111)%Z;shift (77)%Z;make 9;shift (136)%Z].
Definition pass0619 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(0)%Z;(-5)%Z;(4)%Z;(-4)%Z] 4 (13)%Z (4)%Z)) [shift (-16)%Z;shift (-63)%Z;shift (-16)%Z;kill 13].
Definition pass0620 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (14)%Z;shift (9)%Z;shift (36)%Z;make 5].
Definition pass0621 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(0)%Z;(3)%Z] 2 (15)%Z (5)%Z)) [shift (-32)%Z;kill 15;shift (-45)%Z;shift (-22)%Z].
Definition pass0622 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (22)%Z;make 5;shift (20)%Z;shift (55)%Z].
Definition pass0623 : plan := Plan
  ([ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-2)%Z;(2)%Z;(-4)%Z;(3)%Z] 3 (16)%Z (4)%Z)) [shift (-29)%Z;shift (-16)%Z;kill 16;shift (-16)%Z].
Definition pass0624 : plan := Plan
  ([ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (15)%Z;shift (25)%Z;shift (40)%Z].
Definition pass0625 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(-1)%Z;(-1)%Z;(2)%Z] 2 (4)%Z (1)%Z)) [shift (-30)%Z;kill 4;shift (-8)%Z].
Definition pass0626 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2])
  None [shift (3)%Z;shift (35)%Z].
Definition pass0627 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2])
  (Some (Recur [(-5)%Z;(3)%Z] 1 (19)%Z (5)%Z)) [kill 19;shift (-40)%Z].
Definition pass0628 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2] ++
[ov 2;ov 2;ov 0;ov 2;ov 0])
  None [shift (47)%Z].
Definition pass0629 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0])
  (Some (Recur [(-3)%Z] 1 (7)%Z (3)%Z)) [kill 7].
Definition pass0630 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [make 7].
Definition pass0631 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (72)%Z (16)%Z)) [shift (-27)%Z].
Definition pass0632 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 2;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass0633 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (20)%Z (5)%Z)) [kill 20;shift (0)%Z].
Definition pass0634 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 8;make 5;shift (23)%Z].
Definition pass0635 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (96)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass0636 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2] ++
[ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (41)%Z;shift (32)%Z;shift (-6)%Z].
Definition pass0637 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (60)%Z (20)%Z)) [shift (-22)%Z;shift (-24)%Z;kill 60].
Definition pass0638 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (58)%Z;shift (16)%Z;make 21].
Definition pass0639 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(10)%Z] 2 (25)%Z (8)%Z)) [shift (-8)%Z;kill 25;shift (-8)%Z].
Definition pass0640 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0])
  None [shift (20)%Z;shift (55)%Z].
Definition pass0641 : plan := Plan
  ([ov 2;ov 0])
  (Some (Recur [(-1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-28)%Z].
Definition pass0642 : plan := Plan
  ([ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0])
  None [shift (17)%Z].
Definition pass0643 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0])
  (Some (Recur [(-3)%Z] 1 (8)%Z (3)%Z)) [kill 8].
Definition pass0644 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [make 7].
Definition pass0645 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (74)%Z (16)%Z)) [shift (-27)%Z].
Definition pass0646 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ow;ov 2;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass0647 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (19)%Z (5)%Z)) [kill 19;shift (0)%Z].
Definition pass0648 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 5;shift (20)%Z].
Definition pass0649 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (90)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-66)%Z].
Definition pass0650 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (37)%Z;shift (27)%Z;shift (-12)%Z;make 23].
Definition pass0651 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (59)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 59;shift (-72)%Z].
Definition pass0652 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2])
  None [shift (109)%Z;shift (93)%Z;shift (150)%Z].
Definition pass0653 : plan := Plan
  ([ov 0;ov 2])
  (Some (Recur [(0)%Z;(-1)%Z;(0)%Z] 2 (4)%Z (1)%Z)) [shift (-24)%Z;kill 4;shift (-21)%Z].
Definition pass0654 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (3)%Z;make 9;shift (4)%Z].
Definition pass0655 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(-5)%Z;(4)%Z;(-4)%Z] 3 (13)%Z (4)%Z)) [shift (-63)%Z;shift (-16)%Z;kill 13].
Definition pass0656 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (9)%Z;shift (36)%Z;make 5].
Definition pass0657 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(0)%Z;(3)%Z] 1 (17)%Z (5)%Z)) [kill 17;shift (-211)%Z;shift (-78)%Z].
Definition pass0658 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0])
  None [make 41;make 1;shift (52)%Z;shift (185)%Z].
Definition pass0659 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (66)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 66;shift (-72)%Z].
Definition pass0660 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (116)%Z;shift (75)%Z;shift (176)%Z].
Definition pass0661 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(10)%Z] 2 (28)%Z (8)%Z)) [shift (-16)%Z;kill 28;shift (-16)%Z].
Definition pass0662 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2])
  None [shift (27)%Z;shift (69)%Z].
Definition pass0663 : plan := Plan
  ([ov 0;ov 2])
  (Some (Recur [(-1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-32)%Z].
Definition pass0664 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2])
  None [shift (19)%Z].
Definition pass0665 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(-3)%Z] 1 (8)%Z (3)%Z)) [kill 8].
Definition pass0666 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [make 7].
Definition pass0667 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (72)%Z (16)%Z)) [shift (-27)%Z].
Definition pass0668 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 2;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass0669 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (18)%Z (5)%Z)) [kill 18;shift (0)%Z].
Definition pass0670 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 5;shift (19)%Z].
Definition pass0671 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (94)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass0672 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (42)%Z;shift (31)%Z;shift (-6)%Z].
Definition pass0673 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (76)%Z (20)%Z)) [shift (-22)%Z;shift (-25)%Z;kill 76].
Definition pass0674 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 1;oz;op1 1;op1 0;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (54)%Z;shift (19)%Z;make 7].
Definition pass0675 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(3)%Z] 2 (16)%Z (5)%Z)) [shift (-22)%Z;kill 16;shift (-16)%Z].
Definition pass0676 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2])
  None [shift (15)%Z;shift (40)%Z].
Definition pass0677 : plan := Plan
  ([ov 0;ov 2])
  (Some (Recur [(-1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-30)%Z].
Definition pass0678 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0])
  None [shift (17)%Z].
Definition pass0679 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0])
  (Some (Recur [(-3)%Z] 1 (9)%Z (3)%Z)) [kill 9].
Definition pass0680 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2] ++
[ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [make 7].
Definition pass0681 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (76)%Z (16)%Z)) [shift (-27)%Z].
Definition pass0682 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass0683 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (16)%Z (5)%Z)) [kill 16;shift (0)%Z].
Definition pass0684 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 5;shift (19)%Z].
Definition pass0685 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (82)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass0686 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0] ++
[ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (40)%Z;shift (30)%Z;shift (-6)%Z].
Definition pass0687 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (64)%Z (20)%Z)) [shift (-14)%Z;shift (-14)%Z;kill 64].
Definition pass0688 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (43)%Z;shift (13)%Z;make 9].
Definition pass0689 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(4)%Z] 2 (20)%Z (5)%Z)) [shift (-16)%Z;kill 20;shift (0)%Z].
Definition pass0690 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (-5)%Z;make 9;shift (23)%Z].
Definition pass0691 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z;(0)%Z] 1 (17)%Z (5)%Z)) [kill 17;shift (0)%Z;shift (0)%Z].
Definition pass0692 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 5;shift (18)%Z;shift (0)%Z].
Definition pass0693 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z] 0 (84)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-16)%Z;shift (-68)%Z].
Definition pass0694 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0])
  None [shift (38)%Z;shift (27)%Z;shift (8)%Z;shift (-12)%Z;make 24;make 13].
Definition pass0695 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(0)%Z;(-20)%Z;(15)%Z;(10)%Z] 4 (60)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;shift (-112)%Z;kill 60;shift (-72)%Z;shift (-72)%Z].
Definition pass0696 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (111)%Z;shift (99)%Z;shift (52)%Z;shift (174)%Z;shift (139)%Z].
Definition pass0697 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z;(10)%Z] 3 (71)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 71;shift (-72)%Z;shift (-72)%Z].
Definition pass0698 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (113)%Z;shift (96)%Z;shift (159)%Z;shift (136)%Z].
Definition pass0699 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(0)%Z;(-1)%Z;(0)%Z;(1)%Z] 2 (4)%Z (1)%Z)) [shift (-25)%Z;kill 4;shift (-21)%Z;shift (-8)%Z].
Definition pass0700 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (3)%Z;make 9;shift (4)%Z;shift (32)%Z].
Definition pass0701 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z;(-4)%Z;(4)%Z] 3 (15)%Z (4)%Z)) [shift (-53)%Z;shift (-16)%Z;kill 15;shift (-16)%Z].
Definition pass0702 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0])
  None [shift (7)%Z;shift (35)%Z;shift (27)%Z].
Definition pass0703 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0])
  (Some (Recur [(-5)%Z;(0)%Z;(-3)%Z] 1 (13)%Z (5)%Z)) [kill 13;shift (-204)%Z;shift (-196)%Z].
Definition pass0704 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2] ++
[ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0] ++
[ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [make 0;make 0;shift (84)%Z;shift (89)%Z].
Definition pass0705 : plan := Plan
  ([ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(-15)%Z] 3 (44)%Z (20)%Z)) [shift (-207)%Z;shift (-204)%Z;kill 44;shift (-232)%Z].
Definition pass0706 : plan := Plan
  ([ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0] ++
[ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2] ++
[ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (255)%Z;shift (214)%Z;shift (220)%Z].
Definition pass0707 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(10)%Z] 2 (26)%Z (8)%Z)) [shift (-16)%Z;kill 26;shift (-16)%Z].
Definition pass0708 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0])
  None [shift (28)%Z;shift (65)%Z].
Definition pass0709 : plan := Plan
  ([ov 2;ov 0])
  (Some (Recur [(-1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-16)%Z].
Definition pass0710 : plan := Plan
  ([ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;shift (26)%Z].
Definition pass0711 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z] 0 (98)%Z (20)%Z)) [shift (-8)%Z;shift (-15)%Z].
Definition pass0712 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (24)%Z;shift (3)%Z;make 9].
Definition pass0713 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(4)%Z] 2 (16)%Z (5)%Z)) [shift (-8)%Z;kill 16;shift (0)%Z].
Definition pass0714 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (-1)%Z;make 3;shift (18)%Z].
Definition pass0715 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(-1)%Z;(1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-16)%Z;shift (-17)%Z].
Definition pass0716 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (32)%Z;make 9;shift (16)%Z].
Definition pass0717 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (96)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-66)%Z].
Definition pass0718 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0] ++
[ov 0])
  None [shift (38)%Z;shift (27)%Z;shift (-12)%Z;make 23].
Definition pass0719 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (72)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 72;shift (-72)%Z].
Definition pass0720 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (113)%Z;shift (79)%Z;make 9;shift (159)%Z].
Definition pass0721 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(4)%Z;(0)%Z] 2 (17)%Z (5)%Z)) [shift (-17)%Z;kill 17;shift (0)%Z;shift (0)%Z].
Definition pass0722 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (-5)%Z;make 9;shift (20)%Z;shift (0)%Z].
Definition pass0723 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z;(0)%Z;(0)%Z] 1 (18)%Z (5)%Z)) [kill 18;shift (0)%Z;shift (0)%Z;shift (0)%Z].
Definition pass0724 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 8;make 5;shift (21)%Z;shift (0)%Z;shift (0)%Z].
Definition pass0725 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z;(0)%Z] 0 (94)%Z (20)%Z)) [shift (-8)%Z;shift (-8)%Z;shift (-8)%Z;shift (-9)%Z;shift (-24)%Z].
Definition pass0726 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (24)%Z;shift (17)%Z;shift (8)%Z;shift (8)%Z;shift (3)%Z;make 9].
Definition pass0727 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(0)%Z;(-5)%Z;(4)%Z] 5 (19)%Z (5)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-16)%Z;shift (-68)%Z;kill 19;shift (-16)%Z].
Definition pass0728 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (23)%Z;shift (19)%Z;shift (8)%Z;shift (-12)%Z;make 26;make 13;shift (28)%Z].
Definition pass0729 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(0)%Z;(-20)%Z;(15)%Z;(10)%Z;(0)%Z] 4 (56)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;shift (-112)%Z;kill 56;shift (-72)%Z;shift (-72)%Z;shift (-72)%Z].
Definition pass0730 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (111)%Z;shift (98)%Z;shift (52)%Z;shift (171)%Z;shift (137)%Z;shift (72)%Z].
Definition pass0731 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z;(10)%Z;(0)%Z] 3 (62)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 62;shift (-72)%Z;shift (-72)%Z;shift (-72)%Z].
Definition pass0732 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (110)%Z;shift (91)%Z;make 3;shift (152)%Z;shift (131)%Z;shift (80)%Z].
Definition pass0733 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(0)%Z;(-1)%Z;(1)%Z;(0)%Z;(0)%Z;(0)%Z] 2 (4)%Z (1)%Z)) [shift (-7)%Z;kill 4;shift (-2)%Z;shift (-2)%Z;shift (-2)%Z;shift (-2)%Z].
Definition pass0734 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (1)%Z;shift (12)%Z;shift (6)%Z;shift (2)%Z;shift (2)%Z].
Definition pass0735 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(-1)%Z;(0)%Z;(1)%Z;(0)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-24)%Z;shift (-24)%Z;shift (-24)%Z;shift (-24)%Z].
Definition pass0736 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (29)%Z;shift (50)%Z;shift (24)%Z;shift (24)%Z].
Definition pass0737 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z] 0 (98)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-16)%Z;shift (-66)%Z].
Definition pass0738 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0] ++
[ov 0;ov 0])
  None [shift (39)%Z;shift (27)%Z;shift (8)%Z;shift (-12)%Z;make 23].
Definition pass0739 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(0)%Z;(-20)%Z;(15)%Z] 4 (71)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;shift (-76)%Z;kill 71;shift (-72)%Z].
Definition pass0740 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2])
  None [shift (112)%Z;shift (101)%Z;shift (79)%Z;shift (159)%Z].
Definition pass0741 : plan := Plan
  ([ov 0;ov 2])
  (Some (Recur [(0)%Z;(0)%Z;(-1)%Z;(0)%Z] 3 (4)%Z (1)%Z)) [shift (-8)%Z;shift (-25)%Z;kill 4;shift (-21)%Z].
Definition pass0742 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (9)%Z;shift (3)%Z;make 9;shift (4)%Z].
Definition pass0743 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(0)%Z;(-5)%Z;(4)%Z;(-4)%Z] 4 (13)%Z (4)%Z)) [shift (-16)%Z;shift (-62)%Z;shift (-16)%Z;kill 13].
Definition pass0744 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (14)%Z;shift (9)%Z;shift (36)%Z;make 5].
Definition pass0745 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(0)%Z;(3)%Z] 2 (14)%Z (5)%Z)) [shift (-52)%Z;kill 14;shift (-87)%Z;shift (-38)%Z].
Definition pass0746 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0])
  None [shift (26)%Z;make 25;shift (12)%Z;shift (82)%Z].
Definition pass0747 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0])
  (Some (Recur [(-6)%Z;(16)%Z;(-20)%Z;(15)%Z] 3 (54)%Z (20)%Z)) [shift (-98)%Z;shift (-72)%Z;kill 54;shift (-72)%Z].
Definition pass0748 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (69)%Z;shift (135)%Z;shift (159)%Z].
Definition pass0749 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-3)%Z;(-2)%Z;(10)%Z] 2 (0)%Z (2)%Z)) [shift (-56)%Z;kill 0;shift (-32)%Z].
Definition pass0750 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 2])
  None [shift (39)%Z;shift (119)%Z].
Definition pass0751 : plan := Plan
  ([ov 0;ov 2])
  (Some (Recur [(-1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-30)%Z].
Definition pass0752 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0])
  None [shift (17)%Z].
Definition pass0753 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0])
  (Some (Recur [(-3)%Z] 1 (9)%Z (3)%Z)) [kill 9].
Definition pass0754 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 3;op1 1;op1 0;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [make 7].
Definition pass0755 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (66)%Z (16)%Z)) [shift (-29)%Z].
Definition pass0756 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass0757 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (20)%Z (5)%Z)) [kill 20;shift (0)%Z].
Definition pass0758 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 8;make 5;shift (21)%Z].
Definition pass0759 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (84)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-66)%Z].
Definition pass0760 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (36)%Z;shift (26)%Z;shift (-12)%Z;make 23].
Definition pass0761 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (72)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 72;shift (-72)%Z].
Definition pass0762 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (113)%Z;shift (79)%Z;make 9;shift (159)%Z].
Definition pass0763 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(4)%Z;(0)%Z] 2 (17)%Z (5)%Z)) [shift (-16)%Z;kill 17;shift (0)%Z;shift (0)%Z].
Definition pass0764 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (-5)%Z;make 9;shift (20)%Z;shift (0)%Z].
Definition pass0765 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z;(0)%Z;(0)%Z] 1 (18)%Z (5)%Z)) [kill 18;shift (0)%Z;shift (0)%Z;shift (0)%Z].
Definition pass0766 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 8;make 5;shift (19)%Z;shift (0)%Z;shift (0)%Z].
Definition pass0767 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z;(0)%Z] 0 (94)%Z (20)%Z)) [shift (-8)%Z;shift (-8)%Z;shift (-8)%Z;shift (-9)%Z;shift (-24)%Z].
Definition pass0768 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (24)%Z;shift (17)%Z;shift (8)%Z;shift (8)%Z;shift (3)%Z;make 9].
Definition pass0769 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(0)%Z;(-5)%Z;(4)%Z] 5 (19)%Z (5)%Z)) [shift (-8)%Z;shift (-8)%Z;shift (-8)%Z;shift (-59)%Z;kill 19;shift (-8)%Z].
Definition pass0770 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (14)%Z;shift (11)%Z;shift (0)%Z;shift (-20)%Z;make 24;make 13;shift (21)%Z].
Definition pass0771 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(0)%Z;(-20)%Z;(15)%Z;(10)%Z;(0)%Z] 4 (65)%Z (20)%Z)) [shift (-212)%Z;shift (-212)%Z;shift (-262)%Z;kill 65;shift (-231)%Z;shift (-212)%Z;shift (-212)%Z].
Definition pass0772 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (258)%Z;shift (241)%Z;shift (192)%Z;make 23;shift (172)%Z;shift (382)%Z;shift (212)%Z].
Definition pass0773 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z;(-40)%Z;(50)%Z;(0)%Z] 5 (115)%Z (40)%Z)) [shift (-72)%Z;shift (-72)%Z;shift (-137)%Z;shift (-72)%Z;kill 115;shift (-72)%Z;shift (-73)%Z].
Definition pass0774 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (104)%Z;shift (98)%Z;shift (80)%Z;shift (137)%Z;shift (289)%Z;make 3;shift (80)%Z].
Definition pass0775 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(-1)%Z;(0)%Z;(1)%Z;(0)%Z] 4 (4)%Z (1)%Z)) [shift (-80)%Z;shift (-80)%Z;shift (-120)%Z;kill 4;shift (-109)%Z;shift (-80)%Z;shift (-80)%Z].
Definition pass0776 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (68)%Z;shift (64)%Z;shift (36)%Z;shift (41)%Z;shift (146)%Z;shift (56)%Z].
Definition pass0777 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(-15)%Z;(40)%Z;(0)%Z] 3 (41)%Z (20)%Z)) [shift (-104)%Z;shift (-104)%Z;kill 41;shift (-172)%Z;shift (-104)%Z;shift (-104)%Z].
Definition pass0778 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (156)%Z;shift (124)%Z;make 9;shift (124)%Z;shift (326)%Z;shift (128)%Z].
Definition pass0779 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(4)%Z;(-4)%Z;(4)%Z;(0)%Z] 4 (14)%Z (4)%Z)) [shift (-24)%Z;shift (-62)%Z;shift (-24)%Z;kill 14;shift (-24)%Z;shift (-25)%Z].
Definition pass0780 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (22)%Z;shift (17)%Z;shift (44)%Z;shift (34)%Z;make 15;shift (22)%Z].
Definition pass0781 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(0)%Z;(-3)%Z;(8)%Z;(0)%Z] 4 (10)%Z (3)%Z)) [shift (-78)%Z;shift (-128)%Z;shift (-78)%Z;kill 10;shift (-78)%Z;shift (-79)%Z].
Definition pass0782 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (78)%Z;shift (73)%Z;shift (78)%Z;shift (143)%Z;make 3;shift (78)%Z].
Definition pass0783 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(0)%Z;(3)%Z;(2)%Z;(0)%Z] 2 (17)%Z (5)%Z)) [shift (-39)%Z;kill 17;shift (-38)%Z;shift (-22)%Z;shift (-22)%Z;shift (-22)%Z].
Definition pass0784 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9;shift (20)%Z;shift (54)%Z;shift (43)%Z;shift (24)%Z].
Definition pass0785 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z;(-4)%Z;(3)%Z;(2)%Z;(0)%Z] 3 (15)%Z (4)%Z)) [shift (-87)%Z;shift (-40)%Z;kill 15;shift (-52)%Z;shift (-40)%Z;shift (-40)%Z].
Definition pass0786 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (33)%Z;shift (62)%Z;make 5;shift (30)%Z;shift (91)%Z;shift (38)%Z].
Definition pass0787 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(0)%Z;(3)%Z;(-8)%Z;(10)%Z;(0)%Z] 4 (28)%Z (8)%Z)) [shift (-46)%Z;shift (-22)%Z;shift (-22)%Z;kill 28;shift (-22)%Z;shift (-23)%Z].
Definition pass0788 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (24)%Z;shift (24)%Z;shift (34)%Z;shift (76)%Z;make 3;shift (24)%Z].
Definition pass0789 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(-1)%Z;(0)%Z;(1)%Z;(0)%Z] 3 (4)%Z (1)%Z)) [shift (-39)%Z;shift (-16)%Z;kill 4;shift (-16)%Z;shift (-16)%Z;shift (-16)%Z].
Definition pass0790 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (9)%Z;shift (14)%Z;make 5;shift (25)%Z;shift (26)%Z;shift (14)%Z].
Definition pass0791 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(0)%Z;(3)%Z;(2)%Z;(0)%Z;(0)%Z] 1 (14)%Z (5)%Z)) [kill 14;shift (-108)%Z;shift (-38)%Z;shift (-38)%Z;shift (-38)%Z;shift (-38)%Z].
Definition pass0792 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 1;shift (12)%Z;shift (97)%Z;shift (74)%Z;shift (32)%Z;shift (32)%Z].
Definition pass0793 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z;(10)%Z;(0)%Z;(0)%Z] 3 (71)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 71;shift (-72)%Z;shift (-72)%Z;shift (-72)%Z;shift (-72)%Z].
Definition pass0794 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (118)%Z;shift (76)%Z;shift (179)%Z;shift (134)%Z;shift (80)%Z;shift (80)%Z].
Definition pass0795 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(10)%Z;(0)%Z;(0)%Z;(0)%Z] 2 (29)%Z (8)%Z)) [shift (-16)%Z;kill 29;shift (-16)%Z;shift (-16)%Z;shift (-16)%Z;shift (-16)%Z].
Definition pass0796 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (27)%Z;shift (69)%Z;shift (20)%Z;shift (16)%Z;shift (16)%Z].
Definition pass0797 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(-1)%Z;(0)%Z;(1)%Z;(0)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-24)%Z;shift (-24)%Z;shift (-24)%Z;shift (-24)%Z].
Definition pass0798 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (29)%Z;shift (50)%Z;shift (24)%Z;shift (24)%Z].
Definition pass0799 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z] 0 (100)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass0800 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0] ++
[ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (42)%Z;shift (32)%Z;shift (14)%Z;shift (-6)%Z].
Definition pass0801 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(0)%Z;(-20)%Z] 4 (78)%Z (20)%Z)) [shift (-22)%Z;shift (-22)%Z;shift (-26)%Z;kill 78].
Definition pass0802 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1])
  None [shift (57)%Z;shift (45)%Z;shift (23)%Z].
Definition pass0803 : plan := Plan
  ([op1 1;op1 1])
  (Some (Recur [(0)%Z;(0)%Z;(-1)%Z] 3 (4)%Z (1)%Z)) [shift (0)%Z;shift (-17)%Z;kill 4].
Definition pass0804 : plan := Plan
  ([op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (1)%Z;shift (-5)%Z;make 9].
Definition pass0805 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(4)%Z] 2 (18)%Z (5)%Z)) [shift (-7)%Z;kill 18;shift (0)%Z].
Definition pass0806 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (-1)%Z;make 3;shift (20)%Z].
Definition pass0807 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(-1)%Z;(1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (0)%Z;shift (0)%Z].
Definition pass0808 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 8;make 5;shift (10)%Z;shift (0)%Z].
Definition pass0809 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z] 0 (88)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass0810 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1] ++
[op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (41)%Z;shift (31)%Z;shift (14)%Z;shift (-6)%Z].
Definition pass0811 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(0)%Z;(-20)%Z] 4 (65)%Z (20)%Z)) [shift (-22)%Z;shift (-22)%Z;shift (-43)%Z;kill 65].
Definition pass0812 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (58)%Z;shift (46)%Z;shift (14)%Z].
Definition pass0813 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(3)%Z;(2)%Z;(-10)%Z] 3 (36)%Z (10)%Z)) [shift (-16)%Z;shift (-30)%Z;kill 36].
Definition pass0814 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 1;oz;op1 1;op1 0;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (32)%Z;shift (11)%Z;make 7].
Definition pass0815 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(3)%Z] 2 (20)%Z (5)%Z)) [shift (-19)%Z;kill 20;shift (-16)%Z].
Definition pass0816 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2])
  None [shift (15)%Z;shift (35)%Z].
Definition pass0817 : plan := Plan
  ([ov 0;ov 2])
  (Some (Recur [(-1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-32)%Z].
Definition pass0818 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2])
  None [shift (19)%Z].
Definition pass0819 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(-3)%Z] 1 (10)%Z (3)%Z)) [kill 10].
Definition pass0820 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0] ++
[ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [make 7].
Definition pass0821 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (76)%Z (16)%Z)) [shift (-27)%Z].
Definition pass0822 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass0823 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (16)%Z (5)%Z)) [kill 16;shift (0)%Z].
Definition pass0824 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 5;shift (19)%Z].
Definition pass0825 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (82)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass0826 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0] ++
[ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (40)%Z;shift (30)%Z;shift (-6)%Z].
Definition pass0827 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (64)%Z (20)%Z)) [shift (-14)%Z;shift (-14)%Z;kill 64].
Definition pass0828 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (43)%Z;shift (13)%Z;make 9].
Definition pass0829 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(4)%Z] 2 (20)%Z (5)%Z)) [shift (-16)%Z;kill 20;shift (0)%Z].
Definition pass0830 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (-5)%Z;make 9;shift (23)%Z].
Definition pass0831 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z;(0)%Z] 1 (17)%Z (5)%Z)) [kill 17;shift (0)%Z;shift (0)%Z].
Definition pass0832 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 5;shift (18)%Z;shift (0)%Z].
Definition pass0833 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z] 0 (84)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-16)%Z;shift (-68)%Z].
Definition pass0834 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0])
  None [shift (38)%Z;shift (27)%Z;shift (8)%Z;shift (-12)%Z;make 24;make 13].
Definition pass0835 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(0)%Z;(-20)%Z;(15)%Z;(10)%Z] 4 (60)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;shift (-112)%Z;kill 60;shift (-72)%Z;shift (-72)%Z].
Definition pass0836 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (111)%Z;shift (99)%Z;shift (52)%Z;shift (174)%Z;shift (139)%Z].
Definition pass0837 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z;(10)%Z] 3 (71)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 71;shift (-72)%Z;shift (-72)%Z].
Definition pass0838 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (113)%Z;shift (96)%Z;shift (159)%Z;shift (136)%Z].
Definition pass0839 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(0)%Z;(-1)%Z;(0)%Z;(1)%Z] 2 (4)%Z (1)%Z)) [shift (-25)%Z;kill 4;shift (-21)%Z;shift (-8)%Z].
Definition pass0840 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (3)%Z;make 9;shift (4)%Z;shift (32)%Z].
Definition pass0841 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z;(-4)%Z;(4)%Z] 3 (15)%Z (4)%Z)) [shift (-53)%Z;shift (-16)%Z;kill 15;shift (-16)%Z].
Definition pass0842 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0])
  None [shift (7)%Z;shift (35)%Z;shift (27)%Z].
Definition pass0843 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0])
  (Some (Recur [(-5)%Z;(0)%Z;(-3)%Z] 1 (13)%Z (5)%Z)) [kill 13;shift (-204)%Z;shift (-196)%Z].
Definition pass0844 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2] ++
[ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0] ++
[ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [make 0;make 0;shift (84)%Z;shift (89)%Z].
Definition pass0845 : plan := Plan
  ([ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(-15)%Z] 3 (44)%Z (20)%Z)) [shift (-207)%Z;shift (-204)%Z;kill 44;shift (-232)%Z].
Definition pass0846 : plan := Plan
  ([ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0] ++
[ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2] ++
[ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (255)%Z;shift (214)%Z;shift (220)%Z].
Definition pass0847 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(10)%Z] 2 (26)%Z (8)%Z)) [shift (-16)%Z;kill 26;shift (-16)%Z].
Definition pass0848 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0])
  None [shift (28)%Z;shift (65)%Z].
Definition pass0849 : plan := Plan
  ([ov 2;ov 0])
  (Some (Recur [(-1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-16)%Z].
Definition pass0850 : plan := Plan
  ([ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;shift (26)%Z].
Definition pass0851 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z] 0 (100)%Z (20)%Z)) [shift (-8)%Z;shift (-15)%Z].
Definition pass0852 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (24)%Z;shift (3)%Z;make 9].
Definition pass0853 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(4)%Z] 2 (17)%Z (5)%Z)) [shift (-17)%Z;kill 17;shift (0)%Z].
Definition pass0854 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (-5)%Z;make 9;shift (20)%Z].
Definition pass0855 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z;(0)%Z] 1 (17)%Z (5)%Z)) [kill 17;shift (0)%Z;shift (0)%Z].
Definition pass0856 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 13;shift (20)%Z;shift (0)%Z].
Definition pass0857 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z] 0 (90)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-16)%Z;shift (-66)%Z].
Definition pass0858 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (36)%Z;shift (27)%Z;shift (8)%Z;shift (-12)%Z;make 23].
Definition pass0859 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(0)%Z;(-20)%Z;(15)%Z] 4 (71)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;shift (-112)%Z;kill 71;shift (-72)%Z].
Definition pass0860 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (116)%Z;shift (101)%Z;shift (52)%Z;shift (181)%Z].
Definition pass0861 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (65)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 65;shift (-72)%Z].
Definition pass0862 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (110)%Z;shift (78)%Z;make 9;shift (154)%Z].
Definition pass0863 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(4)%Z;(0)%Z] 2 (19)%Z (5)%Z)) [shift (-8)%Z;kill 19;shift (0)%Z;shift (0)%Z].
Definition pass0864 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (-1)%Z;make 3;shift (21)%Z;shift (0)%Z].
Definition pass0865 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(-1)%Z;(1)%Z;(0)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (0)%Z;shift (0)%Z;shift (0)%Z].
Definition pass0866 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;shift (18)%Z;shift (0)%Z;shift (0)%Z].
Definition pass0867 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z] 0 (82)%Z (20)%Z)) [shift (-8)%Z;shift (-8)%Z;shift (-8)%Z;shift (-25)%Z].
Definition pass0868 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (22)%Z;shift (16)%Z;shift (8)%Z;shift (3)%Z;make 9].
Definition pass0869 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(-5)%Z;(4)%Z] 4 (17)%Z (5)%Z)) [shift (-8)%Z;shift (-8)%Z;shift (-58)%Z;kill 17;shift (-8)%Z].
Definition pass0870 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (14)%Z;shift (11)%Z;shift (-20)%Z;make 25;make 13;shift (19)%Z].
Definition pass0871 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z;(10)%Z;(0)%Z] 3 (56)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 56;shift (-72)%Z;shift (-72)%Z;shift (-72)%Z].
Definition pass0872 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (108)%Z;shift (93)%Z;shift (149)%Z;shift (129)%Z;shift (80)%Z].
Definition pass0873 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(0)%Z;(-1)%Z;(0)%Z;(1)%Z;(0)%Z] 2 (4)%Z (1)%Z)) [shift (-24)%Z;kill 4;shift (-21)%Z;shift (-8)%Z;shift (-8)%Z].
Definition pass0874 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (3)%Z;make 9;shift (4)%Z;shift (32)%Z;shift (8)%Z].
Definition pass0875 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z;(-4)%Z;(4)%Z;(0)%Z] 3 (13)%Z (4)%Z)) [shift (-61)%Z;shift (-24)%Z;kill 13;shift (-24)%Z;shift (-25)%Z].
Definition pass0876 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (17)%Z;shift (43)%Z;shift (33)%Z;make 15;shift (22)%Z].
Definition pass0877 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(0)%Z;(-3)%Z;(8)%Z;(0)%Z] 1 (14)%Z (5)%Z)) [kill 14;shift (-193)%Z;shift (-188)%Z;shift (-126)%Z;shift (-126)%Z].
Definition pass0878 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 0;make 0;shift (84)%Z;shift (89)%Z;shift (276)%Z;shift (104)%Z].
Definition pass0879 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(-15)%Z;(40)%Z;(0)%Z] 3 (51)%Z (20)%Z)) [shift (-114)%Z;shift (-119)%Z;kill 51;shift (-179)%Z;shift (-104)%Z;shift (-104)%Z].
Definition pass0880 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (160)%Z;shift (125)%Z;make 9;shift (124)%Z;shift (349)%Z;shift (128)%Z].
Definition pass0881 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(4)%Z;(-4)%Z;(4)%Z;(0)%Z] 2 (19)%Z (5)%Z)) [shift (-8)%Z;kill 19;shift (0)%Z;shift (-35)%Z;shift (0)%Z;shift (0)%Z].
Definition pass0882 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (-1)%Z;make 3;shift (20)%Z;shift (-2)%Z;shift (39)%Z;shift (0)%Z].
Definition pass0883 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(-1)%Z;(1)%Z;(0)%Z;(-2)%Z;(2)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-8)%Z;shift (-9)%Z;shift (-72)%Z;shift (-8)%Z;shift (-8)%Z].
Definition pass0884 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (32)%Z;make 5;shift (8)%Z;shift (-2)%Z;shift (74)%Z;shift (8)%Z].
Definition pass0885 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(-10)%Z;(10)%Z;(0)%Z] 4 (31)%Z (10)%Z)) [shift (-128)%Z;shift (-128)%Z;shift (-172)%Z;kill 31;shift (-128)%Z;shift (-129)%Z].
Definition pass0886 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (132)%Z;shift (121)%Z;shift (84)%Z;shift (103)%Z;make 57;shift (104)%Z].
Definition pass0887 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(-15)%Z;(40)%Z;(0)%Z] 3 (52)%Z (20)%Z)) [shift (-104)%Z;shift (-104)%Z;kill 52;shift (-179)%Z;shift (-104)%Z;shift (-104)%Z].
Definition pass0888 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (159)%Z;shift (126)%Z;make 9;shift (124)%Z;shift (347)%Z;shift (128)%Z].
Definition pass0889 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(4)%Z;(-4)%Z;(4)%Z;(0)%Z] 2 (17)%Z (5)%Z)) [shift (-8)%Z;kill 17;shift (-8)%Z;shift (-74)%Z;shift (-8)%Z;shift (-8)%Z].
Definition pass0890 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (23)%Z;make 5;shift (28)%Z;shift (-2)%Z;shift (78)%Z;shift (8)%Z].
Definition pass0891 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(-10)%Z;(10)%Z;(0)%Z] 4 (40)%Z (10)%Z)) [shift (-128)%Z;shift (-128)%Z;shift (-172)%Z;kill 40;shift (-128)%Z;shift (-129)%Z].
Definition pass0892 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (135)%Z;shift (123)%Z;shift (84)%Z;shift (112)%Z;make 57;shift (104)%Z].
Definition pass0893 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(-15)%Z;(40)%Z;(0)%Z] 3 (53)%Z (20)%Z)) [shift (-196)%Z;shift (-196)%Z;kill 53;shift (-259)%Z;shift (-196)%Z;shift (-196)%Z].
Definition pass0894 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (251)%Z;shift (235)%Z;shift (220)%Z;shift (432)%Z;shift (220)%Z].
Definition pass0895 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(0)%Z;(-1)%Z;(0)%Z;(1)%Z;(0)%Z] 2 (4)%Z (1)%Z)) [shift (-25)%Z;kill 4;shift (-9)%Z;shift (-8)%Z;shift (-8)%Z].
Definition pass0896 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (3)%Z;make 9;shift (8)%Z;shift (19)%Z;shift (8)%Z].
Definition pass0897 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z;(0)%Z;(0)%Z;(0)%Z] 1 (20)%Z (5)%Z)) [kill 20;shift (0)%Z;shift (0)%Z;shift (0)%Z;shift (0)%Z].
Definition pass0898 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 10;make 5;shift (21)%Z;shift (0)%Z;shift (0)%Z;shift (0)%Z].
Definition pass0899 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z;(0)%Z;(0)%Z] 0 (94)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-16)%Z;shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass0900 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (42)%Z;shift (31)%Z;shift (14)%Z;shift (14)%Z;shift (14)%Z;shift (-6)%Z].
Definition pass0901 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(0)%Z;(0)%Z;(0)%Z;(-20)%Z] 6 (69)%Z (20)%Z)) [shift (-22)%Z;shift (-22)%Z;shift (-22)%Z;shift (-22)%Z;shift (-43)%Z;kill 69].
Definition pass0902 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2] ++
[ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (60)%Z;shift (47)%Z;shift (24)%Z;shift (24)%Z;shift (14)%Z].
Definition pass0903 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z;(-10)%Z] 5 (32)%Z (10)%Z)) [shift (-8)%Z;shift (-8)%Z;shift (-9)%Z;shift (-32)%Z;kill 32].
Definition pass0904 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 1;oz;op1 1;op1 0;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (22)%Z;shift (18)%Z;shift (8)%Z;shift (3)%Z;make 7].
Definition pass0905 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(-5)%Z;(3)%Z] 4 (17)%Z (5)%Z)) [shift (-40)%Z;shift (-40)%Z;shift (-82)%Z;kill 17;shift (-40)%Z].
Definition pass0906 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2])
  None [shift (45)%Z;shift (41)%Z;shift (12)%Z;shift (80)%Z].
Definition pass0907 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (55)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 55;shift (-72)%Z].
Definition pass0908 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (112)%Z;shift (73)%Z;shift (168)%Z].
Definition pass0909 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(10)%Z] 2 (25)%Z (8)%Z)) [shift (-16)%Z;kill 25;shift (-16)%Z].
Definition pass0910 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2])
  None [shift (26)%Z;shift (64)%Z].
Definition pass0911 : plan := Plan
  ([ov 0;ov 2])
  (Some (Recur [(-1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-24)%Z].
Definition pass0912 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2])
  None [shift (29)%Z].
Definition pass0913 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2])
  (Some (Recur [(3)%Z] 0 (68)%Z (16)%Z)) [shift (-27)%Z].
Definition pass0914 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass0915 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (20)%Z (5)%Z)) [kill 20;shift (0)%Z].
Definition pass0916 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 35;make 5;shift (20)%Z].
Definition pass0917 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (88)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass0918 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1] ++
[op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (41)%Z;shift (31)%Z;shift (-6)%Z].
Definition pass0919 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (73)%Z (20)%Z)) [shift (-22)%Z;shift (-22)%Z;kill 73].
Definition pass0920 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 2] ++
[ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (60)%Z;shift (19)%Z].
Definition pass0921 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(3)%Z;(-8)%Z] 2 (31)%Z (8)%Z)) [shift (-16)%Z;kill 31].
Definition pass0922 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1])
  None [shift (26)%Z].
Definition pass0923 : plan := Plan
  ([op1 1;op1 1])
  (Some (Recur [(-1)%Z] 1 (4)%Z (1)%Z)) [kill 4].
Definition pass0924 : plan := Plan
  ([op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [make 7].
Definition pass0925 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (78)%Z (16)%Z)) [shift (-27)%Z].
Definition pass0926 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass0927 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (16)%Z (5)%Z)) [kill 16;shift (0)%Z].
Definition pass0928 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 9;make 5;shift (17)%Z].
Definition pass0929 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (88)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-66)%Z].
Definition pass0930 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (36)%Z;shift (27)%Z;shift (-12)%Z;make 23].
Definition pass0931 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (56)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 56;shift (-72)%Z].
Definition pass0932 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (108)%Z;shift (76)%Z;make 9;shift (147)%Z].
Definition pass0933 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(4)%Z;(0)%Z] 2 (17)%Z (5)%Z)) [shift (-17)%Z;kill 17;shift (0)%Z;shift (0)%Z].
Definition pass0934 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (-5)%Z;make 9;shift (20)%Z;shift (0)%Z].
Definition pass0935 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z;(0)%Z;(0)%Z] 1 (16)%Z (5)%Z)) [kill 16;shift (0)%Z;shift (0)%Z;shift (0)%Z].
Definition pass0936 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 35;make 5;shift (17)%Z;shift (0)%Z;shift (0)%Z].
Definition pass0937 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z;(0)%Z] 0 (100)%Z (20)%Z)) [shift (-8)%Z;shift (-8)%Z;shift (-8)%Z;shift (-9)%Z;shift (-24)%Z].
Definition pass0938 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (23)%Z;shift (19)%Z;shift (8)%Z;shift (8)%Z;shift (3)%Z;make 9].
Definition pass0939 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(0)%Z;(-5)%Z;(4)%Z] 5 (17)%Z (5)%Z)) [shift (-8)%Z;shift (-8)%Z;shift (-8)%Z;shift (-62)%Z;kill 17;shift (-8)%Z].
Definition pass0940 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (18)%Z;shift (10)%Z;shift (0)%Z;shift (-20)%Z;make 23;make 18;shift (19)%Z].
Definition pass0941 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(0)%Z;(-20)%Z;(15)%Z;(10)%Z;(0)%Z] 4 (62)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;shift (-116)%Z;kill 62;shift (-72)%Z;shift (-72)%Z;shift (-72)%Z].
Definition pass0942 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (113)%Z;shift (100)%Z;shift (52)%Z;shift (174)%Z;shift (144)%Z;shift (72)%Z].
Definition pass0943 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z;(10)%Z;(0)%Z] 3 (66)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 66;shift (-72)%Z;shift (-72)%Z;shift (-72)%Z].
Definition pass0944 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (111)%Z;shift (94)%Z;shift (156)%Z;shift (134)%Z;shift (80)%Z].
Definition pass0945 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(0)%Z;(-1)%Z;(0)%Z;(1)%Z;(0)%Z] 2 (4)%Z (1)%Z)) [shift (-30)%Z;kill 4;shift (-28)%Z;shift (-24)%Z;shift (-24)%Z].
Definition pass0946 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (13)%Z;shift (15)%Z;shift (47)%Z;shift (16)%Z].
Definition pass0947 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-3)%Z;(-2)%Z;(10)%Z;(0)%Z] 2 (0)%Z (2)%Z)) [shift (-55)%Z;kill 0;shift (-32)%Z;shift (-33)%Z].
Definition pass0948 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (39)%Z;shift (112)%Z;make 3;shift (40)%Z].
Definition pass0949 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(-1)%Z;(0)%Z;(1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-16)%Z;shift (-16)%Z;shift (-16)%Z].
Definition pass0950 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (22)%Z;shift (34)%Z;shift (16)%Z].
Definition pass0951 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (88)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-66)%Z].
Definition pass0952 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (38)%Z;shift (26)%Z;shift (-12)%Z;make 23].
Definition pass0953 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (61)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 61;shift (-72)%Z].
Definition pass0954 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2])
  None [shift (109)%Z;shift (93)%Z;shift (151)%Z].
Definition pass0955 : plan := Plan
  ([ov 0;ov 2])
  (Some (Recur [(0)%Z;(-1)%Z;(0)%Z] 2 (4)%Z (1)%Z)) [shift (-25)%Z;kill 4;shift (-21)%Z].
Definition pass0956 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (3)%Z;make 9;shift (4)%Z].
Definition pass0957 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(-5)%Z;(4)%Z;(-4)%Z] 3 (14)%Z (4)%Z)) [shift (-63)%Z;shift (-16)%Z;kill 14].
Definition pass0958 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (9)%Z;shift (37)%Z;make 5].
Definition pass0959 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(0)%Z;(3)%Z] 1 (16)%Z (5)%Z)) [kill 16;shift (-106)%Z;shift (-38)%Z].
Definition pass0960 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 8;make 1;shift (12)%Z;shift (97)%Z].
Definition pass0961 : plan := Plan
  ([ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (72)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 72;shift (-72)%Z].
Definition pass0962 : plan := Plan
  ([ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2])
  None [shift (114)%Z;shift (95)%Z;shift (160)%Z].
Definition pass0963 : plan := Plan
  ([ov 0;ov 2])
  (Some (Recur [(0)%Z;(-1)%Z;(0)%Z] 2 (4)%Z (1)%Z)) [shift (-24)%Z;kill 4;shift (-21)%Z].
Definition pass0964 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (3)%Z;make 9;shift (4)%Z].
Definition pass0965 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(-5)%Z;(4)%Z;(-4)%Z] 1 (19)%Z (5)%Z)) [kill 19;shift (0)%Z;shift (-69)%Z].
Definition pass0966 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [make 7;make 10;shift (21)%Z;shift (-10)%Z].
Definition pass0967 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(-10)%Z] 4 (31)%Z (10)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-59)%Z;kill 31].
Definition pass0968 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2] ++
[ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (40)%Z;shift (32)%Z;shift (-6)%Z].
Definition pass0969 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (65)%Z (20)%Z)) [shift (-14)%Z;shift (-14)%Z;kill 65].
Definition pass0970 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 1;oz;op1 1;op1 0;ov 3;oz;op1 1;op1 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0])
  None [shift (45)%Z;shift (30)%Z].
Definition pass0971 : plan := Plan
  ([ov 2;ov 0])
  (Some (Recur [(0)%Z;(-1)%Z] 2 (4)%Z (1)%Z)) [shift (-5)%Z;kill 4].
Definition pass0972 : plan := Plan
  ([ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1])
  None [shift (-1)%Z].
Definition pass0973 : plan := Plan
  ([op1 1;op1 1])
  (Some (Recur [(-1)%Z] 1 (4)%Z (1)%Z)) [kill 4].
Definition pass0974 : plan := Plan
  ([op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 3;op1 1;op1 0;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [make 7].
Definition pass0975 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (66)%Z (16)%Z)) [shift (-29)%Z].
Definition pass0976 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass0977 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (17)%Z (5)%Z)) [kill 17;shift (0)%Z].
Definition pass0978 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 83;shift (18)%Z].
Definition pass0979 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (86)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-66)%Z].
Definition pass0980 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (37)%Z;shift (26)%Z;shift (-12)%Z;make 23].
Definition pass0981 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (57)%Z (20)%Z)) [shift (-72)%Z;shift (-74)%Z;kill 57;shift (-72)%Z].
Definition pass0982 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (113)%Z;shift (72)%Z;make 21;shift (148)%Z].
Definition pass0983 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(10)%Z;(0)%Z] 2 (29)%Z (8)%Z)) [shift (-25)%Z;kill 29;shift (-24)%Z;shift (-24)%Z].
Definition pass0984 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9;shift (76)%Z;shift (24)%Z].
Definition pass0985 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z;(0)%Z;(0)%Z] 1 (20)%Z (5)%Z)) [kill 20;shift (0)%Z;shift (0)%Z;shift (0)%Z].
Definition pass0986 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 8;make 5;shift (21)%Z;shift (0)%Z;shift (0)%Z].
Definition pass0987 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z;(0)%Z] 0 (86)%Z (20)%Z)) [shift (-8)%Z;shift (-8)%Z;shift (-8)%Z;shift (-8)%Z;shift (-25)%Z].
Definition pass0988 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (23)%Z;shift (16)%Z;shift (8)%Z;shift (8)%Z;shift (3)%Z;make 9].
Definition pass0989 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(0)%Z;(-5)%Z;(4)%Z] 5 (17)%Z (5)%Z)) [shift (0)%Z;shift (0)%Z;shift (-1)%Z;shift (-15)%Z;kill 17;shift (0)%Z].
Definition pass0990 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (1)%Z;shift (0)%Z;shift (0)%Z;shift (-5)%Z;make 9;shift (20)%Z].
Definition pass0991 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(-5)%Z;(4)%Z;(0)%Z] 4 (18)%Z (5)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-68)%Z;kill 18;shift (-16)%Z;shift (-16)%Z].
Definition pass0992 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (23)%Z;shift (19)%Z;shift (-12)%Z;make 26;make 13;shift (27)%Z;shift (8)%Z].
Definition pass0993 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z;(10)%Z;(0)%Z;(0)%Z] 3 (53)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 53;shift (-72)%Z;shift (-72)%Z;shift (-72)%Z;shift (-72)%Z].
Definition pass0994 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (107)%Z;shift (75)%Z;make 9;shift (146)%Z;shift (125)%Z;shift (80)%Z;shift (80)%Z].
Definition pass0995 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(4)%Z;(0)%Z;(0)%Z;(0)%Z;(0)%Z] 2 (20)%Z (5)%Z)) [shift (-23)%Z;kill 20;shift (-16)%Z;shift (-16)%Z;shift (-16)%Z;shift (-16)%Z;shift (-16)%Z].
Definition pass0996 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (11)%Z;make 15;shift (36)%Z;shift (14)%Z;shift (14)%Z;shift (14)%Z;shift (14)%Z].
Definition pass0997 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-3)%Z;(8)%Z;(0)%Z;(0)%Z;(0)%Z;(0)%Z;(0)%Z] 1 (9)%Z (3)%Z)) [kill 9;shift (-22)%Z;shift (-23)%Z;shift (-22)%Z;shift (-22)%Z;shift (-22)%Z;shift (-22)%Z].
Definition pass0998 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (64)%Z;make 15;shift (22)%Z;shift (22)%Z;shift (22)%Z;shift (22)%Z;shift (22)%Z].
Definition pass0999 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-3)%Z;(8)%Z;(0)%Z;(0)%Z;(0)%Z;(0)%Z;(0)%Z] 1 (10)%Z (3)%Z)) [kill 10;shift (-6)%Z;shift (-7)%Z;shift (-6)%Z;shift (-6)%Z;shift (-6)%Z;shift (-6)%Z].
Definition pass1000 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (74)%Z;make 5;shift (8)%Z;shift (8)%Z;shift (8)%Z;shift (8)%Z;shift (8)%Z].
Definition pass1001 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z;(0)%Z;(0)%Z;(0)%Z] 0 (98)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-16)%Z;shift (-16)%Z;shift (-16)%Z;shift (-16)%Z;shift (-66)%Z].
Definition pass1002 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0] ++
[ov 0;ov 0])
  None [shift (39)%Z;shift (27)%Z;shift (8)%Z;shift (8)%Z;shift (8)%Z;shift (8)%Z;shift (-12)%Z;make 23].
Definition pass1003 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(0)%Z;(0)%Z;(0)%Z;(0)%Z;(-20)%Z;(15)%Z] 7 (55)%Z (20)%Z)) [shift (-212)%Z;shift (-212)%Z;shift (-212)%Z;shift (-212)%Z;shift (-212)%Z;shift (-262)%Z;kill 55;shift (-238)%Z].
Definition pass1004 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2] ++
[ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2] ++
[ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (254)%Z;shift (240)%Z;shift (212)%Z;shift (212)%Z;shift (212)%Z;shift (192)%Z;make 23;shift (172)%Z].
Definition pass1005 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(6)%Z;(4)%Z;(0)%Z;(0)%Z;(0)%Z;(-20)%Z;(15)%Z;(-40)%Z] 8 (152)%Z (40)%Z)) [shift (-72)%Z;shift (-72)%Z;shift (-72)%Z;shift (-72)%Z;shift (-72)%Z;shift (-155)%Z;shift (-72)%Z;kill 152].
Definition pass1006 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2] ++
[ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2] ++
[ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2] ++
[ov 2;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1])
  None [shift (109)%Z;shift (102)%Z;shift (80)%Z;shift (80)%Z;shift (80)%Z;shift (80)%Z;shift (154)%Z].
Definition pass1007 : plan := Plan
  ([op1 1;op1 1])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(0)%Z;(0)%Z;(0)%Z;(-1)%Z] 7 (4)%Z (1)%Z)) [shift (-8)%Z;shift (-8)%Z;shift (-8)%Z;shift (-8)%Z;shift (-8)%Z;shift (-57)%Z;kill 4].
Definition pass1008 : plan := Plan
  ([op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0])
  None [shift (15)%Z;shift (9)%Z;shift (0)%Z;shift (0)%Z;shift (0)%Z;shift (-20)%Z;make 23].
Definition pass1009 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(0)%Z;(0)%Z;(0)%Z;(-20)%Z;(15)%Z] 6 (62)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;shift (-72)%Z;shift (-72)%Z;shift (-76)%Z;kill 62;shift (-72)%Z].
Definition pass1010 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0] ++
[ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2])
  None [shift (110)%Z;shift (99)%Z;shift (80)%Z;shift (80)%Z;shift (79)%Z;shift (152)%Z].
Definition pass1011 : plan := Plan
  ([ov 0;ov 2])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(0)%Z;(-1)%Z;(0)%Z] 5 (4)%Z (1)%Z)) [shift (-8)%Z;shift (-8)%Z;shift (-9)%Z;shift (-24)%Z;kill 4;shift (-21)%Z].
Definition pass1012 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (9)%Z;shift (8)%Z;shift (8)%Z;shift (3)%Z;make 9;shift (4)%Z].
Definition pass1013 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(-5)%Z;(4)%Z;(-4)%Z] 6 (13)%Z (4)%Z)) [shift (-8)%Z;shift (-8)%Z;shift (-8)%Z;shift (-43)%Z;shift (-8)%Z;kill 13].
Definition pass1014 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (6)%Z;shift (6)%Z;shift (6)%Z;shift (1)%Z;shift (27)%Z].
Definition pass1015 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(-5)%Z;(0)%Z] 4 (17)%Z (5)%Z)) [shift (-22)%Z;shift (-22)%Z;shift (-113)%Z;kill 17;shift (-247)%Z].
Definition pass1016 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2])
  None [shift (27)%Z;shift (18)%Z;shift (-40)%Z;make 38;make 17;shift (-100)%Z].
Definition pass1017 : plan := Plan
  ([ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1] ++
[op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2] ++
[ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2])
  (Some (Recur [(12)%Z;(8)%Z;(-40)%Z;(30)%Z;(20)%Z;(-100)%Z] 6 (309)%Z (100)%Z)) [shift (-104)%Z;shift (-104)%Z;shift (-280)%Z;shift (-104)%Z;shift (-104)%Z;kill 309].
Definition pass1018 : plan := Plan
  ([ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1] ++
[op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2] ++
[ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1] ++
[op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2] ++
[ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1] ++
[op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2] ++
[ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1] ++
[op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2] ++
[ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1] ++
[op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2] ++
[ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1] ++
[op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2] ++
[ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2] ++
[ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2] ++
[ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (184)%Z;shift (164)%Z;shift (100)%Z;shift (283)%Z;shift (86)%Z].
Definition pass1019 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z;(-40)%Z] 5 (119)%Z (40)%Z)) [shift (-72)%Z;shift (-72)%Z;shift (-139)%Z;shift (-72)%Z;kill 119].
Definition pass1020 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2] ++
[ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2] ++
[ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1])
  None [shift (105)%Z;shift (98)%Z;shift (80)%Z;shift (140)%Z].
Definition pass1021 : plan := Plan
  ([op1 1;op1 1])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(-1)%Z] 4 (4)%Z (1)%Z)) [shift (-8)%Z;shift (-8)%Z;shift (-55)%Z;kill 4].
Definition pass1022 : plan := Plan
  ([op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (16)%Z;shift (8)%Z;shift (-20)%Z;make 23].
Definition pass1023 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (63)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 63;shift (-72)%Z].
Definition pass1024 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2])
  None [shift (109)%Z;shift (95)%Z;shift (153)%Z].
Definition pass1025 : plan := Plan
  ([ov 0;ov 2])
  (Some (Recur [(0)%Z;(-1)%Z;(0)%Z] 2 (4)%Z (1)%Z)) [shift (-25)%Z;kill 4;shift (-21)%Z].
Definition pass1026 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (3)%Z;make 9;shift (4)%Z].
Definition pass1027 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(-5)%Z;(4)%Z;(-4)%Z] 3 (15)%Z (4)%Z)) [shift (-65)%Z;shift (-16)%Z;kill 15].
Definition pass1028 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (9)%Z;shift (38)%Z;make 5].
Definition pass1029 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(0)%Z;(3)%Z] 1 (16)%Z (5)%Z)) [kill 16;shift (-150)%Z;shift (-78)%Z].
Definition pass1030 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0])
  None [make 6;make 1;shift (52)%Z;shift (142)%Z].
Definition pass1031 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (65)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 65;shift (-72)%Z].
Definition pass1032 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0] ++
[ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (110)%Z;shift (92)%Z;make 3;shift (154)%Z].
Definition pass1033 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(0)%Z;(-1)%Z;(1)%Z;(0)%Z] 2 (4)%Z (1)%Z)) [shift (-5)%Z;kill 4;shift (-2)%Z;shift (-2)%Z].
Definition pass1034 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (1)%Z;shift (12)%Z;shift (6)%Z].
Definition pass1035 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(-1)%Z;(0)%Z;(1)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-55)%Z;shift (-24)%Z].
Definition pass1036 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;shift (16)%Z;shift (77)%Z].
Definition pass1037 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(10)%Z] 2 (27)%Z (8)%Z)) [shift (-16)%Z;kill 27;shift (-16)%Z].
Definition pass1038 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0])
  None [shift (29)%Z;shift (66)%Z].
Definition pass1039 : plan := Plan
  ([ov 2;ov 0])
  (Some (Recur [(-1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-30)%Z].
Definition pass1040 : plan := Plan
  ([ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0])
  None [shift (17)%Z].
Definition pass1041 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0])
  (Some (Recur [(-3)%Z] 1 (8)%Z (3)%Z)) [kill 8].
Definition pass1042 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [make 7].
Definition pass1043 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (66)%Z (16)%Z)) [shift (-29)%Z].
Definition pass1044 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass1045 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (16)%Z (5)%Z)) [kill 16;shift (0)%Z].
Definition pass1046 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 5;shift (18)%Z].
Definition pass1047 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (94)%Z (20)%Z)) [shift (-24)%Z;shift (-24)%Z;shift (-74)%Z].
Definition pass1048 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (44)%Z;shift (36)%Z;shift (-4)%Z;make 23].
Definition pass1049 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (53)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 53;shift (-72)%Z].
Definition pass1050 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (105)%Z;shift (65)%Z;shift (137)%Z].
Definition pass1051 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(3)%Z;(-8)%Z;(0)%Z] 2 (22)%Z (8)%Z)) [shift (-72)%Z;kill 22;shift (-73)%Z].
Definition pass1052 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2])
  None [shift (94)%Z;shift (80)%Z].
Definition pass1053 : plan := Plan
  ([ov 0;ov 2])
  (Some (Recur [(-1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-29)%Z].
Definition pass1054 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0])
  None [shift (17)%Z].
Definition pass1055 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0])
  (Some (Recur [(-3)%Z] 1 (8)%Z (3)%Z)) [kill 8].
Definition pass1056 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [make 7].
Definition pass1057 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (70)%Z (16)%Z)) [shift (-27)%Z].
Definition pass1058 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass1059 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (18)%Z (5)%Z)) [kill 18;shift (0)%Z].
Definition pass1060 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 43;make 5;shift (18)%Z].
Definition pass1061 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (90)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass1062 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1] ++
[op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (41)%Z;shift (31)%Z;shift (-6)%Z].
Definition pass1063 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (71)%Z (20)%Z)) [shift (-22)%Z;shift (-22)%Z;kill 71].
Definition pass1064 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (54)%Z;shift (22)%Z;make 9].
Definition pass1065 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(4)%Z] 2 (16)%Z (5)%Z)) [shift (-7)%Z;kill 16;shift (0)%Z].
Definition pass1066 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (-1)%Z;make 3;shift (18)%Z].
Definition pass1067 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(-1)%Z;(1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (0)%Z;shift (0)%Z].
Definition pass1068 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;shift (20)%Z;shift (0)%Z].
Definition pass1069 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (84)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-66)%Z].
Definition pass1070 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (36)%Z;shift (26)%Z;shift (-12)%Z;make 23].
Definition pass1071 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (65)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 65;shift (-72)%Z].
Definition pass1072 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0] ++
[ov 2;ov 0;ov 2])
  None [shift (110)%Z;shift (94)%Z;shift (154)%Z].
Definition pass1073 : plan := Plan
  ([ov 0;ov 2])
  (Some (Recur [(0)%Z;(-1)%Z;(0)%Z] 2 (4)%Z (1)%Z)) [shift (-30)%Z;kill 4;shift (-28)%Z].
Definition pass1074 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (13)%Z;shift (14)%Z].
Definition pass1075 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(-3)%Z;(-2)%Z] 2 (0)%Z (2)%Z)) [shift (-98)%Z;kill 0].
Definition pass1076 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2] ++
[ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0])
  None [shift (75)%Z].
Definition pass1077 : plan := Plan
  ([ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0])
  (Some (Recur [(-3)%Z] 1 (10)%Z (3)%Z)) [kill 10].
Definition pass1078 : plan := Plan
  ([ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1] ++
[oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 2;ov 2;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [make 7].
Definition pass1079 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (72)%Z (16)%Z)) [shift (-27)%Z].
Definition pass1080 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 2;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass1081 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (16)%Z (5)%Z)) [kill 16;shift (0)%Z].
Definition pass1082 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 10;make 5;shift (18)%Z].
Definition pass1083 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (88)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-66)%Z].
Definition pass1084 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (36)%Z;shift (27)%Z;shift (-12)%Z;make 23].
Definition pass1085 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (69)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 69;shift (-72)%Z].
Definition pass1086 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2])
  None [shift (113)%Z;shift (94)%Z;shift (157)%Z].
Definition pass1087 : plan := Plan
  ([ov 0;ov 2])
  (Some (Recur [(0)%Z;(-1)%Z;(0)%Z] 2 (4)%Z (1)%Z)) [shift (-30)%Z;kill 4;shift (-28)%Z].
Definition pass1088 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (13)%Z;shift (14)%Z].
Definition pass1089 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(-3)%Z;(-2)%Z] 2 (0)%Z (2)%Z)) [shift (-52)%Z;kill 0].
Definition pass1090 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1])
  None [shift (39)%Z].
Definition pass1091 : plan := Plan
  ([op1 1;op1 1])
  (Some (Recur [(-1)%Z] 1 (4)%Z (1)%Z)) [kill 4].
Definition pass1092 : plan := Plan
  ([op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [make 7].
Definition pass1093 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (76)%Z (16)%Z)) [shift (-27)%Z].
Definition pass1094 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass1095 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (16)%Z (5)%Z)) [kill 16;shift (0)%Z].
Definition pass1096 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 5;shift (19)%Z].
Definition pass1097 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (86)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass1098 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1] ++
[op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (39)%Z;shift (31)%Z;shift (-6)%Z].
Definition pass1099 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (72)%Z (20)%Z)) [shift (-22)%Z;shift (-22)%Z;kill 72].
Definition pass1100 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (55)%Z;shift (22)%Z;make 9].
Definition pass1101 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(4)%Z] 2 (20)%Z (5)%Z)) [shift (-16)%Z;kill 20;shift (0)%Z].
Definition pass1102 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (-5)%Z;make 9;shift (23)%Z].
Definition pass1103 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z;(0)%Z] 1 (17)%Z (5)%Z)) [kill 17;shift (0)%Z;shift (0)%Z].
Definition pass1104 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 5;shift (18)%Z;shift (0)%Z].
Definition pass1105 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z] 0 (92)%Z (20)%Z)) [shift (-24)%Z;shift (-24)%Z;shift (-24)%Z;shift (-76)%Z].
Definition pass1106 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (46)%Z;shift (36)%Z;shift (16)%Z;shift (-4)%Z;make 24;make 13].
Definition pass1107 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(0)%Z;(-20)%Z;(15)%Z;(10)%Z] 4 (64)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;shift (-112)%Z;kill 64;shift (-72)%Z;shift (-72)%Z].
Definition pass1108 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (115)%Z;shift (99)%Z;shift (52)%Z;shift (177)%Z;shift (141)%Z].
Definition pass1109 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z;(10)%Z] 3 (67)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 67;shift (-72)%Z;shift (-72)%Z].
Definition pass1110 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (111)%Z;shift (94)%Z;shift (156)%Z;shift (134)%Z].
Definition pass1111 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(0)%Z;(-1)%Z;(0)%Z;(1)%Z] 2 (4)%Z (1)%Z)) [shift (-16)%Z;kill 4;shift (-32)%Z;shift (-16)%Z].
Definition pass1112 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (22)%Z;shift (8)%Z;shift (47)%Z].
Definition pass1113 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(10)%Z] 2 (30)%Z (8)%Z)) [shift (-16)%Z;kill 30;shift (-16)%Z].
Definition pass1114 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0])
  None [shift (30)%Z;shift (70)%Z].
Definition pass1115 : plan := Plan
  ([ov 2;ov 0])
  (Some (Recur [(-1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-24)%Z].
Definition pass1116 : plan := Plan
  ([ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2])
  None [shift (28)%Z].
Definition pass1117 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2])
  (Some (Recur [(3)%Z] 0 (78)%Z (16)%Z)) [shift (-24)%Z].
Definition pass1118 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 2;ov 3;oz;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass1119 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (19)%Z (5)%Z)) [kill 19;shift (0)%Z].
Definition pass1120 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 10;make 5;shift (20)%Z].
Definition pass1121 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (86)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass1122 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1] ++
[op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (40)%Z;shift (31)%Z;shift (-6)%Z].
Definition pass1123 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (73)%Z (20)%Z)) [shift (-22)%Z;shift (-22)%Z;kill 73].
Definition pass1124 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 2] ++
[ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (61)%Z;shift (19)%Z].
Definition pass1125 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(3)%Z;(-8)%Z] 2 (31)%Z (8)%Z)) [shift (-16)%Z;kill 31].
Definition pass1126 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1])
  None [shift (27)%Z].
Definition pass1127 : plan := Plan
  ([op1 1;op1 1])
  (Some (Recur [(-1)%Z] 1 (4)%Z (1)%Z)) [kill 4].
Definition pass1128 : plan := Plan
  ([op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [make 7].
Definition pass1129 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (78)%Z (16)%Z)) [shift (-27)%Z].
Definition pass1130 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass1131 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (18)%Z (5)%Z)) [kill 18;shift (0)%Z].
Definition pass1132 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 8;make 5;shift (21)%Z].
Definition pass1133 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (84)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-66)%Z].
Definition pass1134 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (35)%Z;shift (27)%Z;shift (-12)%Z;make 23].
Definition pass1135 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (68)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 68;shift (-72)%Z].
Definition pass1136 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (112)%Z;shift (78)%Z;make 9;shift (139)%Z].
Definition pass1137 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(0)%Z;(-5)%Z;(4)%Z;(-4)%Z] 4 (13)%Z (4)%Z)) [shift (-16)%Z;shift (-62)%Z;shift (-16)%Z;kill 13].
Definition pass1138 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (14)%Z;shift (9)%Z;shift (36)%Z;make 5].
Definition pass1139 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(0)%Z;(3)%Z] 2 (15)%Z (5)%Z)) [shift (-32)%Z;kill 15;shift (-47)%Z;shift (-22)%Z].
Definition pass1140 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0])
  None [shift (22)%Z;make 5;shift (20)%Z;shift (56)%Z].
Definition pass1141 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0])
  (Some (Recur [(-2)%Z;(2)%Z;(-4)%Z;(3)%Z] 3 (14)%Z (4)%Z)) [shift (-28)%Z;shift (-16)%Z;kill 14;shift (-16)%Z].
Definition pass1142 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (15)%Z;shift (24)%Z;shift (39)%Z].
Definition pass1143 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(-1)%Z;(-1)%Z;(2)%Z] 2 (4)%Z (1)%Z)) [shift (-30)%Z;kill 4;shift (-16)%Z].
Definition pass1144 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0])
  None [shift (15)%Z;shift (36)%Z].
Definition pass1145 : plan := Plan
  ([ov 2;ov 0])
  (Some (Recur [(-1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-16)%Z].
Definition pass1146 : plan := Plan
  ([ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;shift (25)%Z].
Definition pass1147 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z] 0 (82)%Z (20)%Z)) [shift (-8)%Z;shift (-17)%Z].
Definition pass1148 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (22)%Z;shift (3)%Z;make 9].
Definition pass1149 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(4)%Z] 2 (18)%Z (5)%Z)) [shift (-7)%Z;kill 18;shift (0)%Z].
Definition pass1150 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (-1)%Z;make 3;shift (20)%Z].
Definition pass1151 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(-1)%Z;(1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (0)%Z;shift (0)%Z].
Definition pass1152 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;shift (20)%Z;shift (0)%Z].
Definition pass1153 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (100)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass1154 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0] ++
[ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (42)%Z;shift (32)%Z;shift (-6)%Z].
Definition pass1155 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (77)%Z (20)%Z)) [shift (-22)%Z;shift (-22)%Z;kill 77].
Definition pass1156 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (60)%Z;shift (21)%Z].
Definition pass1157 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(3)%Z;(-8)%Z] 2 (30)%Z (8)%Z)) [shift (-47)%Z;kill 30].
Definition pass1158 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 1;oz;op1 1;op1 0;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (35)%Z;make 7].
Definition pass1159 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(3)%Z] 1 (20)%Z (5)%Z)) [kill 20;shift (-16)%Z].
Definition pass1160 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;shift (50)%Z].
Definition pass1161 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z] 0 (90)%Z (20)%Z)) [shift (-8)%Z;shift (-17)%Z].
Definition pass1162 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (23)%Z;shift (3)%Z;make 9].
Definition pass1163 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(4)%Z] 2 (17)%Z (5)%Z)) [shift (-8)%Z;kill 17;shift (-8)%Z].
Definition pass1164 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (23)%Z;make 5;shift (28)%Z].
Definition pass1165 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (98)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-66)%Z].
Definition pass1166 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0] ++
[ov 0;ov 0])
  None [shift (39)%Z;shift (27)%Z;shift (-12)%Z;make 23].
Definition pass1167 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (55)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 55;shift (-72)%Z].
Definition pass1168 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2])
  None [shift (107)%Z;shift (93)%Z;shift (147)%Z].
Definition pass1169 : plan := Plan
  ([ov 0;ov 2])
  (Some (Recur [(0)%Z;(-1)%Z;(0)%Z] 2 (4)%Z (1)%Z)) [shift (-24)%Z;kill 4;shift (-21)%Z].
Definition pass1170 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (3)%Z;make 9;shift (4)%Z].
Definition pass1171 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(-5)%Z;(4)%Z;(-4)%Z] 3 (14)%Z (4)%Z)) [shift (-45)%Z;shift (-8)%Z;kill 14].
Definition pass1172 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (1)%Z;shift (28)%Z].
Definition pass1173 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(-5)%Z;(0)%Z] 1 (18)%Z (5)%Z)) [kill 18;shift (-91)%Z].
Definition pass1174 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2])
  None [make 13;make 7;shift (2)%Z].
Definition pass1175 : plan := Plan
  ([ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (72)%Z (20)%Z)) [shift (-22)%Z;shift (-22)%Z;kill 72].
Definition pass1176 : plan := Plan
  ([ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1] ++
[op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2] ++
[ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1] ++
[op1 1;op1 1;op1 1;op1 1;op1 1])
  None [shift (55)%Z;shift (39)%Z].
Definition pass1177 : plan := Plan
  ([op1 1;op1 1])
  (Some (Recur [(0)%Z;(-1)%Z] 2 (4)%Z (1)%Z)) [shift (-16)%Z;kill 4].
Definition pass1178 : plan := Plan
  ([op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (-5)%Z;make 9].
Definition pass1179 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (16)%Z (5)%Z)) [kill 16;shift (0)%Z].
Definition pass1180 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 5;shift (17)%Z].
Definition pass1181 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (86)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass1182 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1] ++
[op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (40)%Z;shift (31)%Z;shift (-6)%Z].
Definition pass1183 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (66)%Z (20)%Z)) [shift (-14)%Z;shift (-14)%Z;kill 66].
Definition pass1184 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1])
  None [shift (46)%Z;shift (28)%Z].
Definition pass1185 : plan := Plan
  ([op1 1;op1 1])
  (Some (Recur [(0)%Z;(-1)%Z] 2 (4)%Z (1)%Z)) [shift (-2)%Z;kill 4].
Definition pass1186 : plan := Plan
  ([op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2])
  None [shift (8)%Z].
Definition pass1187 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2])
  (Some (Recur [(3)%Z] 0 (76)%Z (16)%Z)) [shift (-26)%Z].
Definition pass1188 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass1189 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (17)%Z (5)%Z)) [kill 17;shift (0)%Z].
Definition pass1190 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 27;shift (19)%Z].
Definition pass1191 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (86)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass1192 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1] ++
[op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (39)%Z;shift (31)%Z;shift (-6)%Z].
Definition pass1193 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (76)%Z (20)%Z)) [shift (-22)%Z;shift (-23)%Z;kill 76].
Definition pass1194 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (64)%Z;shift (16)%Z;make 21].
Definition pass1195 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(10)%Z] 2 (31)%Z (8)%Z)) [shift (-40)%Z;kill 31;shift (-40)%Z].
Definition pass1196 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (35)%Z;make 9;shift (96)%Z].
Definition pass1197 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z;(0)%Z] 1 (16)%Z (5)%Z)) [kill 16;shift (0)%Z;shift (0)%Z].
Definition pass1198 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 8;make 5;shift (17)%Z;shift (0)%Z].
Definition pass1199 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z] 0 (90)%Z (20)%Z)) [shift (-8)%Z;shift (-8)%Z;shift (-8)%Z;shift (-15)%Z].
Definition pass1200 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (24)%Z;shift (16)%Z;shift (8)%Z;shift (7)%Z;make 3].
Definition pass1201 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(-1)%Z;(1)%Z] 4 (4)%Z (1)%Z)) [shift (-24)%Z;shift (-24)%Z;shift (-65)%Z;kill 4;shift (-24)%Z].
Definition pass1202 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0])
  None [shift (28)%Z;shift (24)%Z;shift (-4)%Z;shift (57)%Z].
Definition pass1203 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (69)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 69;shift (-72)%Z].
Definition pass1204 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0] ++
[ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0] ++
[ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (115)%Z;shift (77)%Z;shift (177)%Z].
Definition pass1205 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(10)%Z] 2 (28)%Z (8)%Z)) [shift (-16)%Z;kill 28;shift (-16)%Z].
Definition pass1206 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2])
  None [shift (26)%Z;shift (68)%Z].
Definition pass1207 : plan := Plan
  ([ov 0;ov 2])
  (Some (Recur [(-1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-40)%Z].
Definition pass1208 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2])
  None [shift (44)%Z].
Definition pass1209 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2])
  (Some (Recur [(3)%Z] 0 (78)%Z (16)%Z)) [shift (-24)%Z].
Definition pass1210 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 2;ov 3;oz;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass1211 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (19)%Z (5)%Z)) [kill 19;shift (0)%Z].
Definition pass1212 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 10;make 5;shift (20)%Z].
Definition pass1213 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (82)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass1214 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0] ++
[ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (39)%Z;shift (31)%Z;shift (-6)%Z].
Definition pass1215 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (73)%Z (20)%Z)) [shift (-22)%Z;shift (-22)%Z;kill 73].
Definition pass1216 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 2] ++
[ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (60)%Z;shift (19)%Z].
Definition pass1217 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(3)%Z;(-8)%Z] 2 (25)%Z (8)%Z)) [shift (-16)%Z;kill 25].
Definition pass1218 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1])
  None [shift (26)%Z].
Definition pass1219 : plan := Plan
  ([op1 1;op1 1])
  (Some (Recur [(-1)%Z] 1 (4)%Z (1)%Z)) [kill 4].
Definition pass1220 : plan := Plan
  ([op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [make 7].
Definition pass1221 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (76)%Z (16)%Z)) [shift (-27)%Z].
Definition pass1222 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass1223 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (16)%Z (5)%Z)) [kill 16;shift (0)%Z].
Definition pass1224 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 5;shift (19)%Z].
Definition pass1225 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (82)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass1226 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0] ++
[ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (40)%Z;shift (30)%Z;shift (-6)%Z].
Definition pass1227 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (64)%Z (20)%Z)) [shift (-14)%Z;shift (-14)%Z;kill 64].
Definition pass1228 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (43)%Z;shift (13)%Z;make 9].
Definition pass1229 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(4)%Z] 2 (20)%Z (5)%Z)) [shift (-16)%Z;kill 20;shift (0)%Z].
Definition pass1230 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (-5)%Z;make 9;shift (23)%Z].
Definition pass1231 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z;(0)%Z] 1 (17)%Z (5)%Z)) [kill 17;shift (0)%Z;shift (0)%Z].
Definition pass1232 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 5;shift (18)%Z;shift (0)%Z].
Definition pass1233 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z] 0 (84)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-16)%Z;shift (-68)%Z].
Definition pass1234 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0])
  None [shift (38)%Z;shift (27)%Z;shift (8)%Z;shift (-12)%Z;make 24;make 13].
Definition pass1235 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(0)%Z;(-20)%Z;(15)%Z;(10)%Z] 4 (64)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;shift (-112)%Z;kill 64;shift (-72)%Z;shift (-72)%Z].
Definition pass1236 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (112)%Z;shift (100)%Z;shift (52)%Z;shift (177)%Z;shift (141)%Z].
Definition pass1237 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z;(10)%Z] 3 (67)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 67;shift (-72)%Z;shift (-72)%Z].
Definition pass1238 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (112)%Z;shift (95)%Z;shift (156)%Z;shift (134)%Z].
Definition pass1239 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(0)%Z;(-1)%Z;(0)%Z;(1)%Z] 2 (4)%Z (1)%Z)) [shift (-25)%Z;kill 4;shift (-21)%Z;shift (-8)%Z].
Definition pass1240 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (3)%Z;make 9;shift (4)%Z;shift (32)%Z].
Definition pass1241 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z;(-4)%Z;(4)%Z] 3 (15)%Z (4)%Z)) [shift (-53)%Z;shift (-16)%Z;kill 15;shift (-16)%Z].
Definition pass1242 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0])
  None [shift (7)%Z;shift (35)%Z;shift (27)%Z].
Definition pass1243 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0])
  (Some (Recur [(-5)%Z;(0)%Z;(-3)%Z] 1 (16)%Z (5)%Z)) [kill 16;shift (-194)%Z;shift (-191)%Z].
Definition pass1244 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2] ++
[ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0] ++
[ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [make 0;make 0;shift (84)%Z;shift (89)%Z].
Definition pass1245 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(-15)%Z] 3 (54)%Z (20)%Z)) [shift (-203)%Z;shift (-211)%Z;kill 54;shift (-260)%Z].
Definition pass1246 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2] ++
[ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2] ++
[ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2] ++
[ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0])
  None [shift (252)%Z;shift (235)%Z;shift (220)%Z].
Definition pass1247 : plan := Plan
  ([ov 2;ov 0])
  (Some (Recur [(0)%Z;(-1)%Z;(0)%Z] 2 (4)%Z (1)%Z)) [shift (-22)%Z;kill 4;shift (-16)%Z].
Definition pass1248 : plan := Plan
  ([ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (11)%Z;shift (30)%Z].
Definition pass1249 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-3)%Z;(8)%Z] 1 (8)%Z (3)%Z)) [kill 8;shift (2)%Z].
Definition pass1250 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;shift (57)%Z].
Definition pass1251 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z] 0 (82)%Z (20)%Z)) [shift (-8)%Z;shift (-17)%Z].
Definition pass1252 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (22)%Z;shift (3)%Z;make 9].
Definition pass1253 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(4)%Z] 2 (18)%Z (5)%Z)) [shift (-7)%Z;kill 18;shift (0)%Z].
Definition pass1254 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (-1)%Z;make 3;shift (20)%Z].
Definition pass1255 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(-1)%Z;(1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-8)%Z;shift (-9)%Z].
Definition pass1256 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (29)%Z;make 5;shift (8)%Z].
Definition pass1257 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (88)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass1258 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1] ++
[op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (41)%Z;shift (31)%Z;shift (-6)%Z].
Definition pass1259 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (76)%Z (20)%Z)) [shift (-22)%Z;shift (-26)%Z;kill 76].
Definition pass1260 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 1;oz;op1 1;op1 0;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (55)%Z;shift (19)%Z;make 7].
Definition pass1261 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(3)%Z] 2 (17)%Z (5)%Z)) [shift (-33)%Z;kill 17;shift (-16)%Z].
Definition pass1262 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (11)%Z;make 9;shift (33)%Z].
Definition pass1263 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z;(0)%Z] 1 (19)%Z (5)%Z)) [kill 19;shift (0)%Z;shift (0)%Z].
Definition pass1264 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 5;shift (20)%Z;shift (0)%Z].
Definition pass1265 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z] 0 (88)%Z (20)%Z)) [shift (-8)%Z;shift (-8)%Z;shift (-9)%Z;shift (-24)%Z].
Definition pass1266 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (23)%Z;shift (17)%Z;shift (8)%Z;shift (3)%Z;make 9].
Definition pass1267 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(-5)%Z;(4)%Z] 4 (16)%Z (5)%Z)) [shift (-8)%Z;shift (-8)%Z;shift (-58)%Z;kill 16;shift (-8)%Z].
Definition pass1268 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (15)%Z;shift (10)%Z;shift (-20)%Z;make 24;make 13;shift (18)%Z].
Definition pass1269 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z;(10)%Z;(0)%Z] 3 (70)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 70;shift (-72)%Z;shift (-72)%Z;shift (-72)%Z].
Definition pass1270 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (111)%Z;shift (95)%Z;shift (159)%Z;shift (136)%Z;shift (80)%Z].
Definition pass1271 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(0)%Z;(-1)%Z;(0)%Z;(1)%Z;(0)%Z] 2 (4)%Z (1)%Z)) [shift (-30)%Z;kill 4;shift (-28)%Z;shift (-24)%Z;shift (-24)%Z].
Definition pass1272 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (13)%Z;shift (14)%Z;shift (47)%Z;shift (16)%Z].
Definition pass1273 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-3)%Z;(-2)%Z;(10)%Z;(0)%Z] 2 (0)%Z (2)%Z)) [shift (-58)%Z;kill 0;shift (-32)%Z;shift (-33)%Z].
Definition pass1274 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (39)%Z;shift (117)%Z;make 3;shift (40)%Z].
Definition pass1275 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(-1)%Z;(0)%Z;(1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-16)%Z;shift (-16)%Z;shift (-16)%Z].
Definition pass1276 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (22)%Z;shift (34)%Z;shift (16)%Z].
Definition pass1277 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (100)%Z (20)%Z)) [shift (-24)%Z;shift (-24)%Z;shift (-74)%Z].
Definition pass1278 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2] ++
[ov 0;ov 0;ov 0])
  None [shift (46)%Z;shift (36)%Z;shift (-4)%Z;make 23].
Definition pass1279 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (56)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 56;shift (-72)%Z].
Definition pass1280 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (108)%Z;shift (76)%Z;make 9;shift (147)%Z].
Definition pass1281 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(4)%Z;(0)%Z] 2 (17)%Z (5)%Z)) [shift (-16)%Z;kill 17;shift (0)%Z;shift (0)%Z].
Definition pass1282 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (-5)%Z;make 9;shift (20)%Z;shift (0)%Z].
Definition pass1283 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z;(0)%Z;(0)%Z] 1 (18)%Z (5)%Z)) [kill 18;shift (0)%Z;shift (0)%Z;shift (0)%Z].
Definition pass1284 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 5;shift (19)%Z;shift (0)%Z;shift (0)%Z].
Definition pass1285 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z;(0)%Z] 0 (90)%Z (20)%Z)) [shift (-8)%Z;shift (-8)%Z;shift (-8)%Z;shift (-9)%Z;shift (-24)%Z].
Definition pass1286 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (23)%Z;shift (17)%Z;shift (8)%Z;shift (8)%Z;shift (3)%Z;make 9].
Definition pass1287 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(0)%Z;(-5)%Z;(4)%Z] 5 (17)%Z (5)%Z)) [shift (-8)%Z;shift (-8)%Z;shift (-8)%Z;shift (-59)%Z;kill 17;shift (-8)%Z].
Definition pass1288 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (16)%Z;shift (10)%Z;shift (0)%Z;shift (-20)%Z;make 24;make 13;shift (19)%Z].
Definition pass1289 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(0)%Z;(-20)%Z;(15)%Z;(10)%Z;(0)%Z] 4 (57)%Z (20)%Z)) [shift (-212)%Z;shift (-212)%Z;shift (-262)%Z;kill 57;shift (-237)%Z;shift (-212)%Z;shift (-212)%Z].
Definition pass1290 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (254)%Z;shift (240)%Z;shift (192)%Z;make 23;shift (172)%Z;shift (378)%Z;shift (212)%Z].
Definition pass1291 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z;(-40)%Z;(50)%Z;(0)%Z] 5 (144)%Z (40)%Z)) [shift (-72)%Z;shift (-72)%Z;shift (-151)%Z;shift (-72)%Z;kill 144;shift (-72)%Z;shift (-73)%Z].
Definition pass1292 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (109)%Z;shift (100)%Z;shift (80)%Z;shift (147)%Z;shift (326)%Z;make 3;shift (80)%Z].
Definition pass1293 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(-1)%Z;(0)%Z;(1)%Z;(0)%Z] 4 (4)%Z (1)%Z)) [shift (-40)%Z;shift (-40)%Z;shift (-89)%Z;kill 4;shift (-134)%Z;shift (-40)%Z;shift (-40)%Z].
Definition pass1294 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (46)%Z;shift (42)%Z;shift (12)%Z;make 23;shift (-8)%Z;shift (161)%Z;shift (32)%Z].
Definition pass1295 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z;(-40)%Z;(50)%Z;(0)%Z] 5 (121)%Z (40)%Z)) [shift (-72)%Z;shift (-72)%Z;shift (-139)%Z;shift (-72)%Z;kill 121;shift (-72)%Z;shift (-73)%Z].
Definition pass1296 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (105)%Z;shift (98)%Z;shift (80)%Z;shift (138)%Z;shift (297)%Z;make 3;shift (80)%Z].
Definition pass1297 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(-1)%Z;(0)%Z;(1)%Z;(0)%Z] 4 (4)%Z (1)%Z)) [shift (-40)%Z;shift (-40)%Z;shift (-83)%Z;kill 4;shift (-40)%Z;shift (-40)%Z;shift (-40)%Z].
Definition pass1298 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (46)%Z;shift (40)%Z;shift (12)%Z;shift (61)%Z;shift (67)%Z;shift (32)%Z].
Definition pass1299 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z;(10)%Z;(0)%Z] 3 (60)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 60;shift (-72)%Z;shift (-72)%Z;shift (-72)%Z].
Definition pass1300 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (110)%Z;shift (92)%Z;shift (152)%Z;shift (130)%Z;shift (80)%Z].
Definition pass1301 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(0)%Z;(-1)%Z;(0)%Z;(1)%Z;(0)%Z] 2 (4)%Z (1)%Z)) [shift (-16)%Z;kill 4;shift (-32)%Z;shift (-16)%Z;shift (-16)%Z].
Definition pass1302 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (22)%Z;shift (8)%Z;shift (47)%Z;shift (16)%Z].
Definition pass1303 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(10)%Z;(0)%Z] 2 (32)%Z (8)%Z)) [shift (-16)%Z;kill 32;shift (-16)%Z;shift (-17)%Z].
Definition pass1304 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (27)%Z;shift (71)%Z;make 3;shift (16)%Z].
Definition pass1305 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(-1)%Z;(0)%Z;(1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-57)%Z;shift (-24)%Z;shift (-24)%Z].
Definition pass1306 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;shift (16)%Z;shift (83)%Z;shift (24)%Z].
Definition pass1307 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(10)%Z;(0)%Z] 2 (26)%Z (8)%Z)) [shift (-16)%Z;kill 26;shift (-16)%Z;shift (-17)%Z].
Definition pass1308 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (24)%Z;shift (64)%Z;make 3;shift (16)%Z].
Definition pass1309 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(-1)%Z;(0)%Z;(1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-16)%Z;shift (-16)%Z;shift (-16)%Z].
Definition pass1310 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (21)%Z;shift (35)%Z;shift (16)%Z].
Definition pass1311 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (98)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-66)%Z].
Definition pass1312 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0] ++
[ov 0;ov 0])
  None [shift (39)%Z;shift (27)%Z;shift (-12)%Z;make 23].
Definition pass1313 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (66)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 66;shift (-72)%Z].
Definition pass1314 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (116)%Z;shift (75)%Z;shift (175)%Z].
Definition pass1315 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(10)%Z] 2 (32)%Z (8)%Z)) [shift (-16)%Z;kill 32;shift (-16)%Z].
Definition pass1316 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2])
  None [shift (28)%Z;shift (73)%Z].
Definition pass1317 : plan := Plan
  ([ov 0;ov 2])
  (Some (Recur [(-1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-24)%Z].
Definition pass1318 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2])
  None [shift (29)%Z].
Definition pass1319 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2])
  (Some (Recur [(3)%Z] 0 (66)%Z (16)%Z)) [shift (-28)%Z].
Definition pass1320 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass1321 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (20)%Z (5)%Z)) [kill 20;shift (0)%Z].
Definition pass1322 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 35;shift (21)%Z].
Definition pass1323 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (96)%Z (20)%Z)) [shift (-24)%Z;shift (-24)%Z;shift (-74)%Z].
Definition pass1324 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0] ++
[ov 0])
  None [shift (45)%Z;shift (36)%Z;shift (-4)%Z;make 23].
Definition pass1325 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (72)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 72;shift (-72)%Z].
Definition pass1326 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (114)%Z;shift (78)%Z;make 9;shift (142)%Z].
Definition pass1327 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(0)%Z;(-5)%Z;(4)%Z;(-4)%Z] 4 (15)%Z (4)%Z)) [shift (-16)%Z;shift (-65)%Z;shift (-16)%Z;kill 15].
Definition pass1328 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (14)%Z;shift (9)%Z;shift (38)%Z;make 5].
Definition pass1329 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(0)%Z;(3)%Z] 2 (17)%Z (5)%Z)) [shift (-31)%Z;kill 17;shift (-42)%Z;shift (-22)%Z].
Definition pass1330 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0])
  None [shift (22)%Z;make 5;shift (20)%Z;shift (55)%Z].
Definition pass1331 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-2)%Z;(2)%Z;(-4)%Z;(3)%Z] 3 (13)%Z (4)%Z)) [shift (-28)%Z;shift (-16)%Z;kill 13;shift (-16)%Z].
Definition pass1332 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (15)%Z;shift (23)%Z;shift (37)%Z].
Definition pass1333 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(-1)%Z;(-1)%Z;(2)%Z] 2 (4)%Z (1)%Z)) [shift (-14)%Z;kill 4;shift (-2)%Z].
Definition pass1334 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0])
  None [shift (1)%Z;shift (25)%Z].
Definition pass1335 : plan := Plan
  ([ov 2;ov 0])
  (Some (Recur [(-1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-28)%Z].
Definition pass1336 : plan := Plan
  ([ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0])
  None [shift (17)%Z].
Definition pass1337 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0])
  (Some (Recur [(-3)%Z] 1 (8)%Z (3)%Z)) [kill 8].
Definition pass1338 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [make 7].
Definition pass1339 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (72)%Z (16)%Z)) [shift (-27)%Z].
Definition pass1340 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 2;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass1341 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (17)%Z (5)%Z)) [kill 17;shift (0)%Z].
Definition pass1342 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 35;shift (18)%Z].
Definition pass1343 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (86)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-66)%Z].
Definition pass1344 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (37)%Z;shift (26)%Z;shift (-12)%Z;make 23].
Definition pass1345 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (65)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 65;shift (-72)%Z].
Definition pass1346 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (115)%Z;shift (72)%Z;make 21;shift (154)%Z].
Definition pass1347 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(10)%Z;(0)%Z] 2 (25)%Z (8)%Z)) [shift (-25)%Z;kill 25;shift (-24)%Z;shift (-24)%Z].
Definition pass1348 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9;shift (70)%Z;shift (24)%Z].
Definition pass1349 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z;(0)%Z;(0)%Z] 1 (20)%Z (5)%Z)) [kill 20;shift (0)%Z;shift (0)%Z;shift (0)%Z].
Definition pass1350 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 11;make 5;shift (21)%Z;shift (0)%Z;shift (0)%Z].
Definition pass1351 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z;(0)%Z] 0 (94)%Z (20)%Z)) [shift (-8)%Z;shift (-8)%Z;shift (-8)%Z;shift (-8)%Z;shift (-25)%Z].
Definition pass1352 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (24)%Z;shift (17)%Z;shift (8)%Z;shift (8)%Z;shift (3)%Z;make 9].
Definition pass1353 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(0)%Z;(-5)%Z;(4)%Z] 5 (18)%Z (5)%Z)) [shift (0)%Z;shift (0)%Z;shift (-1)%Z;shift (-16)%Z;kill 18;shift (0)%Z].
Definition pass1354 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (0)%Z;shift (1)%Z;shift (0)%Z;shift (-5)%Z;make 9;shift (21)%Z].
Definition pass1355 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(-5)%Z;(4)%Z;(0)%Z] 4 (16)%Z (5)%Z)) [shift (-8)%Z;shift (-8)%Z;shift (-58)%Z;kill 16;shift (-8)%Z;shift (-8)%Z].
Definition pass1356 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (15)%Z;shift (10)%Z;shift (-20)%Z;make 24;make 13;shift (18)%Z;shift (0)%Z].
Definition pass1357 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z;(10)%Z;(0)%Z;(0)%Z] 3 (59)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 59;shift (-72)%Z;shift (-72)%Z;shift (-72)%Z;shift (-72)%Z].
Definition pass1358 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (115)%Z;shift (73)%Z;shift (171)%Z;shift (126)%Z;shift (80)%Z;shift (80)%Z].
Definition pass1359 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(10)%Z;(0)%Z;(0)%Z;(0)%Z] 2 (30)%Z (8)%Z)) [shift (-16)%Z;kill 30;shift (-16)%Z;shift (-16)%Z;shift (-16)%Z;shift (-16)%Z].
Definition pass1360 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (27)%Z;shift (72)%Z;shift (20)%Z;shift (16)%Z;shift (16)%Z].
Definition pass1361 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(-1)%Z;(0)%Z;(1)%Z;(0)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-32)%Z;shift (-24)%Z;shift (-24)%Z;shift (-24)%Z].
Definition pass1362 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;shift (53)%Z;shift (22)%Z;shift (22)%Z].
Definition pass1363 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-3)%Z;(8)%Z;(0)%Z;(0)%Z] 1 (10)%Z (3)%Z)) [kill 10;shift (-6)%Z;shift (-7)%Z;shift (-6)%Z].
Definition pass1364 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (72)%Z;make 5;shift (8)%Z;shift (8)%Z].
Definition pass1365 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z] 0 (82)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass1366 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0] ++
[ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (39)%Z;shift (31)%Z;shift (14)%Z;shift (-6)%Z].
Definition pass1367 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(0)%Z;(-20)%Z] 4 (74)%Z (20)%Z)) [shift (-38)%Z;shift (-38)%Z;shift (-82)%Z;kill 74].
Definition pass1368 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 2] ++
[ov 0;ov 2;ov 1;oz;op1 1;op1 0;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 1;oz;op1 1;op1 0;ov 2;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2] ++
[ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (82)%Z;shift (68)%Z;shift (18)%Z].
Definition pass1369 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (68)%Z (20)%Z)) [shift (-14)%Z;shift (-21)%Z;kill 68].
Definition pass1370 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 1;oz;op1 1;op1 0;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0] ++
[ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (47)%Z;shift (11)%Z;make 7].
Definition pass1371 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(3)%Z] 2 (17)%Z (5)%Z)) [shift (-33)%Z;kill 17;shift (-16)%Z].
Definition pass1372 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (11)%Z;make 9;shift (33)%Z].
Definition pass1373 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z;(0)%Z] 1 (20)%Z (5)%Z)) [kill 20;shift (0)%Z;shift (0)%Z].
Definition pass1374 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 9;make 5;shift (21)%Z;shift (0)%Z].
Definition pass1375 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z] 0 (98)%Z (20)%Z)) [shift (-8)%Z;shift (-8)%Z;shift (-9)%Z;shift (-24)%Z].
Definition pass1376 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (24)%Z;shift (18)%Z;shift (8)%Z;shift (3)%Z;make 9].
Definition pass1377 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(-5)%Z;(4)%Z] 4 (17)%Z (5)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-70)%Z;kill 17;shift (-16)%Z].
Definition pass1378 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (24)%Z;shift (19)%Z;shift (-12)%Z;make 23;make 18;shift (27)%Z].
Definition pass1379 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z;(10)%Z;(0)%Z] 3 (71)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 71;shift (-72)%Z;shift (-72)%Z;shift (-72)%Z].
Definition pass1380 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (112)%Z;shift (96)%Z;shift (159)%Z;shift (136)%Z;shift (80)%Z].
Definition pass1381 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(0)%Z;(-1)%Z;(0)%Z;(1)%Z;(0)%Z] 2 (4)%Z (1)%Z)) [shift (-24)%Z;kill 4;shift (-21)%Z;shift (-8)%Z;shift (-8)%Z].
Definition pass1382 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (3)%Z;make 9;shift (4)%Z;shift (32)%Z;shift (8)%Z].
Definition pass1383 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z;(-4)%Z;(4)%Z;(0)%Z] 3 (13)%Z (4)%Z)) [shift (-51)%Z;shift (-16)%Z;kill 13;shift (-16)%Z;shift (-17)%Z].
Definition pass1384 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (9)%Z;shift (35)%Z;shift (26)%Z;make 15;shift (14)%Z].
Definition pass1385 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(0)%Z;(-3)%Z;(8)%Z;(0)%Z] 1 (14)%Z (5)%Z)) [kill 14;shift (-190)%Z;shift (-184)%Z;shift (-126)%Z;shift (-126)%Z].
Definition pass1386 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 0;make 0;shift (84)%Z;shift (89)%Z;shift (265)%Z;shift (104)%Z].
Definition pass1387 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(-15)%Z;(40)%Z;(0)%Z] 3 (42)%Z (20)%Z)) [shift (-207)%Z;shift (-211)%Z;kill 42;shift (-250)%Z;shift (-196)%Z;shift (-196)%Z].
Definition pass1388 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (245)%Z;shift (206)%Z;shift (212)%Z;shift (417)%Z;shift (212)%Z].
Definition pass1389 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(0)%Z;(10)%Z;(0)%Z] 2 (23)%Z (8)%Z)) [shift (-72)%Z;kill 23;shift (-73)%Z;shift (-72)%Z;shift (-72)%Z].
Definition pass1390 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (92)%Z;shift (80)%Z;shift (141)%Z;shift (80)%Z].
Definition pass1391 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(-1)%Z;(0)%Z;(1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-40)%Z;shift (-40)%Z;shift (-40)%Z].
Definition pass1392 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (35)%Z;shift (66)%Z;shift (36)%Z].
Definition pass1393 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-3)%Z;(8)%Z;(0)%Z] 1 (9)%Z (3)%Z)) [kill 9;shift (-20)%Z;shift (-21)%Z].
Definition pass1394 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (68)%Z;make 15;shift (22)%Z].
Definition pass1395 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-3)%Z;(8)%Z;(0)%Z] 1 (10)%Z (3)%Z)) [kill 10;shift (-6)%Z;shift (-7)%Z].
Definition pass1396 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (74)%Z;make 5;shift (8)%Z].
Definition pass1397 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (92)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass1398 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2] ++
[ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (42)%Z;shift (31)%Z;shift (-6)%Z].
Definition pass1399 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (69)%Z (20)%Z)) [shift (-22)%Z;shift (-22)%Z;kill 69].
Definition pass1400 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2] ++
[ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (58)%Z;shift (19)%Z].
Definition pass1401 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(3)%Z;(-8)%Z] 2 (25)%Z (8)%Z)) [shift (-16)%Z;kill 25].
Definition pass1402 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1])
  None [shift (24)%Z].
Definition pass1403 : plan := Plan
  ([op1 1;op1 1])
  (Some (Recur [(-1)%Z] 1 (4)%Z (1)%Z)) [kill 4].
Definition pass1404 : plan := Plan
  ([op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [make 7].
Definition pass1405 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (66)%Z (16)%Z)) [shift (-29)%Z].
Definition pass1406 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass1407 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (20)%Z (5)%Z)) [kill 20;shift (0)%Z].
Definition pass1408 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 8;make 5;shift (21)%Z].
Definition pass1409 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (84)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-66)%Z].
Definition pass1410 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (36)%Z;shift (26)%Z;shift (-12)%Z;make 23].
Definition pass1411 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (72)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 72;shift (-72)%Z].
Definition pass1412 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (113)%Z;shift (79)%Z;make 9;shift (159)%Z].
Definition pass1413 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(4)%Z;(0)%Z] 2 (17)%Z (5)%Z)) [shift (-16)%Z;kill 17;shift (0)%Z;shift (0)%Z].
Definition pass1414 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (-5)%Z;make 9;shift (20)%Z;shift (0)%Z].
Definition pass1415 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z;(0)%Z;(0)%Z] 1 (18)%Z (5)%Z)) [kill 18;shift (0)%Z;shift (0)%Z;shift (0)%Z].
Definition pass1416 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 8;make 5;shift (19)%Z;shift (0)%Z;shift (0)%Z].
Definition pass1417 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z;(0)%Z] 0 (94)%Z (20)%Z)) [shift (-8)%Z;shift (-8)%Z;shift (-8)%Z;shift (-9)%Z;shift (-24)%Z].
Definition pass1418 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (24)%Z;shift (17)%Z;shift (8)%Z;shift (8)%Z;shift (3)%Z;make 9].
Definition pass1419 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(0)%Z;(-5)%Z;(4)%Z] 5 (19)%Z (5)%Z)) [shift (-8)%Z;shift (-8)%Z;shift (-8)%Z;shift (-59)%Z;kill 19;shift (-8)%Z].
Definition pass1420 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (14)%Z;shift (11)%Z;shift (0)%Z;shift (-20)%Z;make 24;make 13;shift (21)%Z].
Definition pass1421 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(0)%Z;(-20)%Z;(15)%Z;(10)%Z;(0)%Z] 4 (61)%Z (20)%Z)) [shift (-212)%Z;shift (-212)%Z;shift (-262)%Z;kill 61;shift (-234)%Z;shift (-212)%Z;shift (-212)%Z].
Definition pass1422 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (255)%Z;shift (241)%Z;shift (192)%Z;make 23;shift (172)%Z;shift (380)%Z;shift (212)%Z].
Definition pass1423 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z;(-40)%Z;(50)%Z;(0)%Z] 5 (147)%Z (40)%Z)) [shift (-72)%Z;shift (-72)%Z;shift (-153)%Z;shift (-72)%Z;kill 147;shift (-72)%Z;shift (-73)%Z].
Definition pass1424 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (111)%Z;shift (100)%Z;shift (80)%Z;shift (149)%Z;shift (329)%Z;make 3;shift (80)%Z].
Definition pass1425 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(-1)%Z;(0)%Z;(1)%Z;(0)%Z] 4 (4)%Z (1)%Z)) [shift (-80)%Z;shift (-80)%Z;shift (-120)%Z;kill 4;shift (-109)%Z;shift (-80)%Z;shift (-80)%Z].
Definition pass1426 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (68)%Z;shift (64)%Z;shift (36)%Z;shift (41)%Z;shift (146)%Z;shift (56)%Z].
Definition pass1427 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(-15)%Z;(40)%Z;(0)%Z] 3 (49)%Z (20)%Z)) [shift (-104)%Z;shift (-104)%Z;kill 49;shift (-178)%Z;shift (-104)%Z;shift (-104)%Z].
Definition pass1428 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (158)%Z;shift (126)%Z;make 9;shift (124)%Z;shift (342)%Z;shift (128)%Z].
Definition pass1429 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(4)%Z;(-4)%Z;(4)%Z;(0)%Z] 4 (14)%Z (4)%Z)) [shift (-24)%Z;shift (-62)%Z;shift (-24)%Z;kill 14;shift (-24)%Z;shift (-25)%Z].
Definition pass1430 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (22)%Z;shift (17)%Z;shift (44)%Z;shift (34)%Z;make 15;shift (22)%Z].
Definition pass1431 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(0)%Z;(-3)%Z;(8)%Z;(0)%Z] 4 (9)%Z (3)%Z)) [shift (-38)%Z;shift (-83)%Z;shift (-38)%Z;kill 9;shift (-38)%Z;shift (-39)%Z].
Definition pass1432 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (38)%Z;shift (33)%Z;shift (39)%Z;shift (81)%Z;make 15;shift (38)%Z].
Definition pass1433 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(0)%Z;(-3)%Z;(8)%Z;(0)%Z] 4 (10)%Z (3)%Z)) [shift (-78)%Z;shift (-128)%Z;shift (-78)%Z;kill 10;shift (-78)%Z;shift (-79)%Z].
Definition pass1434 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (78)%Z;shift (73)%Z;shift (78)%Z;shift (144)%Z;make 3;shift (78)%Z].
Definition pass1435 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(0)%Z;(3)%Z;(2)%Z;(0)%Z] 2 (15)%Z (5)%Z)) [shift (-52)%Z;kill 15;shift (-86)%Z;shift (-38)%Z;shift (-38)%Z;shift (-38)%Z].
Definition pass1436 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (26)%Z;make 25;shift (12)%Z;shift (84)%Z;shift (65)%Z;shift (32)%Z].
Definition pass1437 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-6)%Z;(16)%Z;(-20)%Z;(15)%Z;(10)%Z;(0)%Z] 3 (68)%Z (20)%Z)) [shift (-95)%Z;shift (-72)%Z;kill 68;shift (-72)%Z;shift (-72)%Z;shift (-72)%Z].
Definition pass1438 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (80)%Z;shift (155)%Z;shift (157)%Z;shift (136)%Z;shift (80)%Z].
Definition pass1439 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(0)%Z;(-1)%Z;(0)%Z;(1)%Z;(0)%Z] 2 (4)%Z (1)%Z)) [shift (-30)%Z;kill 4;shift (-28)%Z;shift (-24)%Z;shift (-24)%Z].
Definition pass1440 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (13)%Z;shift (14)%Z;shift (47)%Z;shift (16)%Z].
Definition pass1441 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-3)%Z;(-2)%Z;(10)%Z;(0)%Z] 2 (0)%Z (2)%Z)) [shift (-57)%Z;kill 0;shift (-32)%Z;shift (-33)%Z].
Definition pass1442 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (39)%Z;shift (116)%Z;make 3;shift (40)%Z].
Definition pass1443 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(-1)%Z;(0)%Z;(1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-8)%Z;shift (-8)%Z;shift (-8)%Z].
Definition pass1444 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;shift (17)%Z;shift (18)%Z;shift (8)%Z].
Definition pass1445 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z] 0 (96)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass1446 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2] ++
[ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (41)%Z;shift (32)%Z;shift (14)%Z;shift (-6)%Z].
Definition pass1447 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(0)%Z;(-20)%Z] 4 (65)%Z (20)%Z)) [shift (-22)%Z;shift (-22)%Z;shift (-43)%Z;kill 65].
Definition pass1448 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (59)%Z;shift (46)%Z;shift (14)%Z].
Definition pass1449 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(3)%Z;(2)%Z;(-10)%Z] 3 (36)%Z (10)%Z)) [shift (-8)%Z;shift (-22)%Z;kill 36].
Definition pass1450 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 1;oz;op1 1;op1 0;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (23)%Z;shift (3)%Z;make 7].
Definition pass1451 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(3)%Z] 2 (19)%Z (5)%Z)) [shift (-34)%Z;kill 19;shift (-16)%Z].
Definition pass1452 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (11)%Z;make 9;shift (35)%Z].
Definition pass1453 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z;(0)%Z] 1 (17)%Z (5)%Z)) [kill 17;shift (0)%Z;shift (0)%Z].
Definition pass1454 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 8;make 5;shift (18)%Z;shift (0)%Z].
Definition pass1455 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z] 0 (92)%Z (20)%Z)) [shift (-8)%Z;shift (-8)%Z;shift (-8)%Z;shift (-25)%Z].
Definition pass1456 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (24)%Z;shift (17)%Z;shift (8)%Z;shift (3)%Z;make 9].
Definition pass1457 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(-5)%Z;(4)%Z] 4 (19)%Z (5)%Z)) [shift (-8)%Z;shift (-8)%Z;shift (-60)%Z;kill 19;shift (-8)%Z].
Definition pass1458 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (14)%Z;shift (11)%Z;shift (-20)%Z;make 24;make 13;shift (22)%Z].
Definition pass1459 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z;(10)%Z;(0)%Z] 3 (59)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 59;shift (-72)%Z;shift (-72)%Z;shift (-72)%Z].
Definition pass1460 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (114)%Z;shift (74)%Z;shift (171)%Z;shift (127)%Z;shift (80)%Z].
Definition pass1461 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(10)%Z;(0)%Z;(0)%Z] 2 (29)%Z (8)%Z)) [shift (-16)%Z;kill 29;shift (-16)%Z;shift (-16)%Z;shift (-16)%Z].
Definition pass1462 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (28)%Z;shift (69)%Z;shift (20)%Z;shift (16)%Z].
Definition pass1463 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(-1)%Z;(0)%Z;(1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-46)%Z;shift (-16)%Z;shift (-16)%Z].
Definition pass1464 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;shift (8)%Z;shift (65)%Z;shift (16)%Z].
Definition pass1465 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(10)%Z;(0)%Z] 2 (26)%Z (8)%Z)) [shift (-16)%Z;kill 26;shift (-16)%Z;shift (-17)%Z].
Definition pass1466 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (25)%Z;shift (64)%Z;make 3;shift (16)%Z].
Definition pass1467 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(-1)%Z;(0)%Z;(1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-16)%Z;shift (-16)%Z;shift (-16)%Z].
Definition pass1468 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (21)%Z;shift (35)%Z;shift (16)%Z].
Definition pass1469 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (100)%Z (20)%Z)) [shift (-24)%Z;shift (-24)%Z;shift (-74)%Z].
Definition pass1470 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2] ++
[ov 0;ov 0;ov 0])
  None [shift (46)%Z;shift (36)%Z;shift (-4)%Z;make 23].
Definition pass1471 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (72)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 72;shift (-72)%Z].
Definition pass1472 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (114)%Z;shift (78)%Z;make 9;shift (159)%Z].
Definition pass1473 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(4)%Z;(0)%Z] 2 (16)%Z (5)%Z)) [shift (-6)%Z;kill 16;shift (0)%Z;shift (0)%Z].
Definition pass1474 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (-1)%Z;make 3;shift (18)%Z;shift (0)%Z].
Definition pass1475 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(-1)%Z;(1)%Z;(0)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (0)%Z;shift (0)%Z;shift (0)%Z].
Definition pass1476 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;shift (20)%Z;shift (0)%Z;shift (0)%Z].
Definition pass1477 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z] 0 (84)%Z (20)%Z)) [shift (-8)%Z;shift (-8)%Z;shift (-9)%Z;shift (-24)%Z].
Definition pass1478 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (20)%Z;shift (17)%Z;shift (8)%Z;shift (3)%Z;make 9].
Definition pass1479 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(-5)%Z;(4)%Z] 4 (19)%Z (5)%Z)) [shift (-8)%Z;shift (-8)%Z;shift (-60)%Z;kill 19;shift (-8)%Z].
Definition pass1480 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (15)%Z;shift (11)%Z;shift (-20)%Z;make 26;make 13;shift (20)%Z].
Definition pass1481 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z;(10)%Z;(0)%Z] 3 (70)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 70;shift (-72)%Z;shift (-72)%Z;shift (-72)%Z].
Definition pass1482 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (113)%Z;shift (94)%Z;shift (159)%Z;shift (137)%Z;shift (80)%Z].
Definition pass1483 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(0)%Z;(-1)%Z;(0)%Z;(1)%Z;(0)%Z] 2 (4)%Z (1)%Z)) [shift (-30)%Z;kill 4;shift (-28)%Z;shift (-24)%Z;shift (-24)%Z].
Definition pass1484 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (13)%Z;shift (15)%Z;shift (47)%Z;shift (16)%Z].
Definition pass1485 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-3)%Z;(-2)%Z;(10)%Z;(0)%Z] 2 (0)%Z (2)%Z)) [shift (-56)%Z;kill 0;shift (-32)%Z;shift (-33)%Z].
Definition pass1486 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0])
  None [shift (39)%Z;shift (111)%Z;make 3;shift (40)%Z].
Definition pass1487 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(-1)%Z;(0)%Z;(1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-16)%Z;shift (-16)%Z;shift (-16)%Z].
Definition pass1488 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (22)%Z;shift (34)%Z;shift (16)%Z].
Definition pass1489 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (90)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-66)%Z].
Definition pass1490 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (38)%Z;shift (26)%Z;shift (-12)%Z;make 23].
Definition pass1491 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (70)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 70;shift (-72)%Z].
Definition pass1492 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (117)%Z;shift (76)%Z;shift (178)%Z].
Definition pass1493 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(10)%Z] 2 (31)%Z (8)%Z)) [shift (-16)%Z;kill 31;shift (-16)%Z].
Definition pass1494 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2])
  None [shift (27)%Z;shift (72)%Z].
Definition pass1495 : plan := Plan
  ([ov 0;ov 2])
  (Some (Recur [(-1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-24)%Z].
Definition pass1496 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2])
  None [shift (29)%Z].
Definition pass1497 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2])
  (Some (Recur [(3)%Z] 0 (78)%Z (16)%Z)) [shift (-25)%Z].
Definition pass1498 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 2;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass1499 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (16)%Z (5)%Z)) [kill 16;shift (0)%Z].
Definition pass1500 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 10;make 5;shift (18)%Z].
Definition pass1501 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (100)%Z (20)%Z)) [shift (-24)%Z;shift (-24)%Z;shift (-74)%Z].
Definition pass1502 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2] ++
[ov 0;ov 0;ov 0])
  None [shift (46)%Z;shift (36)%Z;shift (-4)%Z;make 23].
Definition pass1503 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (65)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 65;shift (-72)%Z].
Definition pass1504 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0] ++
[ov 2;ov 0;ov 2])
  None [shift (112)%Z;shift (93)%Z;shift (154)%Z].
Definition pass1505 : plan := Plan
  ([ov 0;ov 2])
  (Some (Recur [(0)%Z;(-1)%Z;(0)%Z] 2 (4)%Z (1)%Z)) [shift (-24)%Z;kill 4;shift (-21)%Z].
Definition pass1506 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (3)%Z;make 9;shift (4)%Z].
Definition pass1507 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(-5)%Z;(4)%Z;(-4)%Z] 3 (15)%Z (4)%Z)) [shift (-46)%Z;shift (-8)%Z;kill 15].
Definition pass1508 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (1)%Z;shift (29)%Z].
Definition pass1509 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(-5)%Z;(0)%Z] 1 (15)%Z (5)%Z)) [kill 15;shift (-79)%Z].
Definition pass1510 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1])
  None [make 11;make 8;shift (-6)%Z].
Definition pass1511 : plan := Plan
  ([op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (73)%Z (20)%Z)) [shift (-22)%Z;shift (-22)%Z;kill 73].
Definition pass1512 : plan := Plan
  ([op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0] ++
[ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1] ++
[op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0] ++
[ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (60)%Z;shift (19)%Z].
Definition pass1513 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(3)%Z;(-8)%Z] 2 (29)%Z (8)%Z)) [shift (-48)%Z;kill 29].
Definition pass1514 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 1;oz;op1 1;op1 0;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (35)%Z;make 7].
Definition pass1515 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(3)%Z] 1 (17)%Z (5)%Z)) [kill 17;shift (-16)%Z].
Definition pass1516 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;shift (46)%Z].
Definition pass1517 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z] 0 (94)%Z (20)%Z)) [shift (-8)%Z;shift (-15)%Z].
Definition pass1518 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (22)%Z;shift (3)%Z;make 9].
Definition pass1519 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(4)%Z] 2 (16)%Z (5)%Z)) [shift (-10)%Z;kill 16;shift (-2)%Z].
Definition pass1520 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (1)%Z;make 3;shift (20)%Z].
Definition pass1521 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(-1)%Z;(1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (0)%Z;shift (0)%Z].
Definition pass1522 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;shift (18)%Z;shift (0)%Z].
Definition pass1523 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (82)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-66)%Z].
Definition pass1524 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (35)%Z;shift (26)%Z;shift (-12)%Z;make 23].
Definition pass1525 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (69)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 69;shift (-72)%Z].
Definition pass1526 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2])
  None [shift (113)%Z;shift (94)%Z;shift (157)%Z].
Definition pass1527 : plan := Plan
  ([ov 0;ov 2])
  (Some (Recur [(0)%Z;(-1)%Z;(0)%Z] 2 (4)%Z (1)%Z)) [shift (-30)%Z;kill 4;shift (-28)%Z].
Definition pass1528 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (13)%Z;shift (15)%Z].
Definition pass1529 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(-3)%Z;(-2)%Z] 2 (0)%Z (2)%Z)) [shift (-52)%Z;kill 0].
Definition pass1530 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1])
  None [shift (39)%Z].
Definition pass1531 : plan := Plan
  ([op1 1;op1 1])
  (Some (Recur [(-1)%Z] 1 (4)%Z (1)%Z)) [kill 4].
Definition pass1532 : plan := Plan
  ([op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [make 7].
Definition pass1533 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (78)%Z (16)%Z)) [shift (-27)%Z].
Definition pass1534 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass1535 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (17)%Z (5)%Z)) [kill 17;shift (0)%Z].
Definition pass1536 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 35;make 5;shift (18)%Z].
Definition pass1537 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (82)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-66)%Z].
Definition pass1538 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (36)%Z;shift (26)%Z;shift (-12)%Z;make 23].
Definition pass1539 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (61)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 61;shift (-72)%Z].
Definition pass1540 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2])
  None [shift (109)%Z;shift (93)%Z;shift (151)%Z].
Definition pass1541 : plan := Plan
  ([ov 0;ov 2])
  (Some (Recur [(0)%Z;(-1)%Z;(0)%Z] 2 (4)%Z (1)%Z)) [shift (-30)%Z;kill 4;shift (-28)%Z].
Definition pass1542 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (13)%Z;shift (15)%Z].
Definition pass1543 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(-3)%Z;(-2)%Z] 2 (0)%Z (2)%Z)) [shift (-54)%Z;kill 0].
Definition pass1544 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1] ++
[oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0])
  None [shift (35)%Z].
Definition pass1545 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0])
  (Some (Recur [(-3)%Z] 1 (8)%Z (3)%Z)) [kill 8].
Definition pass1546 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1] ++
[oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0] ++
[ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [make 7].
Definition pass1547 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (66)%Z (16)%Z)) [shift (-29)%Z].
Definition pass1548 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass1549 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (16)%Z (5)%Z)) [kill 16;shift (0)%Z].
Definition pass1550 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 5;shift (18)%Z].
Definition pass1551 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (94)%Z (20)%Z)) [shift (-24)%Z;shift (-24)%Z;shift (-74)%Z].
Definition pass1552 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (44)%Z;shift (36)%Z;shift (-4)%Z;make 23].
Definition pass1553 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (57)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 57;shift (-72)%Z].
Definition pass1554 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2] ++
[ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (106)%Z;shift (66)%Z;shift (140)%Z].
Definition pass1555 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(3)%Z;(-8)%Z;(0)%Z] 2 (21)%Z (8)%Z)) [shift (-72)%Z;kill 21;shift (-73)%Z].
Definition pass1556 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2])
  None [shift (94)%Z;shift (80)%Z].
Definition pass1557 : plan := Plan
  ([ov 0;ov 2])
  (Some (Recur [(-1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-16)%Z].
Definition pass1558 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;shift (30)%Z].
Definition pass1559 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z] 0 (100)%Z (20)%Z)) [shift (-8)%Z;shift (-15)%Z].
Definition pass1560 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (24)%Z;shift (3)%Z;make 9].
Definition pass1561 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(4)%Z] 2 (18)%Z (5)%Z)) [shift (-7)%Z;kill 18;shift (0)%Z].
Definition pass1562 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (-1)%Z;make 3;shift (20)%Z].
Definition pass1563 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(-1)%Z;(1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (0)%Z;shift (0)%Z].
Definition pass1564 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;shift (20)%Z;shift (0)%Z].
Definition pass1565 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (86)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass1566 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1] ++
[op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (41)%Z;shift (30)%Z;shift (-6)%Z].
Definition pass1567 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (65)%Z (20)%Z)) [shift (-22)%Z;shift (-22)%Z;kill 65].
Definition pass1568 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (57)%Z;shift (18)%Z].
Definition pass1569 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(3)%Z;(-8)%Z] 2 (32)%Z (8)%Z)) [shift (-16)%Z;kill 32].
Definition pass1570 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1])
  None [shift (28)%Z].
Definition pass1571 : plan := Plan
  ([op1 1;op1 1])
  (Some (Recur [(-1)%Z] 1 (4)%Z (1)%Z)) [kill 4].
Definition pass1572 : plan := Plan
  ([op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2] ++
[ov 0;ov 0;ov 0])
  None [make 7].
Definition pass1573 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (68)%Z (16)%Z)) [shift (-27)%Z].
Definition pass1574 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass1575 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (17)%Z (5)%Z)) [kill 17;shift (0)%Z].
Definition pass1576 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 7;shift (19)%Z].
Definition pass1577 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (82)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass1578 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0] ++
[ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (39)%Z;shift (30)%Z;shift (-6)%Z].
Definition pass1579 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (68)%Z (20)%Z)) [shift (-22)%Z;shift (-27)%Z;kill 68].
Definition pass1580 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 1;oz;op1 1;op1 0;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0] ++
[ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (53)%Z;shift (19)%Z;make 7].
Definition pass1581 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(3)%Z] 2 (17)%Z (5)%Z)) [shift (-33)%Z;kill 17;shift (-16)%Z].
Definition pass1582 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (11)%Z;make 9;shift (33)%Z].
Definition pass1583 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z;(0)%Z] 1 (20)%Z (5)%Z)) [kill 20;shift (0)%Z;shift (0)%Z].
Definition pass1584 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 11;make 5;shift (21)%Z;shift (0)%Z].
Definition pass1585 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z] 0 (100)%Z (20)%Z)) [shift (-8)%Z;shift (-8)%Z;shift (-9)%Z;shift (-24)%Z].
Definition pass1586 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (24)%Z;shift (18)%Z;shift (8)%Z;shift (3)%Z;make 9].
Definition pass1587 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(-5)%Z;(4)%Z] 4 (17)%Z (5)%Z)) [shift (-8)%Z;shift (-8)%Z;shift (-62)%Z;kill 17;shift (-8)%Z].
Definition pass1588 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (18)%Z;shift (10)%Z;shift (-20)%Z;make 23;make 18;shift (19)%Z].
Definition pass1589 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z;(10)%Z;(0)%Z] 3 (55)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 55;shift (-72)%Z;shift (-72)%Z;shift (-72)%Z].
Definition pass1590 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (107)%Z;shift (93)%Z;shift (147)%Z;shift (128)%Z;shift (80)%Z].
Definition pass1591 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(0)%Z;(-1)%Z;(0)%Z;(1)%Z;(0)%Z] 2 (4)%Z (1)%Z)) [shift (-25)%Z;kill 4;shift (-21)%Z;shift (-8)%Z;shift (-8)%Z].
Definition pass1592 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (3)%Z;make 9;shift (4)%Z;shift (32)%Z;shift (8)%Z].
Definition pass1593 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z;(-4)%Z;(4)%Z;(0)%Z] 3 (14)%Z (4)%Z)) [shift (-52)%Z;shift (-16)%Z;kill 14;shift (-16)%Z;shift (-17)%Z].
Definition pass1594 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (9)%Z;shift (36)%Z;shift (27)%Z;make 15;shift (14)%Z].
Definition pass1595 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(0)%Z;(-3)%Z;(8)%Z;(0)%Z] 1 (18)%Z (5)%Z)) [kill 18;shift (-203)%Z;shift (-197)%Z;shift (-126)%Z;shift (-126)%Z].
Definition pass1596 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 0;make 0;shift (84)%Z;shift (89)%Z;shift (300)%Z;shift (104)%Z].
Definition pass1597 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(-15)%Z;(40)%Z;(0)%Z] 3 (42)%Z (20)%Z)) [shift (-115)%Z;shift (-112)%Z;kill 42;shift (-159)%Z;shift (-104)%Z;shift (-104)%Z].
Definition pass1598 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (157)%Z;shift (124)%Z;make 9;shift (128)%Z;shift (318)%Z;shift (128)%Z].
Definition pass1599 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(4)%Z;(0)%Z;(0)%Z;(0)%Z] 2 (17)%Z (5)%Z)) [shift (-24)%Z;kill 17;shift (-16)%Z;shift (-16)%Z;shift (-16)%Z;shift (-16)%Z].
Definition pass1600 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (11)%Z;make 15;shift (34)%Z;shift (14)%Z;shift (14)%Z;shift (14)%Z].
Definition pass1601 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-3)%Z;(8)%Z;(0)%Z;(0)%Z;(0)%Z;(0)%Z] 1 (8)%Z (3)%Z)) [kill 8;shift (2)%Z;shift (2)%Z;shift (2)%Z;shift (2)%Z;shift (2)%Z].
Definition pass1602 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;shift (57)%Z;shift (0)%Z;shift (0)%Z;shift (0)%Z;shift (0)%Z].
Definition pass1603 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z;(0)%Z;(0)%Z] 0 (90)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-16)%Z;shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass1604 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1] ++
[op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (39)%Z;shift (32)%Z;shift (14)%Z;shift (14)%Z;shift (14)%Z;shift (-6)%Z].
Definition pass1605 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(0)%Z;(0)%Z;(0)%Z;(-20)%Z] 6 (75)%Z (20)%Z)) [shift (-22)%Z;shift (-22)%Z;shift (-22)%Z;shift (-22)%Z;shift (-39)%Z;kill 75].
Definition pass1606 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (57)%Z;shift (44)%Z;shift (24)%Z;shift (24)%Z;shift (19)%Z;make 9].
Definition pass1607 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(0)%Z;(-5)%Z;(4)%Z] 5 (20)%Z (5)%Z)) [shift (-4)%Z;shift (-4)%Z;shift (-4)%Z;shift (-28)%Z;kill 20;shift (-4)%Z].
Definition pass1608 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (11)%Z;shift (9)%Z;shift (4)%Z;shift (-6)%Z;make 21;shift (26)%Z].
Definition pass1609 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(-10)%Z;(10)%Z;(0)%Z] 4 (37)%Z (10)%Z)) [shift (-128)%Z;shift (-128)%Z;shift (-172)%Z;kill 37;shift (-128)%Z;shift (-129)%Z].
Definition pass1610 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (133)%Z;shift (123)%Z;shift (84)%Z;shift (109)%Z;make 57;shift (104)%Z].
Definition pass1611 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(-15)%Z;(40)%Z;(0)%Z] 3 (37)%Z (20)%Z)) [shift (-104)%Z;shift (-108)%Z;kill 37;shift (-181)%Z;shift (-104)%Z;shift (-104)%Z].
Definition pass1612 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (162)%Z;shift (120)%Z;make 21;shift (118)%Z;shift (329)%Z;shift (128)%Z].
Definition pass1613 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(10)%Z;(-10)%Z;(10)%Z;(0)%Z] 4 (34)%Z (10)%Z)) [shift (-16)%Z;shift (-49)%Z;shift (-16)%Z;kill 34;shift (-16)%Z;shift (-17)%Z].
Definition pass1614 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (31)%Z;shift (16)%Z;shift (43)%Z;make 9;shift (47)%Z;make 12;shift (16)%Z].
Definition pass1615 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(-5)%Z;(4)%Z;(-4)%Z;(4)%Z;(0)%Z] 3 (18)%Z (5)%Z)) [shift (-4)%Z;shift (-23)%Z;kill 18;shift (-4)%Z;shift (-48)%Z;shift (-4)%Z;shift (-4)%Z].
Definition pass1616 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (10)%Z;shift (-4)%Z;make 21;shift (25)%Z;shift (-6)%Z;shift (52)%Z;shift (4)%Z].
Definition pass1617 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(10)%Z;(0)%Z;(-10)%Z;(10)%Z;(0)%Z] 5 (33)%Z (10)%Z)) [shift (-128)%Z;shift (-193)%Z;shift (-128)%Z;shift (-172)%Z;kill 33;shift (-128)%Z;shift (-129)%Z].
Definition pass1618 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (132)%Z;shift (88)%Z;shift (195)%Z;shift (84)%Z;shift (105)%Z;make 57;shift (104)%Z].
Definition pass1619 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(-16)%Z;(20)%Z;(-20)%Z;(-15)%Z;(40)%Z;(0)%Z] 4 (38)%Z (20)%Z)) [shift (-104)%Z;shift (-174)%Z;shift (-104)%Z;kill 38;shift (-155)%Z;shift (-104)%Z;shift (-104)%Z].
Definition pass1620 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (152)%Z;shift (112)%Z;shift (207)%Z;shift (120)%Z;shift (316)%Z;shift (120)%Z].
Definition pass1621 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(0)%Z;(0)%Z;(10)%Z;(0)%Z] 2 (21)%Z (8)%Z)) [shift (-72)%Z;kill 21;shift (-89)%Z;shift (-85)%Z;shift (-72)%Z;shift (-72)%Z].
Definition pass1622 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (97)%Z;shift (75)%Z;make 9;shift (76)%Z;shift (149)%Z;shift (80)%Z].
Definition pass1623 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(4)%Z;(-4)%Z;(4)%Z;(0)%Z] 4 (13)%Z (4)%Z)) [shift (-24)%Z;shift (-60)%Z;shift (-24)%Z;kill 13;shift (-24)%Z;shift (-25)%Z].
Definition pass1624 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (22)%Z;shift (17)%Z;shift (43)%Z;shift (33)%Z;make 15;shift (22)%Z].
Definition pass1625 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(0)%Z;(-3)%Z;(8)%Z;(0)%Z] 2 (14)%Z (5)%Z)) [shift (-85)%Z;kill 14;shift (-100)%Z;shift (-105)%Z;shift (-78)%Z;shift (-78)%Z].
Definition pass1626 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (76)%Z;make 3;shift (74)%Z;shift (75)%Z;shift (157)%Z;shift (78)%Z].
Definition pass1627 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-2)%Z;(2)%Z;(-4)%Z;(-3)%Z;(8)%Z;(0)%Z] 3 (14)%Z (4)%Z)) [shift (-50)%Z;shift (-42)%Z;kill 14;shift (-68)%Z;shift (-38)%Z;shift (-38)%Z].
Definition pass1628 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (40)%Z;shift (35)%Z;make 9;shift (36)%Z;shift (108)%Z;shift (40)%Z].
Definition pass1629 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(4)%Z;(-4)%Z;(4)%Z;(0)%Z] 2 (18)%Z (5)%Z)) [shift (-4)%Z;kill 18;shift (0)%Z;shift (-33)%Z;shift (0)%Z;shift (0)%Z].
Definition pass1630 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (-1)%Z;make 3;shift (20)%Z;shift (-2)%Z;shift (37)%Z;shift (0)%Z].
Definition pass1631 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(-1)%Z;(1)%Z;(0)%Z;(-2)%Z;(2)%Z;(0)%Z] 4 (7)%Z (2)%Z)) [shift (-36)%Z;shift (-24)%Z;shift (-36)%Z;kill 7;shift (-24)%Z;shift (-25)%Z].
Definition pass1632 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (20)%Z;shift (34)%Z;shift (18)%Z;shift (25)%Z;make 15;shift (22)%Z].
Definition pass1633 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-2)%Z;(2)%Z;(-4)%Z;(-3)%Z;(8)%Z;(0)%Z] 3 (11)%Z (4)%Z)) [shift (-48)%Z;shift (-38)%Z;kill 11;shift (-53)%Z;shift (-38)%Z;shift (-38)%Z].
Definition pass1634 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (40)%Z;shift (46)%Z;shift (40)%Z;shift (92)%Z;shift (40)%Z].
Definition pass1635 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(0)%Z;(-1)%Z;(0)%Z;(1)%Z;(0)%Z] 2 (4)%Z (1)%Z)) [shift (-18)%Z;kill 4;shift (-16)%Z;shift (-16)%Z;shift (-16)%Z].
Definition pass1636 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (15)%Z;shift (18)%Z;shift (27)%Z;shift (16)%Z].
Definition pass1637 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(-1)%Z;(1)%Z;(0)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (0)%Z;shift (0)%Z;shift (0)%Z].
Definition pass1638 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;shift (21)%Z;shift (0)%Z;shift (0)%Z].
Definition pass1639 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z] 0 (88)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass1640 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1] ++
[op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (40)%Z;shift (31)%Z;shift (14)%Z;shift (-6)%Z].
Definition pass1641 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(0)%Z;(-20)%Z] 4 (78)%Z (20)%Z)) [shift (-22)%Z;shift (-22)%Z;shift (-26)%Z;kill 78].
Definition pass1642 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1])
  None [shift (57)%Z;shift (45)%Z;shift (23)%Z].
Definition pass1643 : plan := Plan
  ([op1 1;op1 1])
  (Some (Recur [(0)%Z;(0)%Z;(-1)%Z] 3 (4)%Z (1)%Z)) [shift (0)%Z;shift (-17)%Z;kill 4].
Definition pass1644 : plan := Plan
  ([op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (0)%Z;shift (-5)%Z;make 9].
Definition pass1645 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(4)%Z] 2 (18)%Z (5)%Z)) [shift (-6)%Z;kill 18;shift (0)%Z].
Definition pass1646 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (-1)%Z;make 3;shift (20)%Z].
Definition pass1647 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(-1)%Z;(1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (0)%Z;shift (0)%Z].
Definition pass1648 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;shift (20)%Z;shift (0)%Z].
Definition pass1649 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (84)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass1650 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (38)%Z;shift (31)%Z;shift (-6)%Z].
Definition pass1651 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (69)%Z (20)%Z)) [shift (-22)%Z;shift (-22)%Z;kill 69].
Definition pass1652 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2] ++
[ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (60)%Z;shift (18)%Z].
Definition pass1653 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(3)%Z;(-8)%Z] 2 (32)%Z (8)%Z)) [shift (-48)%Z;kill 32].
Definition pass1654 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 1;oz;op1 1;op1 0;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (35)%Z;make 7].
Definition pass1655 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(3)%Z] 1 (19)%Z (5)%Z)) [kill 19;shift (-16)%Z].
Definition pass1656 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;shift (44)%Z].
Definition pass1657 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z] 0 (90)%Z (20)%Z)) [shift (-8)%Z;shift (-15)%Z].
Definition pass1658 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (21)%Z;shift (3)%Z;make 9].
Definition pass1659 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(4)%Z] 2 (17)%Z (5)%Z)) [shift (-24)%Z;kill 17;shift (-16)%Z].
Definition pass1660 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (11)%Z;make 15;shift (34)%Z].
Definition pass1661 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-3)%Z;(8)%Z;(0)%Z] 1 (10)%Z (3)%Z)) [kill 10;shift (2)%Z;shift (2)%Z].
Definition pass1662 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;shift (62)%Z;shift (0)%Z].
Definition pass1663 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (98)%Z (20)%Z)) [shift (-24)%Z;shift (-24)%Z;shift (-74)%Z].
Definition pass1664 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0] ++
[ov 0;ov 0])
  None [shift (45)%Z;shift (36)%Z;shift (-4)%Z;make 23].
Definition pass1665 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (55)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 55;shift (-72)%Z].
Definition pass1666 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2])
  None [shift (109)%Z;shift (93)%Z;shift (149)%Z].
Definition pass1667 : plan := Plan
  ([ov 0;ov 2])
  (Some (Recur [(0)%Z;(-1)%Z;(0)%Z] 2 (4)%Z (1)%Z)) [shift (-25)%Z;kill 4;shift (-21)%Z].
Definition pass1668 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (3)%Z;make 9;shift (4)%Z].
Definition pass1669 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(-5)%Z;(4)%Z;(-4)%Z] 3 (14)%Z (4)%Z)) [shift (-44)%Z;shift (-8)%Z;kill 14].
Definition pass1670 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (1)%Z;shift (28)%Z].
Definition pass1671 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(-5)%Z;(0)%Z] 1 (15)%Z (5)%Z)) [kill 15;shift (-81)%Z].
Definition pass1672 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0])
  None [make 12;make 7;shift (-6)%Z].
Definition pass1673 : plan := Plan
  ([ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (66)%Z (20)%Z)) [shift (-14)%Z;shift (-14)%Z;kill 66].
Definition pass1674 : plan := Plan
  ([ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1] ++
[op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0] ++
[ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (46)%Z;shift (12)%Z;make 9].
Definition pass1675 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(4)%Z] 2 (17)%Z (5)%Z)) [shift (-17)%Z;kill 17;shift (0)%Z].
Definition pass1676 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (-5)%Z;make 9;shift (20)%Z].
Definition pass1677 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z;(0)%Z] 1 (20)%Z (5)%Z)) [kill 20;shift (0)%Z;shift (0)%Z].
Definition pass1678 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 5;shift (21)%Z;shift (0)%Z].
Definition pass1679 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z] 0 (94)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass1680 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (40)%Z;shift (32)%Z;shift (14)%Z;shift (-6)%Z].
Definition pass1681 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(0)%Z;(-20)%Z] 4 (73)%Z (20)%Z)) [shift (-38)%Z;shift (-38)%Z;shift (-90)%Z;kill 73].
Definition pass1682 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 1;oz] ++
[op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (79)%Z;shift (62)%Z;shift (12)%Z;make 23].
Definition pass1683 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (58)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 58;shift (-72)%Z].
Definition pass1684 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2])
  None [shift (108)%Z;shift (95)%Z;shift (154)%Z].
Definition pass1685 : plan := Plan
  ([ov 0;ov 2])
  (Some (Recur [(0)%Z;(-1)%Z;(0)%Z] 2 (4)%Z (1)%Z)) [shift (-25)%Z;kill 4;shift (-21)%Z].
Definition pass1686 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (3)%Z;make 9;shift (4)%Z].
Definition pass1687 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(-5)%Z;(4)%Z;(-4)%Z] 3 (15)%Z (4)%Z)) [shift (-65)%Z;shift (-16)%Z;kill 15].
Definition pass1688 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (9)%Z;shift (38)%Z;make 5].
Definition pass1689 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(0)%Z;(3)%Z] 1 (15)%Z (5)%Z)) [kill 15;shift (-146)%Z;shift (-78)%Z].
Definition pass1690 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0])
  None [make 5;make 1;shift (52)%Z;shift (137)%Z].
Definition pass1691 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (65)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 65;shift (-72)%Z].
Definition pass1692 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (110)%Z;shift (78)%Z;make 9;shift (155)%Z].
Definition pass1693 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(4)%Z;(0)%Z] 2 (16)%Z (5)%Z)) [shift (-7)%Z;kill 16;shift (0)%Z;shift (0)%Z].
Definition pass1694 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (-1)%Z;make 3;shift (19)%Z;shift (0)%Z].
Definition pass1695 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(-1)%Z;(1)%Z;(0)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-8)%Z;shift (-9)%Z;shift (-8)%Z].
Definition pass1696 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (32)%Z;make 5;shift (8)%Z;shift (8)%Z].
Definition pass1697 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z] 0 (100)%Z (20)%Z)) [shift (-8)%Z;shift (-8)%Z;shift (-8)%Z;shift (-25)%Z].
Definition pass1698 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (24)%Z;shift (18)%Z;shift (8)%Z;shift (3)%Z;make 9].
Definition pass1699 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(-5)%Z;(4)%Z] 4 (18)%Z (5)%Z)) [shift (-8)%Z;shift (-8)%Z;shift (-63)%Z;kill 18;shift (-8)%Z].
Definition pass1700 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (17)%Z;shift (11)%Z;shift (-20)%Z;make 23;make 19;shift (21)%Z].
Definition pass1701 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z;(10)%Z;(0)%Z] 3 (64)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 64;shift (-72)%Z;shift (-72)%Z;shift (-72)%Z].
Definition pass1702 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (111)%Z;shift (77)%Z;make 9;shift (153)%Z;shift (130)%Z;shift (80)%Z].
Definition pass1703 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(4)%Z;(0)%Z;(0)%Z;(0)%Z] 2 (17)%Z (5)%Z)) [shift (-16)%Z;kill 17;shift (0)%Z;shift (0)%Z;shift (0)%Z;shift (0)%Z].
Definition pass1704 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (-5)%Z;make 9;shift (20)%Z;shift (0)%Z;shift (0)%Z;shift (0)%Z].
Definition pass1705 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z;(0)%Z;(0)%Z;(0)%Z;(0)%Z] 1 (18)%Z (5)%Z)) [kill 18;shift (0)%Z;shift (0)%Z;shift (0)%Z;shift (0)%Z;shift (0)%Z].
Definition pass1706 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 9;make 5;shift (19)%Z;shift (0)%Z;shift (0)%Z;shift (0)%Z;shift (0)%Z].
Definition pass1707 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z;(0)%Z;(0)%Z;(0)%Z] 0 (98)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-16)%Z;shift (-16)%Z;shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass1708 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2] ++
[ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (42)%Z;shift (32)%Z;shift (14)%Z;shift (14)%Z;shift (14)%Z;shift (14)%Z;shift (-6)%Z].
Definition pass1709 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(0)%Z;(0)%Z;(0)%Z;(0)%Z;(-20)%Z] 7 (74)%Z (20)%Z)) [shift (-22)%Z;shift (-22)%Z;shift (-22)%Z;shift (-22)%Z;shift (-22)%Z;shift (-47)%Z;kill 74].
Definition pass1710 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 2] ++
[ov 2;ov 2;ov 0;ov 2;ov 1;oz;op1 1;op1 0;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (56)%Z;shift (45)%Z;shift (24)%Z;shift (24)%Z;shift (24)%Z;shift (19)%Z;make 7].
Definition pass1711 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(0)%Z;(0)%Z;(-5)%Z;(3)%Z] 6 (17)%Z (5)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-16)%Z;shift (-16)%Z;shift (-35)%Z;kill 17;shift (-16)%Z].
Definition pass1712 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (23)%Z;shift (20)%Z;shift (16)%Z;shift (16)%Z;shift (6)%Z;shift (53)%Z].
Definition pass1713 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z;(-10)%Z;(10)%Z] 5 (40)%Z (10)%Z)) [shift (-24)%Z;shift (-24)%Z;shift (-24)%Z;shift (-66)%Z;kill 40;shift (-24)%Z].
Definition pass1714 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2])
  None [shift (44)%Z;shift (36)%Z;shift (16)%Z;shift (-4)%Z;shift (101)%Z].
Definition pass1715 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2])
  (Some (Recur [(6)%Z;(4)%Z;(0)%Z;(-20)%Z;(15)%Z] 4 (59)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;shift (-116)%Z;kill 59;shift (-72)%Z].
Definition pass1716 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2])
  None [shift (113)%Z;shift (99)%Z;shift (52)%Z;shift (173)%Z].
Definition pass1717 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (56)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 56;shift (-72)%Z].
Definition pass1718 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2])
  None [shift (108)%Z;shift (92)%Z;shift (149)%Z].
Definition pass1719 : plan := Plan
  ([ov 0;ov 2])
  (Some (Recur [(0)%Z;(-1)%Z;(0)%Z] 2 (4)%Z (1)%Z)) [shift (-16)%Z;kill 4;shift (-32)%Z].
Definition pass1720 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (22)%Z;shift (8)%Z].
Definition pass1721 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(3)%Z;(-8)%Z] 2 (30)%Z (8)%Z)) [shift (-16)%Z;kill 30].
Definition pass1722 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1])
  None [shift (29)%Z].
Definition pass1723 : plan := Plan
  ([op1 1;op1 1])
  (Some (Recur [(-1)%Z] 1 (4)%Z (1)%Z)) [kill 4].
Definition pass1724 : plan := Plan
  ([op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [make 7].
Definition pass1725 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (78)%Z (16)%Z)) [shift (-27)%Z].
Definition pass1726 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass1727 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (20)%Z (5)%Z)) [kill 20;shift (0)%Z].
Definition pass1728 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 5;shift (22)%Z].
Definition pass1729 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (98)%Z (20)%Z)) [shift (-24)%Z;shift (-24)%Z;shift (-74)%Z].
Definition pass1730 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0] ++
[ov 0;ov 0])
  None [shift (45)%Z;shift (36)%Z;shift (-4)%Z;make 23].
Definition pass1731 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (53)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 53;shift (-72)%Z].
Definition pass1732 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2])
  None [shift (106)%Z;shift (92)%Z;shift (145)%Z].
Definition pass1733 : plan := Plan
  ([ov 0;ov 2])
  (Some (Recur [(0)%Z;(-1)%Z;(0)%Z] 2 (4)%Z (1)%Z)) [shift (-30)%Z;kill 4;shift (-28)%Z].
Definition pass1734 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (13)%Z;shift (15)%Z].
Definition pass1735 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(-3)%Z;(-2)%Z] 2 (0)%Z (2)%Z)) [shift (-96)%Z;kill 0].
Definition pass1736 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1] ++
[oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0])
  None [shift (75)%Z].
Definition pass1737 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0])
  (Some (Recur [(-3)%Z] 1 (9)%Z (3)%Z)) [kill 9].
Definition pass1738 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1] ++
[oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 3;op1 1;op1 0;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [make 7].
Definition pass1739 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (72)%Z (16)%Z)) [shift (-27)%Z].
Definition pass1740 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 2;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass1741 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (16)%Z (5)%Z)) [kill 16;shift (0)%Z].
Definition pass1742 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 10;make 5;shift (18)%Z].
Definition pass1743 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (92)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-66)%Z].
Definition pass1744 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0] ++
[ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (38)%Z;shift (27)%Z;shift (-12)%Z;make 23].
Definition pass1745 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (69)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 69;shift (-72)%Z].
Definition pass1746 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2])
  None [shift (112)%Z;shift (94)%Z;shift (157)%Z].
Definition pass1747 : plan := Plan
  ([ov 0;ov 2])
  (Some (Recur [(0)%Z;(-1)%Z;(0)%Z] 2 (4)%Z (1)%Z)) [shift (-24)%Z;kill 4;shift (-21)%Z].
Definition pass1748 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (3)%Z;make 9;shift (4)%Z].
Definition pass1749 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(-5)%Z;(4)%Z;(-4)%Z] 3 (15)%Z (4)%Z)) [shift (-46)%Z;shift (-8)%Z;kill 15].
Definition pass1750 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (1)%Z;shift (29)%Z].
Definition pass1751 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(-5)%Z;(0)%Z] 1 (15)%Z (5)%Z)) [kill 15;shift (-79)%Z].
Definition pass1752 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1])
  None [make 11;make 8;shift (-6)%Z].
Definition pass1753 : plan := Plan
  ([op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (61)%Z (20)%Z)) [shift (-22)%Z;shift (-22)%Z;kill 61].
Definition pass1754 : plan := Plan
  ([op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0] ++
[ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1] ++
[op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (56)%Z;shift (17)%Z].
Definition pass1755 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(3)%Z;(-8)%Z] 2 (31)%Z (8)%Z)) [shift (-47)%Z;kill 31].
Definition pass1756 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 1;oz;op1 1;op1 0;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (35)%Z;make 7].
Definition pass1757 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(3)%Z] 1 (20)%Z (5)%Z)) [kill 20;shift (-16)%Z].
Definition pass1758 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (41)%Z].

Definition plans00 : list plan :=
  [pass0000;pass0001;pass0002;pass0003;pass0004;pass0005;pass0006;pass0007] ++
[pass0008;pass0009;pass0010;pass0011;pass0012;pass0013;pass0014;pass0015] ++
[pass0016;pass0017;pass0018;pass0019;pass0020;pass0021;pass0022;pass0023] ++
[pass0024;pass0025;pass0026;pass0027;pass0028;pass0029;pass0030;pass0031] ++
[pass0032;pass0033;pass0034;pass0035;pass0036;pass0037;pass0038;pass0039] ++
[pass0040;pass0041;pass0042;pass0043;pass0044;pass0045;pass0046;pass0047].

Definition plans01 : list plan :=
  [pass0048;pass0049;pass0050;pass0051;pass0052;pass0053;pass0054;pass0055] ++
[pass0056;pass0057;pass0058;pass0059;pass0060;pass0061;pass0062;pass0063] ++
[pass0064;pass0065;pass0066;pass0067;pass0068;pass0069;pass0070;pass0071] ++
[pass0072;pass0073;pass0074;pass0075;pass0076;pass0077;pass0078;pass0079] ++
[pass0080;pass0081;pass0082;pass0083;pass0084;pass0085;pass0086;pass0087] ++
[pass0088;pass0089;pass0090;pass0091;pass0092;pass0093;pass0094;pass0095].

Definition plans02 : list plan :=
  [pass0096;pass0097;pass0098;pass0099;pass0100;pass0101;pass0102;pass0103] ++
[pass0104;pass0105;pass0106;pass0107;pass0108;pass0109;pass0110;pass0111] ++
[pass0112;pass0113;pass0114;pass0115;pass0116;pass0117;pass0118;pass0119] ++
[pass0120;pass0121;pass0122;pass0123;pass0124;pass0125;pass0126;pass0127] ++
[pass0128;pass0129;pass0130;pass0131;pass0132;pass0133;pass0134;pass0135] ++
[pass0136;pass0137;pass0138;pass0139;pass0140;pass0141;pass0142;pass0143].

Definition plans03 : list plan :=
  [pass0144;pass0145;pass0146;pass0147;pass0148;pass0149;pass0150;pass0151] ++
[pass0152;pass0153;pass0154;pass0155;pass0156;pass0157;pass0158;pass0159] ++
[pass0160;pass0161;pass0162;pass0163;pass0164;pass0165;pass0166;pass0167] ++
[pass0168;pass0169;pass0170;pass0171;pass0172;pass0173;pass0174;pass0175] ++
[pass0176;pass0177;pass0178;pass0179;pass0180;pass0181;pass0182;pass0183] ++
[pass0184;pass0185;pass0186;pass0187;pass0188;pass0189;pass0190;pass0191].

Definition plans04 : list plan :=
  [pass0192;pass0193;pass0194;pass0195;pass0196;pass0197;pass0198;pass0199] ++
[pass0200;pass0201;pass0202;pass0203;pass0204;pass0205;pass0206;pass0207] ++
[pass0208;pass0209;pass0210;pass0211;pass0212;pass0213;pass0214;pass0215] ++
[pass0216;pass0217;pass0218;pass0219;pass0220;pass0221;pass0222;pass0223] ++
[pass0224;pass0225;pass0226;pass0227;pass0228;pass0229;pass0230;pass0231] ++
[pass0232;pass0233;pass0234;pass0235;pass0236;pass0237;pass0238;pass0239].

Definition plans05 : list plan :=
  [pass0240;pass0241;pass0242;pass0243;pass0244;pass0245;pass0246;pass0247] ++
[pass0248;pass0249;pass0250;pass0251;pass0252;pass0253;pass0254;pass0255] ++
[pass0256;pass0257;pass0258;pass0259;pass0260;pass0261;pass0262;pass0263] ++
[pass0264;pass0265;pass0266;pass0267;pass0268;pass0269;pass0270;pass0271] ++
[pass0272;pass0273;pass0274;pass0275;pass0276;pass0277;pass0278;pass0279] ++
[pass0280;pass0281;pass0282;pass0283;pass0284;pass0285;pass0286;pass0287].

Definition plans06 : list plan :=
  [pass0288;pass0289;pass0290;pass0291;pass0292;pass0293;pass0294;pass0295] ++
[pass0296;pass0297;pass0298;pass0299;pass0300;pass0301;pass0302;pass0303] ++
[pass0304;pass0305;pass0306;pass0307;pass0308;pass0309;pass0310;pass0311] ++
[pass0312;pass0313;pass0314;pass0315;pass0316;pass0317;pass0318;pass0319] ++
[pass0320;pass0321;pass0322;pass0323;pass0324;pass0325;pass0326;pass0327] ++
[pass0328;pass0329;pass0330;pass0331;pass0332;pass0333;pass0334;pass0335].

Definition plans07 : list plan :=
  [pass0336;pass0337;pass0338;pass0339;pass0340;pass0341;pass0342;pass0343] ++
[pass0344;pass0345;pass0346;pass0347;pass0348;pass0349;pass0350;pass0351] ++
[pass0352;pass0353;pass0354;pass0355;pass0356;pass0357;pass0358;pass0359] ++
[pass0360;pass0361;pass0362;pass0363;pass0364;pass0365;pass0366;pass0367] ++
[pass0368;pass0369;pass0370;pass0371;pass0372;pass0373;pass0374;pass0375] ++
[pass0376;pass0377;pass0378;pass0379;pass0380;pass0381;pass0382;pass0383].

Definition plans08 : list plan :=
  [pass0384;pass0385;pass0386;pass0387;pass0388;pass0389;pass0390;pass0391] ++
[pass0392;pass0393;pass0394;pass0395;pass0396;pass0397;pass0398;pass0399] ++
[pass0400;pass0401;pass0402;pass0403;pass0404;pass0405;pass0406;pass0407] ++
[pass0408;pass0409;pass0410;pass0411;pass0412;pass0413;pass0414;pass0415] ++
[pass0416;pass0417;pass0418;pass0419;pass0420;pass0421;pass0422;pass0423] ++
[pass0424;pass0425;pass0426;pass0427;pass0428;pass0429;pass0430;pass0431].

Definition plans09 : list plan :=
  [pass0432;pass0433;pass0434;pass0435;pass0436;pass0437;pass0438;pass0439] ++
[pass0440;pass0441;pass0442;pass0443;pass0444;pass0445;pass0446;pass0447] ++
[pass0448;pass0449;pass0450;pass0451;pass0452;pass0453;pass0454;pass0455] ++
[pass0456;pass0457;pass0458;pass0459;pass0460;pass0461;pass0462;pass0463] ++
[pass0464;pass0465;pass0466;pass0467;pass0468;pass0469;pass0470;pass0471] ++
[pass0472;pass0473;pass0474;pass0475;pass0476;pass0477;pass0478;pass0479].

Definition plans10 : list plan :=
  [pass0480;pass0481;pass0482;pass0483;pass0484;pass0485;pass0486;pass0487] ++
[pass0488;pass0489;pass0490;pass0491;pass0492;pass0493;pass0494;pass0495] ++
[pass0496;pass0497;pass0498;pass0499;pass0500;pass0501;pass0502;pass0503] ++
[pass0504;pass0505;pass0506;pass0507;pass0508;pass0509;pass0510;pass0511] ++
[pass0512;pass0513;pass0514;pass0515;pass0516;pass0517;pass0518;pass0519] ++
[pass0520;pass0521;pass0522;pass0523;pass0524;pass0525;pass0526;pass0527].

Definition plans11 : list plan :=
  [pass0528;pass0529;pass0530;pass0531;pass0532;pass0533;pass0534;pass0535] ++
[pass0536;pass0537;pass0538;pass0539;pass0540;pass0541;pass0542;pass0543] ++
[pass0544;pass0545;pass0546;pass0547;pass0548;pass0549;pass0550;pass0551] ++
[pass0552;pass0553;pass0554;pass0555;pass0556;pass0557;pass0558;pass0559] ++
[pass0560;pass0561;pass0562;pass0563;pass0564;pass0565;pass0566;pass0567] ++
[pass0568;pass0569;pass0570;pass0571;pass0572;pass0573;pass0574;pass0575].

Definition plans12 : list plan :=
  [pass0576;pass0577;pass0578;pass0579;pass0580;pass0581;pass0582;pass0583] ++
[pass0584;pass0585;pass0586;pass0587;pass0588;pass0589;pass0590;pass0591] ++
[pass0592;pass0593;pass0594;pass0595;pass0596;pass0597;pass0598;pass0599] ++
[pass0600;pass0601;pass0602;pass0603;pass0604;pass0605;pass0606;pass0607] ++
[pass0608;pass0609;pass0610;pass0611;pass0612;pass0613;pass0614;pass0615] ++
[pass0616;pass0617;pass0618;pass0619;pass0620;pass0621;pass0622;pass0623].

Definition plans13 : list plan :=
  [pass0624;pass0625;pass0626;pass0627;pass0628;pass0629;pass0630;pass0631] ++
[pass0632;pass0633;pass0634;pass0635;pass0636;pass0637;pass0638;pass0639] ++
[pass0640;pass0641;pass0642;pass0643;pass0644;pass0645;pass0646;pass0647] ++
[pass0648;pass0649;pass0650;pass0651;pass0652;pass0653;pass0654;pass0655] ++
[pass0656;pass0657;pass0658;pass0659;pass0660;pass0661;pass0662;pass0663] ++
[pass0664;pass0665;pass0666;pass0667;pass0668;pass0669;pass0670;pass0671].

Definition plans14 : list plan :=
  [pass0672;pass0673;pass0674;pass0675;pass0676;pass0677;pass0678;pass0679] ++
[pass0680;pass0681;pass0682;pass0683;pass0684;pass0685;pass0686;pass0687] ++
[pass0688;pass0689;pass0690;pass0691;pass0692;pass0693;pass0694;pass0695] ++
[pass0696;pass0697;pass0698;pass0699;pass0700;pass0701;pass0702;pass0703] ++
[pass0704;pass0705;pass0706;pass0707;pass0708;pass0709;pass0710;pass0711] ++
[pass0712;pass0713;pass0714;pass0715;pass0716;pass0717;pass0718;pass0719].

Definition plans15 : list plan :=
  [pass0720;pass0721;pass0722;pass0723;pass0724;pass0725;pass0726;pass0727] ++
[pass0728;pass0729;pass0730;pass0731;pass0732;pass0733;pass0734;pass0735] ++
[pass0736;pass0737;pass0738;pass0739;pass0740;pass0741;pass0742;pass0743] ++
[pass0744;pass0745;pass0746;pass0747;pass0748;pass0749;pass0750;pass0751] ++
[pass0752;pass0753;pass0754;pass0755;pass0756;pass0757;pass0758;pass0759] ++
[pass0760;pass0761;pass0762;pass0763;pass0764;pass0765;pass0766;pass0767].

Definition plans16 : list plan :=
  [pass0768;pass0769;pass0770;pass0771;pass0772;pass0773;pass0774;pass0775] ++
[pass0776;pass0777;pass0778;pass0779;pass0780;pass0781;pass0782;pass0783] ++
[pass0784;pass0785;pass0786;pass0787;pass0788;pass0789;pass0790;pass0791] ++
[pass0792;pass0793;pass0794;pass0795;pass0796;pass0797;pass0798;pass0799] ++
[pass0800;pass0801;pass0802;pass0803;pass0804;pass0805;pass0806;pass0807] ++
[pass0808;pass0809;pass0810;pass0811;pass0812;pass0813;pass0814;pass0815].

Definition plans17 : list plan :=
  [pass0816;pass0817;pass0818;pass0819;pass0820;pass0821;pass0822;pass0823] ++
[pass0824;pass0825;pass0826;pass0827;pass0828;pass0829;pass0830;pass0831] ++
[pass0832;pass0833;pass0834;pass0835;pass0836;pass0837;pass0838;pass0839] ++
[pass0840;pass0841;pass0842;pass0843;pass0844;pass0845;pass0846;pass0847] ++
[pass0848;pass0849;pass0850;pass0851;pass0852;pass0853;pass0854;pass0855] ++
[pass0856;pass0857;pass0858;pass0859;pass0860;pass0861;pass0862;pass0863].

Definition plans18 : list plan :=
  [pass0864;pass0865;pass0866;pass0867;pass0868;pass0869;pass0870;pass0871] ++
[pass0872;pass0873;pass0874;pass0875;pass0876;pass0877;pass0878;pass0879] ++
[pass0880;pass0881;pass0882;pass0883;pass0884;pass0885;pass0886;pass0887] ++
[pass0888;pass0889;pass0890;pass0891;pass0892;pass0893;pass0894;pass0895] ++
[pass0896;pass0897;pass0898;pass0899;pass0900;pass0901;pass0902;pass0903] ++
[pass0904;pass0905;pass0906;pass0907;pass0908;pass0909;pass0910;pass0911].

Definition plans19 : list plan :=
  [pass0912;pass0913;pass0914;pass0915;pass0916;pass0917;pass0918;pass0919] ++
[pass0920;pass0921;pass0922;pass0923;pass0924;pass0925;pass0926;pass0927] ++
[pass0928;pass0929;pass0930;pass0931;pass0932;pass0933;pass0934;pass0935] ++
[pass0936;pass0937;pass0938;pass0939;pass0940;pass0941;pass0942;pass0943] ++
[pass0944;pass0945;pass0946;pass0947;pass0948;pass0949;pass0950;pass0951] ++
[pass0952;pass0953;pass0954;pass0955;pass0956;pass0957;pass0958;pass0959].

Definition plans20 : list plan :=
  [pass0960;pass0961;pass0962;pass0963;pass0964;pass0965;pass0966;pass0967] ++
[pass0968;pass0969;pass0970;pass0971;pass0972;pass0973;pass0974;pass0975] ++
[pass0976;pass0977;pass0978;pass0979;pass0980;pass0981;pass0982;pass0983] ++
[pass0984;pass0985;pass0986;pass0987;pass0988;pass0989;pass0990;pass0991] ++
[pass0992;pass0993;pass0994;pass0995;pass0996;pass0997;pass0998;pass0999] ++
[pass1000;pass1001;pass1002;pass1003;pass1004;pass1005;pass1006;pass1007].

Definition plans21 : list plan :=
  [pass1008;pass1009;pass1010;pass1011;pass1012;pass1013;pass1014;pass1015] ++
[pass1016;pass1017;pass1018;pass1019;pass1020;pass1021;pass1022;pass1023] ++
[pass1024;pass1025;pass1026;pass1027;pass1028;pass1029;pass1030;pass1031] ++
[pass1032;pass1033;pass1034;pass1035;pass1036;pass1037;pass1038;pass1039] ++
[pass1040;pass1041;pass1042;pass1043;pass1044;pass1045;pass1046;pass1047] ++
[pass1048;pass1049;pass1050;pass1051;pass1052;pass1053;pass1054;pass1055].

Definition plans22 : list plan :=
  [pass1056;pass1057;pass1058;pass1059;pass1060;pass1061;pass1062;pass1063] ++
[pass1064;pass1065;pass1066;pass1067;pass1068;pass1069;pass1070;pass1071] ++
[pass1072;pass1073;pass1074;pass1075;pass1076;pass1077;pass1078;pass1079] ++
[pass1080;pass1081;pass1082;pass1083;pass1084;pass1085;pass1086;pass1087] ++
[pass1088;pass1089;pass1090;pass1091;pass1092;pass1093;pass1094;pass1095] ++
[pass1096;pass1097;pass1098;pass1099;pass1100;pass1101;pass1102;pass1103].

Definition plans23 : list plan :=
  [pass1104;pass1105;pass1106;pass1107;pass1108;pass1109;pass1110;pass1111] ++
[pass1112;pass1113;pass1114;pass1115;pass1116;pass1117;pass1118;pass1119] ++
[pass1120;pass1121;pass1122;pass1123;pass1124;pass1125;pass1126;pass1127] ++
[pass1128;pass1129;pass1130;pass1131;pass1132;pass1133;pass1134;pass1135] ++
[pass1136;pass1137;pass1138;pass1139;pass1140;pass1141;pass1142;pass1143] ++
[pass1144;pass1145;pass1146;pass1147;pass1148;pass1149;pass1150;pass1151].

Definition plans24 : list plan :=
  [pass1152;pass1153;pass1154;pass1155;pass1156;pass1157;pass1158;pass1159] ++
[pass1160;pass1161;pass1162;pass1163;pass1164;pass1165;pass1166;pass1167] ++
[pass1168;pass1169;pass1170;pass1171;pass1172;pass1173;pass1174;pass1175] ++
[pass1176;pass1177;pass1178;pass1179;pass1180;pass1181;pass1182;pass1183] ++
[pass1184;pass1185;pass1186;pass1187;pass1188;pass1189;pass1190;pass1191] ++
[pass1192;pass1193;pass1194;pass1195;pass1196;pass1197;pass1198;pass1199].

Definition plans25 : list plan :=
  [pass1200;pass1201;pass1202;pass1203;pass1204;pass1205;pass1206;pass1207] ++
[pass1208;pass1209;pass1210;pass1211;pass1212;pass1213;pass1214;pass1215] ++
[pass1216;pass1217;pass1218;pass1219;pass1220;pass1221;pass1222;pass1223] ++
[pass1224;pass1225;pass1226;pass1227;pass1228;pass1229;pass1230;pass1231] ++
[pass1232;pass1233;pass1234;pass1235;pass1236;pass1237;pass1238;pass1239] ++
[pass1240;pass1241;pass1242;pass1243;pass1244;pass1245;pass1246;pass1247].

Definition plans26 : list plan :=
  [pass1248;pass1249;pass1250;pass1251;pass1252;pass1253;pass1254;pass1255] ++
[pass1256;pass1257;pass1258;pass1259;pass1260;pass1261;pass1262;pass1263] ++
[pass1264;pass1265;pass1266;pass1267;pass1268;pass1269;pass1270;pass1271] ++
[pass1272;pass1273;pass1274;pass1275;pass1276;pass1277;pass1278;pass1279] ++
[pass1280;pass1281;pass1282;pass1283;pass1284;pass1285;pass1286;pass1287] ++
[pass1288;pass1289;pass1290;pass1291;pass1292;pass1293;pass1294;pass1295].

Definition plans27 : list plan :=
  [pass1296;pass1297;pass1298;pass1299;pass1300;pass1301;pass1302;pass1303] ++
[pass1304;pass1305;pass1306;pass1307;pass1308;pass1309;pass1310;pass1311] ++
[pass1312;pass1313;pass1314;pass1315;pass1316;pass1317;pass1318;pass1319] ++
[pass1320;pass1321;pass1322;pass1323;pass1324;pass1325;pass1326;pass1327] ++
[pass1328;pass1329;pass1330;pass1331;pass1332;pass1333;pass1334;pass1335] ++
[pass1336;pass1337;pass1338;pass1339;pass1340;pass1341;pass1342;pass1343].

Definition plans28 : list plan :=
  [pass1344;pass1345;pass1346;pass1347;pass1348;pass1349;pass1350;pass1351] ++
[pass1352;pass1353;pass1354;pass1355;pass1356;pass1357;pass1358;pass1359] ++
[pass1360;pass1361;pass1362;pass1363;pass1364;pass1365;pass1366;pass1367] ++
[pass1368;pass1369;pass1370;pass1371;pass1372;pass1373;pass1374;pass1375] ++
[pass1376;pass1377;pass1378;pass1379;pass1380;pass1381;pass1382;pass1383] ++
[pass1384;pass1385;pass1386;pass1387;pass1388;pass1389;pass1390;pass1391].

Definition plans29 : list plan :=
  [pass1392;pass1393;pass1394;pass1395;pass1396;pass1397;pass1398;pass1399] ++
[pass1400;pass1401;pass1402;pass1403;pass1404;pass1405;pass1406;pass1407] ++
[pass1408;pass1409;pass1410;pass1411;pass1412;pass1413;pass1414;pass1415] ++
[pass1416;pass1417;pass1418;pass1419;pass1420;pass1421;pass1422;pass1423] ++
[pass1424;pass1425;pass1426;pass1427;pass1428;pass1429;pass1430;pass1431] ++
[pass1432;pass1433;pass1434;pass1435;pass1436;pass1437;pass1438;pass1439].

Definition plans30 : list plan :=
  [pass1440;pass1441;pass1442;pass1443;pass1444;pass1445;pass1446;pass1447] ++
[pass1448;pass1449;pass1450;pass1451;pass1452;pass1453;pass1454;pass1455] ++
[pass1456;pass1457;pass1458;pass1459;pass1460;pass1461;pass1462;pass1463] ++
[pass1464;pass1465;pass1466;pass1467;pass1468;pass1469;pass1470;pass1471] ++
[pass1472;pass1473;pass1474;pass1475;pass1476;pass1477;pass1478;pass1479] ++
[pass1480;pass1481;pass1482;pass1483;pass1484;pass1485;pass1486;pass1487].

Definition plans31 : list plan :=
  [pass1488;pass1489;pass1490;pass1491;pass1492;pass1493;pass1494;pass1495] ++
[pass1496;pass1497;pass1498;pass1499;pass1500;pass1501;pass1502;pass1503] ++
[pass1504;pass1505;pass1506;pass1507;pass1508;pass1509;pass1510;pass1511] ++
[pass1512;pass1513;pass1514;pass1515;pass1516;pass1517;pass1518;pass1519] ++
[pass1520;pass1521;pass1522;pass1523;pass1524;pass1525;pass1526;pass1527] ++
[pass1528;pass1529;pass1530;pass1531;pass1532;pass1533;pass1534;pass1535].

Definition plans32 : list plan :=
  [pass1536;pass1537;pass1538;pass1539;pass1540;pass1541;pass1542;pass1543] ++
[pass1544;pass1545;pass1546;pass1547;pass1548;pass1549;pass1550;pass1551] ++
[pass1552;pass1553;pass1554;pass1555;pass1556;pass1557;pass1558;pass1559] ++
[pass1560;pass1561;pass1562;pass1563;pass1564;pass1565;pass1566;pass1567] ++
[pass1568;pass1569;pass1570;pass1571;pass1572;pass1573;pass1574;pass1575] ++
[pass1576;pass1577;pass1578;pass1579;pass1580;pass1581;pass1582;pass1583].

Definition plans33 : list plan :=
  [pass1584;pass1585;pass1586;pass1587;pass1588;pass1589;pass1590;pass1591] ++
[pass1592;pass1593;pass1594;pass1595;pass1596;pass1597;pass1598;pass1599] ++
[pass1600;pass1601;pass1602;pass1603;pass1604;pass1605;pass1606;pass1607] ++
[pass1608;pass1609;pass1610;pass1611;pass1612;pass1613;pass1614;pass1615] ++
[pass1616;pass1617;pass1618;pass1619;pass1620;pass1621;pass1622;pass1623] ++
[pass1624;pass1625;pass1626;pass1627;pass1628;pass1629;pass1630;pass1631].

Definition plans34 : list plan :=
  [pass1632;pass1633;pass1634;pass1635;pass1636;pass1637;pass1638;pass1639] ++
[pass1640;pass1641;pass1642;pass1643;pass1644;pass1645;pass1646;pass1647] ++
[pass1648;pass1649;pass1650;pass1651;pass1652;pass1653;pass1654;pass1655] ++
[pass1656;pass1657;pass1658;pass1659;pass1660;pass1661;pass1662;pass1663] ++
[pass1664;pass1665;pass1666;pass1667;pass1668;pass1669;pass1670;pass1671] ++
[pass1672;pass1673;pass1674;pass1675;pass1676;pass1677;pass1678;pass1679].

Definition plans35 : list plan :=
  [pass1680;pass1681;pass1682;pass1683;pass1684;pass1685;pass1686;pass1687] ++
[pass1688;pass1689;pass1690;pass1691;pass1692;pass1693;pass1694;pass1695] ++
[pass1696;pass1697;pass1698;pass1699;pass1700;pass1701;pass1702;pass1703] ++
[pass1704;pass1705;pass1706;pass1707;pass1708;pass1709;pass1710;pass1711] ++
[pass1712;pass1713;pass1714;pass1715;pass1716;pass1717;pass1718;pass1719] ++
[pass1720;pass1721;pass1722;pass1723;pass1724;pass1725;pass1726;pass1727].

Definition plans36 : list plan :=
  [pass1728;pass1729;pass1730;pass1731;pass1732;pass1733;pass1734;pass1735] ++
[pass1736;pass1737;pass1738;pass1739;pass1740;pass1741;pass1742;pass1743] ++
[pass1744;pass1745;pass1746;pass1747;pass1748;pass1749;pass1750;pass1751] ++
[pass1752;pass1753;pass1754;pass1755;pass1756;pass1757;pass1758].

Definition plans :=
  plans00 ++
  plans01 ++
  plans02 ++
  plans03 ++
  plans04 ++
  plans05 ++
  plans06 ++
  plans07 ++
  plans08 ++
  plans09 ++
  plans10 ++
  plans11 ++
  plans12 ++
  plans13 ++
  plans14 ++
  plans15 ++
  plans16 ++
  plans17 ++
  plans18 ++
  plans19 ++
  plans20 ++
  plans21 ++
  plans22 ++
  plans23 ++
  plans24 ++
  plans25 ++
  plans26 ++
  plans27 ++
  plans28 ++
  plans29 ++
  plans30 ++
  plans31 ++
  plans32 ++
  plans33 ++
  plans34 ++
  plans35 ++
  plans36.
Lemma plans_count : length plans=1759.
Proof. vm_compute. reflexivity. Qed.
