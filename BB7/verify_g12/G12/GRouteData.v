(** Generated certificate data for the E run. Regeneration is optional.
    Untrusted word hints, SHA-256 3708c1102034a39559e3d8412659b1bfd4985a1b5850afff58917f207a8bf9c1. *)
From G12 Require Export GPlan.
Open Scope nat_scope.

Definition pass000 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [make 7].
Definition pass001 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (68)%Z (16)%Z)) [shift (-27)%Z].
Definition pass002 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass003 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (17)%Z (5)%Z)) [kill 17;shift (0)%Z].
Definition pass004 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 7;shift (19)%Z].
Definition pass005 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (84)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-66)%Z].
Definition pass006 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (36)%Z;shift (26)%Z;shift (-12)%Z;make 23].
Definition pass007 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (70)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 70;shift (-72)%Z].
Definition pass008 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (115)%Z;shift (77)%Z;shift (178)%Z].
Definition pass009 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(10)%Z] 2 (28)%Z (8)%Z)) [shift (-16)%Z;kill 28;shift (-16)%Z].
Definition pass010 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2])
  None [shift (26)%Z;shift (68)%Z].
Definition pass011 : plan := Plan
  ([ov 0;ov 2])
  (Some (Recur [(-1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-40)%Z].
Definition pass012 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2])
  None [shift (44)%Z].
Definition pass013 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2])
  (Some (Recur [(3)%Z] 0 (72)%Z (16)%Z)) [shift (-26)%Z].
Definition pass014 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass015 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (18)%Z (5)%Z)) [kill 18;shift (0)%Z].
Definition pass016 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 8;make 5;shift (19)%Z].
Definition pass017 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (100)%Z (20)%Z)) [shift (-24)%Z;shift (-24)%Z;shift (-74)%Z].
Definition pass018 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2] ++
[ov 0;ov 0;ov 0])
  None [shift (46)%Z;shift (36)%Z;shift (-4)%Z;make 23].
Definition pass019 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (54)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 54;shift (-72)%Z].
Definition pass020 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (113)%Z;shift (72)%Z;shift (166)%Z].
Definition pass021 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(10)%Z] 2 (27)%Z (8)%Z)) [shift (-16)%Z;kill 27;shift (-16)%Z].
Definition pass022 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2])
  None [shift (27)%Z;shift (67)%Z].
Definition pass023 : plan := Plan
  ([ov 0;ov 2])
  (Some (Recur [(-1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-60)%Z].
Definition pass024 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [make 7;shift (16)%Z].
Definition pass025 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(3)%Z;(-8)%Z] 2 (29)%Z (8)%Z)) [shift (-16)%Z;kill 29].
Definition pass026 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1])
  None [shift (30)%Z].
Definition pass027 : plan := Plan
  ([op1 1;op1 1])
  (Some (Recur [(-1)%Z] 1 (4)%Z (1)%Z)) [kill 4].
Definition pass028 : plan := Plan
  ([op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [make 7].
Definition pass029 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (78)%Z (16)%Z)) [shift (-27)%Z].
Definition pass030 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass031 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (17)%Z (5)%Z)) [kill 17;shift (0)%Z].
Definition pass032 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 35;make 5;shift (18)%Z].
Definition pass033 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (94)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-66)%Z].
Definition pass034 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (38)%Z;shift (27)%Z;shift (-12)%Z;make 23].
Definition pass035 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (65)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 65;shift (-72)%Z].
Definition pass036 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0] ++
[ov 2;ov 0;ov 2])
  None [shift (110)%Z;shift (94)%Z;shift (154)%Z].
Definition pass037 : plan := Plan
  ([ov 0;ov 2])
  (Some (Recur [(0)%Z;(-1)%Z;(0)%Z] 2 (4)%Z (1)%Z)) [shift (-30)%Z;kill 4;shift (-28)%Z].
Definition pass038 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (13)%Z;shift (15)%Z].
Definition pass039 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(-3)%Z;(-2)%Z] 2 (0)%Z (2)%Z)) [shift (-54)%Z;kill 0].
Definition pass040 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1] ++
[oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0])
  None [shift (35)%Z].
Definition pass041 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0])
  (Some (Recur [(-3)%Z] 1 (8)%Z (3)%Z)) [kill 8].
Definition pass042 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1] ++
[oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0] ++
[ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [make 7].
Definition pass043 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (74)%Z (16)%Z)) [shift (-27)%Z].
Definition pass044 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ow;ov 2;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass045 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (16)%Z (5)%Z)) [kill 16;shift (0)%Z].
Definition pass046 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 6;shift (18)%Z].
Definition pass047 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (96)%Z (20)%Z)) [shift (-24)%Z;shift (-24)%Z;shift (-74)%Z].
Definition pass048 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0] ++
[ov 0])
  None [shift (44)%Z;shift (36)%Z;shift (-4)%Z;make 23].
Definition pass049 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (65)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 65;shift (-72)%Z].
Definition pass050 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0] ++
[ov 2;ov 0;ov 2])
  None [shift (110)%Z;shift (94)%Z;shift (154)%Z].
Definition pass051 : plan := Plan
  ([ov 0;ov 2])
  (Some (Recur [(0)%Z;(-1)%Z;(0)%Z] 2 (4)%Z (1)%Z)) [shift (-30)%Z;kill 4;shift (-28)%Z].
Definition pass052 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (13)%Z;shift (15)%Z].
Definition pass053 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(-3)%Z;(-2)%Z] 2 (0)%Z (2)%Z)) [shift (-53)%Z;kill 0].
Definition pass054 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1])
  None [shift (39)%Z].
Definition pass055 : plan := Plan
  ([op1 1;op1 1])
  (Some (Recur [(-1)%Z] 1 (4)%Z (1)%Z)) [kill 4].
Definition pass056 : plan := Plan
  ([op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [make 7].
Definition pass057 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (74)%Z (16)%Z)) [shift (-27)%Z].
Definition pass058 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ow;ov 2;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass059 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (19)%Z (5)%Z)) [kill 19;shift (0)%Z].
Definition pass060 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 5;shift (20)%Z].
Definition pass061 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (82)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-66)%Z].
Definition pass062 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (36)%Z;shift (26)%Z;shift (-12)%Z;make 23].
Definition pass063 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (71)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 71;shift (-72)%Z].
Definition pass064 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2])
  None [shift (112)%Z;shift (96)%Z;shift (159)%Z].
Definition pass065 : plan := Plan
  ([ov 0;ov 2])
  (Some (Recur [(0)%Z;(-1)%Z;(0)%Z] 2 (4)%Z (1)%Z)) [shift (-25)%Z;kill 4;shift (-21)%Z].
Definition pass066 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (3)%Z;make 9;shift (4)%Z].
Definition pass067 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(-5)%Z;(4)%Z;(-4)%Z] 3 (16)%Z (4)%Z)) [shift (-47)%Z;shift (-8)%Z;kill 16].
Definition pass068 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (1)%Z;shift (30)%Z].
Definition pass069 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(-5)%Z;(0)%Z] 1 (14)%Z (5)%Z)) [kill 14;shift (-226)%Z].
Definition pass070 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0])
  None [make 11;make 85;shift (-6)%Z].
Definition pass071 : plan := Plan
  ([ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (71)%Z (20)%Z)) [shift (-22)%Z;shift (-24)%Z;kill 71].
Definition pass072 : plan := Plan
  ([ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1] ++
[op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0] ++
[ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (62)%Z;shift (16)%Z;make 21].
Definition pass073 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(10)%Z] 2 (25)%Z (8)%Z)) [shift (-27)%Z;kill 25;shift (-24)%Z].
Definition pass074 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9;shift (72)%Z].
Definition pass075 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z;(0)%Z] 1 (20)%Z (5)%Z)) [kill 20;shift (0)%Z;shift (0)%Z].
Definition pass076 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 12;make 5;shift (21)%Z;shift (0)%Z].
Definition pass077 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z] 0 (88)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-16)%Z;shift (-40)%Z].
Definition pass078 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (38)%Z;shift (30)%Z;shift (16)%Z;shift (6)%Z;make 21].
Definition pass079 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(-10)%Z;(10)%Z] 4 (35)%Z (10)%Z)) [shift (-80)%Z;shift (-80)%Z;shift (-123)%Z;kill 35;shift (-80)%Z].
Definition pass080 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0] ++
[ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0])
  None [shift (84)%Z;shift (74)%Z;shift (36)%Z;shift (61)%Z].
Definition pass081 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(-15)%Z] 3 (51)%Z (20)%Z)) [shift (-196)%Z;shift (-196)%Z;kill 51;shift (-258)%Z].
Definition pass082 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2] ++
[ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0] ++
[ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2] ++
[ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (249)%Z;shift (207)%Z;shift (212)%Z].
Definition pass083 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(3)%Z;(-8)%Z;(0)%Z] 2 (18)%Z (8)%Z)) [shift (-72)%Z;kill 18;shift (-73)%Z].
Definition pass084 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0])
  None [shift (90)%Z;shift (80)%Z].
Definition pass085 : plan := Plan
  ([ov 2;ov 0])
  (Some (Recur [(-1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-16)%Z].
Definition pass086 : plan := Plan
  ([ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;shift (24)%Z].
Definition pass087 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z] 0 (88)%Z (20)%Z)) [shift (-8)%Z;shift (-16)%Z].
Definition pass088 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (22)%Z;shift (3)%Z;make 9].
Definition pass089 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(4)%Z] 2 (18)%Z (5)%Z)) [shift (-6)%Z;kill 18;shift (0)%Z].
Definition pass090 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (-1)%Z;make 3;shift (20)%Z].
Definition pass091 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(-1)%Z;(1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (0)%Z;shift (0)%Z].
Definition pass092 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 8;make 5;shift (10)%Z;shift (0)%Z].
Definition pass093 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z] 0 (86)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass094 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1] ++
[op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (40)%Z;shift (31)%Z;shift (14)%Z;shift (-6)%Z].
Definition pass095 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(0)%Z;(-20)%Z] 4 (73)%Z (20)%Z)) [shift (-22)%Z;shift (-22)%Z;shift (-43)%Z;kill 73].
Definition pass096 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 2] ++
[ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (61)%Z;shift (48)%Z;shift (14)%Z].
Definition pass097 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(3)%Z;(2)%Z;(-10)%Z] 3 (37)%Z (10)%Z)) [shift (-8)%Z;shift (-8)%Z;kill 37].
Definition pass098 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1])
  None [shift (25)%Z;shift (12)%Z].
Definition pass099 : plan := Plan
  ([op1 1;op1 1])
  (Some (Recur [(0)%Z;(-1)%Z] 2 (4)%Z (1)%Z)) [shift (-2)%Z;kill 4].
Definition pass100 : plan := Plan
  ([op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2])
  None [shift (8)%Z].
Definition pass101 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2])
  (Some (Recur [(3)%Z] 0 (66)%Z (16)%Z)) [shift (-28)%Z].
Definition pass102 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ow;ov 2;ov 3;oz;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass103 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (20)%Z (5)%Z)) [kill 20;shift (0)%Z].
Definition pass104 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 5;shift (22)%Z].
Definition pass105 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (96)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass106 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2] ++
[ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (41)%Z;shift (32)%Z;shift (-6)%Z].
Definition pass107 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (75)%Z (20)%Z)) [shift (-22)%Z;shift (-22)%Z;kill 75].
Definition pass108 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (57)%Z;shift (22)%Z;make 9].
Definition pass109 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(4)%Z] 2 (20)%Z (5)%Z)) [shift (-24)%Z;kill 20;shift (-16)%Z].
Definition pass110 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (11)%Z;make 15;shift (36)%Z].
Definition pass111 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-3)%Z;(8)%Z;(0)%Z] 1 (9)%Z (3)%Z)) [kill 9;shift (2)%Z;shift (2)%Z].
Definition pass112 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;shift (59)%Z;shift (0)%Z].
Definition pass113 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (100)%Z (20)%Z)) [shift (-24)%Z;shift (-24)%Z;shift (-74)%Z].
Definition pass114 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2] ++
[ov 0;ov 0;ov 0])
  None [shift (46)%Z;shift (36)%Z;shift (-4)%Z;make 23].
Definition pass115 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (65)%Z (20)%Z)) [shift (-72)%Z;shift (-74)%Z;kill 65;shift (-72)%Z].
Definition pass116 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (118)%Z;shift (72)%Z;make 21;shift (154)%Z].
Definition pass117 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(10)%Z;(0)%Z] 2 (32)%Z (8)%Z)) [shift (-41)%Z;kill 32;shift (-40)%Z;shift (-40)%Z].
Definition pass118 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (35)%Z;make 9;shift (97)%Z;shift (40)%Z].
Definition pass119 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z;(0)%Z;(0)%Z] 1 (19)%Z (5)%Z)) [kill 19;shift (0)%Z;shift (0)%Z;shift (0)%Z].
Definition pass120 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 8;make 5;shift (22)%Z;shift (0)%Z;shift (0)%Z].
Definition pass121 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z;(0)%Z] 0 (90)%Z (20)%Z)) [shift (-8)%Z;shift (-8)%Z;shift (-8)%Z;shift (-8)%Z;shift (-25)%Z].
Definition pass122 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (23)%Z;shift (17)%Z;shift (8)%Z;shift (8)%Z;shift (3)%Z;make 9].
Definition pass123 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(0)%Z;(-5)%Z;(4)%Z] 5 (18)%Z (5)%Z)) [shift (0)%Z;shift (0)%Z;shift (-1)%Z;shift (-6)%Z;kill 18;shift (0)%Z].
Definition pass124 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (1)%Z;shift (0)%Z;shift (0)%Z;shift (-1)%Z;make 3;shift (19)%Z].
Definition pass125 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(-1)%Z;(1)%Z;(0)%Z] 4 (4)%Z (1)%Z)) [shift (-40)%Z;shift (-40)%Z;shift (-93)%Z;kill 4;shift (-119)%Z;shift (-41)%Z].
Definition pass126 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (46)%Z;shift (43)%Z;shift (12)%Z;make 23;shift (-8)%Z;make 110;shift (32)%Z].
Definition pass127 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z;(-40)%Z;(50)%Z;(0)%Z] 5 (113)%Z (40)%Z)) [shift (-72)%Z;shift (-72)%Z;shift (-135)%Z;shift (-72)%Z;kill 113;shift (-72)%Z;shift (-73)%Z].
Definition pass128 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (105)%Z;shift (97)%Z;shift (80)%Z;shift (135)%Z;shift (287)%Z;make 3;shift (80)%Z].
Definition pass129 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(-1)%Z;(0)%Z;(1)%Z;(0)%Z] 4 (4)%Z (1)%Z)) [shift (-40)%Z;shift (-40)%Z;shift (-83)%Z;kill 4;shift (-40)%Z;shift (-40)%Z;shift (-40)%Z].
Definition pass130 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (46)%Z;shift (40)%Z;shift (12)%Z;shift (61)%Z;shift (67)%Z;shift (32)%Z].
Definition pass131 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z;(10)%Z;(0)%Z] 3 (67)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 67;shift (-72)%Z;shift (-72)%Z;shift (-72)%Z].
Definition pass132 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (111)%Z;shift (92)%Z;make 3;shift (157)%Z;shift (133)%Z;shift (80)%Z].
Definition pass133 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(0)%Z;(-1)%Z;(1)%Z;(0)%Z;(0)%Z;(0)%Z] 2 (4)%Z (1)%Z)) [shift (-7)%Z;kill 4;shift (-2)%Z;shift (-2)%Z;shift (-2)%Z;shift (-2)%Z].
Definition pass134 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (1)%Z;shift (12)%Z;shift (6)%Z;shift (2)%Z;shift (2)%Z].
Definition pass135 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(-1)%Z;(0)%Z;(1)%Z;(0)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-24)%Z;shift (-24)%Z;shift (-24)%Z;shift (-24)%Z].
Definition pass136 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (29)%Z;shift (50)%Z;shift (24)%Z;shift (24)%Z].
Definition pass137 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z] 0 (96)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-16)%Z;shift (-66)%Z].
Definition pass138 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0] ++
[ov 0])
  None [shift (38)%Z;shift (27)%Z;shift (8)%Z;shift (-12)%Z;make 23].
Definition pass139 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(0)%Z;(-20)%Z;(15)%Z] 4 (60)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;shift (-89)%Z;kill 60;shift (-72)%Z].
Definition pass140 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (109)%Z;shift (99)%Z;shift (75)%Z;make 9;shift (150)%Z].
Definition pass141 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(-5)%Z;(4)%Z;(0)%Z] 3 (16)%Z (5)%Z)) [shift (-2)%Z;shift (-23)%Z;kill 16;shift (-2)%Z;shift (-2)%Z].
Definition pass142 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (9)%Z;shift (-6)%Z;make 21;shift (21)%Z;shift (2)%Z].
Definition pass143 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(10)%Z;(0)%Z;(0)%Z] 2 (26)%Z (8)%Z)) [shift (-25)%Z;kill 26;shift (-24)%Z;shift (-24)%Z;shift (-24)%Z].
Definition pass144 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9;shift (72)%Z;shift (24)%Z;shift (24)%Z].
Definition pass145 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z;(0)%Z;(0)%Z;(0)%Z] 1 (18)%Z (5)%Z)) [kill 18;shift (0)%Z;shift (0)%Z;shift (0)%Z;shift (0)%Z].
Definition pass146 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 43;make 5;shift (18)%Z;shift (0)%Z;shift (0)%Z;shift (0)%Z].
Definition pass147 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z;(0)%Z;(0)%Z] 0 (100)%Z (20)%Z)) [shift (-8)%Z;shift (-8)%Z;shift (-8)%Z;shift (-8)%Z;shift (-9)%Z;shift (-24)%Z].
Definition pass148 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (23)%Z;shift (19)%Z;shift (8)%Z;shift (8)%Z;shift (8)%Z;shift (3)%Z;make 9].
Definition pass149 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(0)%Z;(0)%Z;(-5)%Z;(4)%Z] 6 (20)%Z (5)%Z)) [shift (-8)%Z;shift (-8)%Z;shift (-8)%Z;shift (-8)%Z;shift (-59)%Z;kill 20;shift (-8)%Z].
Definition pass150 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (15)%Z;shift (10)%Z;shift (0)%Z;shift (0)%Z;shift (-20)%Z;make 25;make 13;shift (21)%Z].
Definition pass151 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(0)%Z;(0)%Z;(-20)%Z;(15)%Z;(10)%Z;(0)%Z] 5 (68)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;shift (-73)%Z;shift (-75)%Z;kill 68;shift (-72)%Z;shift (-72)%Z;shift (-72)%Z].
Definition pass152 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (113)%Z;shift (100)%Z;shift (80)%Z;shift (79)%Z;shift (159)%Z;shift (135)%Z;shift (80)%Z].
Definition pass153 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(-1)%Z;(0)%Z;(1)%Z;(0)%Z] 4 (4)%Z (1)%Z)) [shift (-40)%Z;shift (-40)%Z;shift (-89)%Z;kill 4;shift (-134)%Z;shift (-40)%Z;shift (-40)%Z].
Definition pass154 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (46)%Z;shift (42)%Z;shift (12)%Z;make 23;shift (-8)%Z;shift (161)%Z;shift (32)%Z].
Definition pass155 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z;(-40)%Z;(50)%Z;(0)%Z] 5 (120)%Z (40)%Z)) [shift (-72)%Z;shift (-72)%Z;shift (-139)%Z;shift (-72)%Z;kill 120;shift (-72)%Z;shift (-73)%Z].
Definition pass156 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (105)%Z;shift (98)%Z;shift (80)%Z;shift (138)%Z;shift (296)%Z;make 3;shift (80)%Z].
Definition pass157 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(-1)%Z;(0)%Z;(1)%Z;(0)%Z] 4 (4)%Z (1)%Z)) [shift (-40)%Z;shift (-40)%Z;shift (-89)%Z;kill 4;shift (-134)%Z;shift (-40)%Z;shift (-40)%Z].
Definition pass158 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (47)%Z;shift (41)%Z;shift (12)%Z;make 23;shift (-8)%Z;shift (161)%Z;shift (32)%Z].
Definition pass159 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z;(-40)%Z;(50)%Z;(0)%Z] 5 (120)%Z (40)%Z)) [shift (-72)%Z;shift (-72)%Z;shift (-139)%Z;shift (-72)%Z;kill 120;shift (-72)%Z;shift (-73)%Z].
Definition pass160 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (107)%Z;shift (97)%Z;shift (80)%Z;shift (137)%Z;shift (296)%Z;make 3;shift (80)%Z].
Definition pass161 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(-1)%Z;(0)%Z;(1)%Z;(0)%Z] 4 (4)%Z (1)%Z)) [shift (-40)%Z;shift (-40)%Z;shift (-83)%Z;kill 4;shift (-40)%Z;shift (-40)%Z;shift (-40)%Z].
Definition pass162 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (45)%Z;shift (41)%Z;shift (12)%Z;shift (61)%Z;shift (68)%Z;shift (32)%Z].
Definition pass163 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z;(10)%Z;(0)%Z] 3 (71)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 71;shift (-72)%Z;shift (-72)%Z;shift (-72)%Z].
Definition pass164 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (118)%Z;shift (76)%Z;shift (180)%Z;shift (132)%Z;shift (80)%Z].
Definition pass165 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(10)%Z;(0)%Z;(0)%Z] 2 (25)%Z (8)%Z)) [shift (-16)%Z;kill 25;shift (-16)%Z;shift (-16)%Z;shift (-16)%Z].
Definition pass166 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (24)%Z;shift (65)%Z;shift (20)%Z;shift (16)%Z].
Definition pass167 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(-1)%Z;(0)%Z;(1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-40)%Z;shift (-40)%Z;shift (-40)%Z].
Definition pass168 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (44)%Z;shift (69)%Z;shift (40)%Z].
Definition pass169 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (88)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-66)%Z].
Definition pass170 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (38)%Z;shift (26)%Z;shift (-12)%Z;make 23].
Definition pass171 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (62)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 62;shift (-72)%Z].
Definition pass172 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (113)%Z;shift (75)%Z;shift (172)%Z].
Definition pass173 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(10)%Z] 2 (26)%Z (8)%Z)) [shift (-16)%Z;kill 26;shift (-16)%Z].
Definition pass174 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2])
  None [shift (27)%Z;shift (65)%Z].
Definition pass175 : plan := Plan
  ([ov 0;ov 2])
  (Some (Recur [(-1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-60)%Z].
Definition pass176 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [make 7;shift (16)%Z].
Definition pass177 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(3)%Z;(-8)%Z] 2 (32)%Z (8)%Z)) [shift (-40)%Z;kill 32].
Definition pass178 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2] ++
[ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0])
  None [shift (45)%Z].
Definition pass179 : plan := Plan
  ([ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0])
  (Some (Recur [(-3)%Z] 1 (9)%Z (3)%Z)) [kill 9].
Definition pass180 : plan := Plan
  ([ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1] ++
[oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 3;op1 1;op1 0;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [make 7].
Definition pass181 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (76)%Z (16)%Z)) [shift (-27)%Z].
Definition pass182 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass183 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (16)%Z (5)%Z)) [kill 16;shift (0)%Z].
Definition pass184 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 5;shift (19)%Z].
Definition pass185 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (100)%Z (20)%Z)) [shift (-24)%Z;shift (-24)%Z;shift (-74)%Z].
Definition pass186 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2] ++
[ov 0;ov 0;ov 0])
  None [shift (46)%Z;shift (36)%Z;shift (-4)%Z;make 23].
Definition pass187 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (58)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 58;shift (-72)%Z].
Definition pass188 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2] ++
[ov 2;ov 2;ov 2])
  None [shift (106)%Z;shift (66)%Z;shift (140)%Z].
Definition pass189 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(3)%Z;(-8)%Z;(0)%Z] 2 (23)%Z (8)%Z)) [shift (-72)%Z;kill 23;shift (-73)%Z].
Definition pass190 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2])
  None [shift (93)%Z;shift (80)%Z].
Definition pass191 : plan := Plan
  ([ov 0;ov 2])
  (Some (Recur [(-1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-27)%Z].
Definition pass192 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0])
  None [shift (17)%Z].
Definition pass193 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0])
  (Some (Recur [(-3)%Z] 1 (7)%Z (3)%Z)) [kill 7].
Definition pass194 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [make 7].
Definition pass195 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (68)%Z (16)%Z)) [shift (-27)%Z].
Definition pass196 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass197 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (19)%Z (5)%Z)) [kill 19;shift (0)%Z].
Definition pass198 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 12;make 5;shift (20)%Z].
Definition pass199 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (82)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass200 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0] ++
[ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (39)%Z;shift (31)%Z;shift (-6)%Z].
Definition pass201 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (61)%Z (20)%Z)) [shift (-22)%Z;shift (-22)%Z;kill 61].
Definition pass202 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (56)%Z;shift (17)%Z].
Definition pass203 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(3)%Z;(-8)%Z] 2 (31)%Z (8)%Z)) [shift (-16)%Z;kill 31].
Definition pass204 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1])
  None [shift (28)%Z].
Definition pass205 : plan := Plan
  ([op1 1;op1 1])
  (Some (Recur [(-1)%Z] 1 (4)%Z (1)%Z)) [kill 4].
Definition pass206 : plan := Plan
  ([op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 3;op1 1;op1 0;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [make 7].
Definition pass207 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (74)%Z (16)%Z)) [shift (-27)%Z].
Definition pass208 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ow;ov 2;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass209 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (20)%Z (5)%Z)) [kill 20;shift (0)%Z].
Definition pass210 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 9;make 5;shift (22)%Z].
Definition pass211 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (88)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-66)%Z].
Definition pass212 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (38)%Z;shift (26)%Z;shift (-12)%Z;make 23].
Definition pass213 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (53)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 53;shift (-72)%Z].
Definition pass214 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2])
  None [shift (105)%Z;shift (92)%Z;shift (145)%Z].
Definition pass215 : plan := Plan
  ([ov 0;ov 2])
  (Some (Recur [(0)%Z;(-1)%Z;(0)%Z] 2 (4)%Z (1)%Z)) [shift (-30)%Z;kill 4;shift (-28)%Z].
Definition pass216 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (13)%Z;shift (14)%Z].
Definition pass217 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(-3)%Z;(-2)%Z] 2 (0)%Z (2)%Z)) [shift (-53)%Z;kill 0].
Definition pass218 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1])
  None [shift (39)%Z].
Definition pass219 : plan := Plan
  ([op1 1;op1 1])
  (Some (Recur [(-1)%Z] 1 (4)%Z (1)%Z)) [kill 4].
Definition pass220 : plan := Plan
  ([op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [make 7].
Definition pass221 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (66)%Z (16)%Z)) [shift (-29)%Z].
Definition pass222 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass223 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (19)%Z (5)%Z)) [kill 19;shift (0)%Z].
Definition pass224 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 8;make 5;shift (22)%Z].
Definition pass225 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (90)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-66)%Z].
Definition pass226 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (37)%Z;shift (27)%Z;shift (-12)%Z;make 23].
Definition pass227 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (53)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 53;shift (-72)%Z].
Definition pass228 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (108)%Z;shift (95)%Z;shift (147)%Z].
Definition pass229 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(0)%Z;(-1)%Z;(1)%Z] 2 (4)%Z (1)%Z)) [shift (-33)%Z;kill 4;shift (-16)%Z].
Definition pass230 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0])
  None [shift (7)%Z;shift (18)%Z].
Definition pass231 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0])
  (Some (Recur [(-5)%Z;(-3)%Z] 1 (14)%Z (5)%Z)) [kill 14;shift (-100)%Z].
Definition pass232 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2] ++
[ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (75)%Z].
Definition pass233 : plan := Plan
  ([ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(-3)%Z] 1 (9)%Z (3)%Z)) [kill 9].
Definition pass234 : plan := Plan
  ([ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0])
  None [].
Definition pass235 : plan := Plan
  ([ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0])
  (Some (Recur [] 0 (30)%Z (6)%Z)) [].
Definition pass236 : plan := Plan
  ([ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ow;ov 2;ov 2;ov 0;ov 2;ov 2;ov 2;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0] ++
[ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [make 7].
Definition pass237 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (78)%Z (16)%Z)) [shift (-27)%Z].
Definition pass238 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass239 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (19)%Z (5)%Z)) [kill 19;shift (0)%Z].
Definition pass240 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 10;shift (22)%Z].
Definition pass241 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (84)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass242 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (40)%Z;shift (30)%Z;shift (-6)%Z].
Definition pass243 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (67)%Z (20)%Z)) [shift (-22)%Z;shift (-22)%Z;kill 67].
Definition pass244 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0])
  None [shift (52)%Z;shift (22)%Z;make 9].
Definition pass245 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(4)%Z] 2 (19)%Z (5)%Z)) [shift (-17)%Z;kill 19;shift (0)%Z].
Definition pass246 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (-5)%Z;make 9;shift (22)%Z].
Definition pass247 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z;(0)%Z] 1 (19)%Z (5)%Z)) [kill 19;shift (0)%Z;shift (0)%Z].
Definition pass248 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 5;shift (21)%Z;shift (0)%Z].
Definition pass249 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z] 0 (82)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass250 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0] ++
[ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (39)%Z;shift (30)%Z;shift (14)%Z;shift (-6)%Z].
Definition pass251 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(0)%Z;(-20)%Z] 4 (71)%Z (20)%Z)) [shift (-38)%Z;shift (-38)%Z;shift (-88)%Z;kill 71].
Definition pass252 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (76)%Z;shift (62)%Z;shift (12)%Z;make 23].
Definition pass253 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (68)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 68;shift (-72)%Z].
Definition pass254 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (112)%Z;shift (77)%Z;make 9;shift (156)%Z].
Definition pass255 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(4)%Z;(0)%Z] 2 (17)%Z (5)%Z)) [shift (-8)%Z;kill 17;shift (-8)%Z;shift (-8)%Z].
Definition pass256 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (20)%Z;make 5;shift (28)%Z;shift (8)%Z].
Definition pass257 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z] 0 (96)%Z (20)%Z)) [shift (-8)%Z;shift (-8)%Z;shift (-9)%Z;shift (-24)%Z].
Definition pass258 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (23)%Z;shift (18)%Z;shift (8)%Z;shift (3)%Z;make 9].
Definition pass259 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(-5)%Z;(4)%Z] 4 (16)%Z (5)%Z)) [shift (-8)%Z;shift (-8)%Z;shift (-58)%Z;kill 16;shift (-8)%Z].
Definition pass260 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (15)%Z;shift (10)%Z;shift (-20)%Z;make 24;make 13;shift (18)%Z].
Definition pass261 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z;(10)%Z;(0)%Z] 3 (58)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 58;shift (-72)%Z;shift (-72)%Z;shift (-72)%Z].
Definition pass262 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (109)%Z;shift (92)%Z;shift (150)%Z;shift (130)%Z;shift (80)%Z].
Definition pass263 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(0)%Z;(-1)%Z;(0)%Z;(1)%Z;(0)%Z] 2 (4)%Z (1)%Z)) [shift (-30)%Z;kill 4;shift (-28)%Z;shift (-24)%Z;shift (-24)%Z].
Definition pass264 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (13)%Z;shift (14)%Z;shift (47)%Z;shift (16)%Z].
Definition pass265 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-3)%Z;(-2)%Z;(10)%Z;(0)%Z] 2 (0)%Z (2)%Z)) [shift (-57)%Z;kill 0;shift (-32)%Z;shift (-33)%Z].
Definition pass266 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (39)%Z;shift (115)%Z;make 3;shift (40)%Z].
Definition pass267 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(-1)%Z;(0)%Z;(1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-8)%Z;shift (-8)%Z;shift (-8)%Z].
Definition pass268 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;shift (17)%Z;shift (18)%Z;shift (8)%Z].
Definition pass269 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z] 0 (90)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass270 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1] ++
[op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (39)%Z;shift (32)%Z;shift (14)%Z;shift (-6)%Z].
Definition pass271 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(0)%Z;(-20)%Z] 4 (66)%Z (20)%Z)) [shift (-14)%Z;shift (-14)%Z;shift (-18)%Z;kill 66].
Definition pass272 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1])
  None [shift (46)%Z;shift (34)%Z;shift (15)%Z].
Definition pass273 : plan := Plan
  ([op1 1;op1 1])
  (Some (Recur [(0)%Z;(0)%Z;(-1)%Z] 3 (4)%Z (1)%Z)) [shift (0)%Z;shift (-17)%Z;kill 4].
Definition pass274 : plan := Plan
  ([op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (1)%Z;shift (-5)%Z;make 9].
Definition pass275 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(4)%Z] 2 (18)%Z (5)%Z)) [shift (-7)%Z;kill 18;shift (0)%Z].
Definition pass276 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (-1)%Z;make 3;shift (20)%Z].
Definition pass277 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(-1)%Z;(1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (0)%Z;shift (0)%Z].
Definition pass278 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;shift (20)%Z;shift (0)%Z].
Definition pass279 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (92)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass280 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2] ++
[ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (40)%Z;shift (32)%Z;shift (-6)%Z].
Definition pass281 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (73)%Z (20)%Z)) [shift (-22)%Z;shift (-22)%Z;kill 73].
Definition pass282 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 2] ++
[ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (60)%Z;shift (19)%Z].
Definition pass283 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(3)%Z;(-8)%Z] 2 (32)%Z (8)%Z)) [shift (-16)%Z;kill 32].
Definition pass284 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1])
  None [shift (29)%Z].
Definition pass285 : plan := Plan
  ([op1 1;op1 1])
  (Some (Recur [(-1)%Z] 1 (4)%Z (1)%Z)) [kill 4].
Definition pass286 : plan := Plan
  ([op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [make 7].
Definition pass287 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (72)%Z (16)%Z)) [shift (-27)%Z].
Definition pass288 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 2;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass289 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (19)%Z (5)%Z)) [kill 19;shift (0)%Z].
Definition pass290 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 8;make 5;shift (20)%Z].
Definition pass291 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (98)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass292 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2] ++
[ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (42)%Z;shift (32)%Z;shift (-6)%Z].
Definition pass293 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (77)%Z (20)%Z)) [shift (-22)%Z;shift (-22)%Z;kill 77].
Definition pass294 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (62)%Z;shift (20)%Z].
Definition pass295 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(3)%Z;(-8)%Z] 2 (27)%Z (8)%Z)) [shift (-16)%Z;kill 27].
Definition pass296 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1])
  None [shift (25)%Z].
Definition pass297 : plan := Plan
  ([op1 1;op1 1])
  (Some (Recur [(-1)%Z] 1 (4)%Z (1)%Z)) [kill 4].
Definition pass298 : plan := Plan
  ([op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 3;op1 1;op1 0;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [make 7].
Definition pass299 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (80)%Z (16)%Z)) [shift (-25)%Z].
Definition pass300 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass301 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (20)%Z (5)%Z)) [kill 20;shift (0)%Z].
Definition pass302 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 8;make 5;shift (23)%Z].
Definition pass303 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (96)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass304 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2] ++
[ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (41)%Z;shift (32)%Z;shift (-6)%Z].
Definition pass305 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (72)%Z (20)%Z)) [shift (-22)%Z;shift (-22)%Z;kill 72].
Definition pass306 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (62)%Z;shift (16)%Z;make 21].
Definition pass307 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(10)%Z] 2 (27)%Z (8)%Z)) [shift (-16)%Z;kill 27;shift (-16)%Z].
Definition pass308 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0])
  None [shift (29)%Z;shift (66)%Z].
Definition pass309 : plan := Plan
  ([ov 2;ov 0])
  (Some (Recur [(-1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-30)%Z].
Definition pass310 : plan := Plan
  ([ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0])
  None [shift (17)%Z].
Definition pass311 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0])
  (Some (Recur [(-3)%Z] 1 (7)%Z (3)%Z)) [kill 7].
Definition pass312 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [make 7].
Definition pass313 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (76)%Z (16)%Z)) [shift (-27)%Z].
Definition pass314 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass315 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (17)%Z (5)%Z)) [kill 17;shift (0)%Z].
Definition pass316 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 12;shift (19)%Z].
Definition pass317 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (84)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass318 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (40)%Z;shift (30)%Z;shift (-6)%Z].
Definition pass319 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (76)%Z (20)%Z)) [shift (-22)%Z;shift (-22)%Z;kill 76].
Definition pass320 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (63)%Z;shift (16)%Z;make 21].
Definition pass321 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(10)%Z] 2 (26)%Z (8)%Z)) [shift (-27)%Z;kill 26;shift (-24)%Z].
Definition pass322 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9;shift (73)%Z].
Definition pass323 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z;(0)%Z] 1 (18)%Z (5)%Z)) [kill 18;shift (0)%Z;shift (0)%Z].
Definition pass324 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 12;shift (21)%Z;shift (0)%Z].
Definition pass325 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z] 0 (98)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-16)%Z;shift (-40)%Z].
Definition pass326 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (39)%Z;shift (31)%Z;shift (16)%Z;shift (6)%Z;make 21].
Definition pass327 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(-10)%Z;(10)%Z] 4 (36)%Z (10)%Z)) [shift (-80)%Z;shift (-80)%Z;shift (-123)%Z;kill 36;shift (-80)%Z].
Definition pass328 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2] ++
[ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0])
  None [shift (83)%Z;shift (75)%Z;shift (36)%Z;shift (62)%Z].
Definition pass329 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(-15)%Z] 3 (51)%Z (20)%Z)) [shift (-196)%Z;shift (-196)%Z;kill 51;shift (-238)%Z].
Definition pass330 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2] ++
[ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0] ++
[ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 0] ++
[ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (257)%Z;shift (216)%Z;shift (220)%Z].
Definition pass331 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(10)%Z] 2 (28)%Z (8)%Z)) [shift (-16)%Z;kill 28;shift (-16)%Z].
Definition pass332 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0])
  None [shift (29)%Z;shift (67)%Z].
Definition pass333 : plan := Plan
  ([ov 2;ov 0])
  (Some (Recur [(-1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-58)%Z].
Definition pass334 : plan := Plan
  ([ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [make 7;shift (16)%Z].
Definition pass335 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(3)%Z;(-8)%Z] 2 (28)%Z (8)%Z)) [shift (-16)%Z;kill 28].
Definition pass336 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1])
  None [shift (29)%Z].
Definition pass337 : plan := Plan
  ([op1 1;op1 1])
  (Some (Recur [(-1)%Z] 1 (4)%Z (1)%Z)) [kill 4].
Definition pass338 : plan := Plan
  ([op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [make 7].
Definition pass339 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (72)%Z (16)%Z)) [shift (-27)%Z].
Definition pass340 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 2;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass341 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (20)%Z (5)%Z)) [kill 20;shift (0)%Z].
Definition pass342 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 8;make 5;shift (23)%Z].
Definition pass343 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (92)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass344 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2] ++
[ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (42)%Z;shift (31)%Z;shift (-6)%Z].
Definition pass345 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (72)%Z (20)%Z)) [shift (-22)%Z;shift (-22)%Z;kill 72].
Definition pass346 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (60)%Z;shift (17)%Z;make 21].
Definition pass347 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(10)%Z] 2 (29)%Z (8)%Z)) [shift (-16)%Z;kill 29;shift (-16)%Z].
Definition pass348 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0])
  None [shift (30)%Z;shift (68)%Z].
Definition pass349 : plan := Plan
  ([ov 2;ov 0])
  (Some (Recur [(-1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-30)%Z].
Definition pass350 : plan := Plan
  ([ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0])
  None [shift (17)%Z].
Definition pass351 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0])
  (Some (Recur [(-3)%Z] 1 (7)%Z (3)%Z)) [kill 7].
Definition pass352 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 0;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [make 7].
Definition pass353 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (80)%Z (16)%Z)) [shift (-25)%Z].
Definition pass354 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass355 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (19)%Z (5)%Z)) [kill 19;shift (0)%Z].
Definition pass356 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 12;shift (21)%Z].
Definition pass357 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (94)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass358 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (40)%Z;shift (32)%Z;shift (-6)%Z].
Definition pass359 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (74)%Z (20)%Z)) [shift (-22)%Z;shift (-22)%Z;kill 74].
Definition pass360 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 2] ++
[ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1])
  None [shift (57)%Z;shift (39)%Z].
Definition pass361 : plan := Plan
  ([op1 1;op1 1])
  (Some (Recur [(0)%Z;(-1)%Z] 2 (4)%Z (1)%Z)) [shift (-16)%Z;kill 4].
Definition pass362 : plan := Plan
  ([op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (-5)%Z;make 9].
Definition pass363 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (19)%Z (5)%Z)) [kill 19;shift (0)%Z].
Definition pass364 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 10;shift (21)%Z].
Definition pass365 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (86)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass366 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1] ++
[op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (39)%Z;shift (31)%Z;shift (-6)%Z].
Definition pass367 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (70)%Z (20)%Z)) [shift (-22)%Z;shift (-22)%Z;kill 70].
Definition pass368 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1] ++
[op1 1])
  None [shift (55)%Z;shift (39)%Z].
Definition pass369 : plan := Plan
  ([op1 1;op1 1])
  (Some (Recur [(0)%Z;(-1)%Z] 2 (4)%Z (1)%Z)) [shift (-16)%Z;kill 4].
Definition pass370 : plan := Plan
  ([op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (-5)%Z;make 9].
Definition pass371 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (18)%Z (5)%Z)) [kill 18;shift (0)%Z].
Definition pass372 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 8;make 5;shift (21)%Z].
Definition pass373 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (88)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass374 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1] ++
[op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (41)%Z;shift (31)%Z;shift (-6)%Z].
Definition pass375 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (74)%Z (20)%Z)) [shift (-22)%Z;shift (-27)%Z;kill 74].
Definition pass376 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 2] ++
[ov 0;ov 2;ov 1;oz;op1 1;op1 0;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (56)%Z;shift (19)%Z;make 7].
Definition pass377 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(3)%Z] 2 (19)%Z (5)%Z)) [shift (-28)%Z;kill 19;shift (-16)%Z].
Definition pass378 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2])
  None [shift (11)%Z;shift (40)%Z].
Definition pass379 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2])
  (Some (Recur [(-5)%Z;(3)%Z] 1 (18)%Z (5)%Z)) [kill 18;shift (-16)%Z].
Definition pass380 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;shift (45)%Z].
Definition pass381 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z] 0 (88)%Z (20)%Z)) [shift (-8)%Z;shift (-17)%Z].
Definition pass382 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (22)%Z;shift (3)%Z;make 9].
Definition pass383 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(4)%Z] 2 (19)%Z (5)%Z)) [shift (-17)%Z;kill 19;shift (0)%Z].
Definition pass384 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (-5)%Z;make 9;shift (22)%Z].
Definition pass385 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z;(0)%Z] 1 (19)%Z (5)%Z)) [kill 19;shift (0)%Z;shift (0)%Z].
Definition pass386 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 11;shift (21)%Z;shift (0)%Z].
Definition pass387 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z] 0 (86)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass388 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1] ++
[op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (39)%Z;shift (31)%Z;shift (14)%Z;shift (-6)%Z].
Definition pass389 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(0)%Z;(-20)%Z] 4 (63)%Z (20)%Z)) [shift (-38)%Z;shift (-38)%Z;shift (-88)%Z;kill 63].
Definition pass390 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (74)%Z;shift (60)%Z;shift (12)%Z;make 23].
Definition pass391 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (60)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 60;shift (-72)%Z].
Definition pass392 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (109)%Z;shift (77)%Z;make 9;shift (133)%Z].
Definition pass393 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(0)%Z;(-5)%Z;(4)%Z;(-4)%Z] 4 (13)%Z (4)%Z)) [shift (-16)%Z;shift (-62)%Z;shift (-16)%Z;kill 13].
Definition pass394 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (14)%Z;shift (9)%Z;shift (36)%Z;make 5].
Definition pass395 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(0)%Z;(3)%Z] 2 (16)%Z (5)%Z)) [shift (-39)%Z;kill 16;shift (-38)%Z;shift (-22)%Z].
Definition pass396 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9;shift (20)%Z;shift (52)%Z].
Definition pass397 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z;(-4)%Z;(3)%Z] 3 (15)%Z (4)%Z)) [shift (-87)%Z;shift (-40)%Z;kill 15;shift (-52)%Z].
Definition pass398 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2] ++
[ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (33)%Z;shift (62)%Z;make 5;shift (30)%Z].
Definition pass399 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(-5)%Z;(0)%Z;(3)%Z;(-8)%Z] 4 (26)%Z (8)%Z)) [shift (-71)%Z;shift (-38)%Z;shift (-38)%Z;kill 26].
Definition pass400 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz] ++
[op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2])
  None [shift (33)%Z;shift (38)%Z;shift (44)%Z].
Definition pass401 : plan := Plan
  ([ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(-5)%Z;(0)%Z;(-3)%Z] 3 (8)%Z (3)%Z)) [shift (-89)%Z;shift (-38)%Z;kill 8].
Definition pass402 : plan := Plan
  ([ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2] ++
[ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 2;ov 2;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (33)%Z;shift (40)%Z;make 5].
Definition pass403 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(0)%Z;(3)%Z] 1 (17)%Z (5)%Z)) [kill 17;shift (-148)%Z;shift (-78)%Z].
Definition pass404 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 1;shift (52)%Z;shift (139)%Z].
Definition pass405 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (69)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 69;shift (-72)%Z].
Definition pass406 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0] ++
[ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0] ++
[ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (117)%Z;shift (76)%Z;shift (177)%Z].
Definition pass407 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(10)%Z] 2 (29)%Z (8)%Z)) [shift (-16)%Z;kill 29;shift (-16)%Z].
Definition pass408 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2])
  None [shift (28)%Z;shift (69)%Z].
Definition pass409 : plan := Plan
  ([ov 0;ov 2])
  (Some (Recur [(-1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-46)%Z].
Definition pass410 : plan := Plan
  ([ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [make 7;shift (8)%Z].
Definition pass411 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(3)%Z;(-8)%Z] 2 (30)%Z (8)%Z)) [shift (-24)%Z;kill 30].
Definition pass412 : plan := Plan
  ([ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz] ++
[op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  None [shift (29)%Z].
Definition pass413 : plan := Plan
  ([ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2])
  (Some (Recur [(-3)%Z] 1 (9)%Z (3)%Z)) [kill 9].
Definition pass414 : plan := Plan
  ([ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2] ++
[ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 2;ov 2;ov 2;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 1;oz;op1 1;op1 0;ov 2;ov 2;ov 2;ov 3;op1 1;op1 0;ov 0;ov 2;ov 0;ov 2;ov 2;ov 2;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0] ++
[ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [make 7].
Definition pass415 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z] 0 (66)%Z (16)%Z)) [shift (-29)%Z].
Definition pass416 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9].
Definition pass417 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (18)%Z (5)%Z)) [kill 18;shift (0)%Z].
Definition pass418 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 13;shift (21)%Z].
Definition pass419 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (94)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass420 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (40)%Z;shift (32)%Z;shift (-6)%Z].
Definition pass421 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (74)%Z (20)%Z)) [shift (-22)%Z;shift (-27)%Z;kill 74].
Definition pass422 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 2] ++
[ov 2;ov 2;ov 0;ov 2;ov 1;oz;op1 1;op1 0;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  None [shift (58)%Z;shift (19)%Z;make 7].
Definition pass423 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(-5)%Z;(3)%Z] 2 (17)%Z (5)%Z)) [shift (-33)%Z;kill 17;shift (-16)%Z].
Definition pass424 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (11)%Z;make 9;shift (33)%Z].
Definition pass425 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z;(0)%Z] 1 (19)%Z (5)%Z)) [kill 19;shift (0)%Z;shift (0)%Z].
Definition pass426 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 8;make 5;shift (22)%Z;shift (0)%Z].
Definition pass427 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z] 0 (88)%Z (20)%Z)) [shift (-8)%Z;shift (-8)%Z;shift (-9)%Z;shift (-24)%Z].
Definition pass428 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (23)%Z;shift (17)%Z;shift (8)%Z;shift (3)%Z;make 9].
Definition pass429 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(-5)%Z;(4)%Z] 4 (19)%Z (5)%Z)) [shift (-8)%Z;shift (-8)%Z;shift (-59)%Z;kill 19;shift (-8)%Z].
Definition pass430 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (15)%Z;shift (10)%Z;shift (-20)%Z;make 24;make 13;shift (21)%Z].
Definition pass431 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z;(10)%Z;(0)%Z] 3 (59)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 59;shift (-72)%Z;shift (-72)%Z;shift (-72)%Z].
Definition pass432 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (105)%Z;shift (67)%Z;shift (142)%Z;shift (142)%Z;shift (72)%Z].
Definition pass433 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(0)%Z;(10)%Z;(0)%Z] 2 (17)%Z (8)%Z)) [shift (-72)%Z;kill 17;shift (-73)%Z;shift (-72)%Z;shift (-72)%Z].
Definition pass434 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (93)%Z;shift (80)%Z;shift (130)%Z;shift (80)%Z].
Definition pass435 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(-1)%Z;(0)%Z;(1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-16)%Z;shift (-16)%Z;shift (-16)%Z].
Definition pass436 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (22)%Z;shift (35)%Z;shift (16)%Z].
Definition pass437 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (92)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass438 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2] ++
[ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (41)%Z;shift (31)%Z;shift (-6)%Z].
Definition pass439 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (70)%Z (20)%Z)) [shift (-14)%Z;shift (-14)%Z;kill 70].
Definition pass440 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1])
  None [shift (47)%Z;shift (30)%Z].
Definition pass441 : plan := Plan
  ([op1 1;op1 1])
  (Some (Recur [(0)%Z;(-1)%Z] 2 (4)%Z (1)%Z)) [shift (-16)%Z;kill 4].
Definition pass442 : plan := Plan
  ([op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (-5)%Z;make 9].
Definition pass443 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (19)%Z (5)%Z)) [kill 19;shift (0)%Z].
Definition pass444 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 10;shift (21)%Z].
Definition pass445 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (86)%Z (20)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-58)%Z].
Definition pass446 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1] ++
[op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  None [shift (39)%Z;shift (31)%Z;shift (-6)%Z].
Definition pass447 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z] 3 (62)%Z (20)%Z)) [shift (-14)%Z;shift (-14)%Z;kill 62].
Definition pass448 : plan := Plan
  ([op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0] ++
[ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1] ++
[op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 2;ov 2;ov 2;ov 2;ov 0;ov 2;ov 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1])
  None [shift (44)%Z;shift (30)%Z].
Definition pass449 : plan := Plan
  ([op1 1;op1 1])
  (Some (Recur [(0)%Z;(-1)%Z] 2 (4)%Z (1)%Z)) [shift (-17)%Z;kill 4].
Definition pass450 : plan := Plan
  ([op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (-5)%Z;make 9].
Definition pass451 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z] 1 (19)%Z (5)%Z)) [kill 19;shift (0)%Z].
Definition pass452 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 8;make 5;shift (22)%Z].
Definition pass453 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z] 0 (100)%Z (20)%Z)) [shift (-24)%Z;shift (-24)%Z;shift (-74)%Z].
Definition pass454 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;oz;op1 1;op1 0;ov 0;ov 2;ov 0;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2] ++
[ov 0;ov 0;ov 0])
  None [shift (46)%Z;shift (36)%Z;shift (-4)%Z;make 23].
Definition pass455 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z] 3 (65)%Z (20)%Z)) [shift (-72)%Z;shift (-73)%Z;kill 65;shift (-72)%Z].
Definition pass456 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2] ++
[ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 2;ov 0;ov 2;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (117)%Z;shift (72)%Z;make 21;shift (154)%Z].
Definition pass457 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(10)%Z;(0)%Z] 2 (26)%Z (8)%Z)) [shift (-27)%Z;kill 26;shift (-24)%Z;shift (-24)%Z].
Definition pass458 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (19)%Z;make 9;shift (73)%Z;shift (24)%Z].
Definition pass459 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(-5)%Z;(4)%Z;(0)%Z;(0)%Z] 1 (17)%Z (5)%Z)) [kill 17;shift (0)%Z;shift (0)%Z;shift (0)%Z].
Definition pass460 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;make 35;shift (19)%Z;shift (0)%Z;shift (0)%Z].
Definition pass461 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(2)%Z;(0)%Z;(0)%Z;(0)%Z] 0 (92)%Z (20)%Z)) [shift (-8)%Z;shift (-8)%Z;shift (-8)%Z;shift (-8)%Z;shift (-25)%Z].
Definition pass462 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ow;ov 3;op1 1;op1 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (22)%Z;shift (18)%Z;shift (8)%Z;shift (8)%Z;shift (3)%Z;make 9].
Definition pass463 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(0)%Z;(-5)%Z;(4)%Z] 5 (18)%Z (5)%Z)) [shift (0)%Z;shift (0)%Z;shift (-1)%Z;shift (-6)%Z;kill 18;shift (0)%Z].
Definition pass464 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (0)%Z;shift (0)%Z;shift (0)%Z;shift (-1)%Z;make 3;shift (19)%Z].
Definition pass465 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(-1)%Z;(1)%Z;(0)%Z] 4 (4)%Z (1)%Z)) [shift (-40)%Z;shift (-40)%Z;shift (-93)%Z;kill 4;shift (-119)%Z;shift (-41)%Z].
Definition pass466 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (49)%Z;shift (42)%Z;shift (12)%Z;make 23;shift (-8)%Z;make 110;shift (32)%Z].
Definition pass467 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z;(-40)%Z;(50)%Z;(0)%Z] 5 (125)%Z (40)%Z)) [shift (-72)%Z;shift (-72)%Z;shift (-142)%Z;shift (-72)%Z;kill 125;shift (-72)%Z;shift (-73)%Z].
Definition pass468 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (107)%Z;shift (98)%Z;shift (80)%Z;shift (140)%Z;shift (301)%Z;make 3;shift (80)%Z].
Definition pass469 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(0)%Z;(0)%Z;(0)%Z;(-1)%Z;(0)%Z;(1)%Z;(0)%Z] 4 (4)%Z (1)%Z)) [shift (-16)%Z;shift (-16)%Z;shift (-66)%Z;kill 4;shift (-16)%Z;shift (-16)%Z;shift (-16)%Z].
Definition pass470 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (23)%Z;shift (18)%Z;shift (-12)%Z;make 23;shift (35)%Z;shift (20)%Z;shift (8)%Z].
Definition pass471 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(6)%Z;(4)%Z;(-20)%Z;(15)%Z;(10)%Z;(0)%Z;(0)%Z] 3 (62)%Z (20)%Z)) [shift (-72)%Z;shift (-72)%Z;kill 62;shift (-72)%Z;shift (-72)%Z;shift (-72)%Z;shift (-72)%Z].
Definition pass472 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0] ++
[ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (105)%Z;shift (68)%Z;shift (143)%Z;shift (143)%Z;shift (72)%Z;shift (72)%Z].
Definition pass473 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(0)%Z;(10)%Z;(0)%Z;(0)%Z] 2 (17)%Z (8)%Z)) [shift (-72)%Z;kill 17;shift (-73)%Z;shift (-72)%Z;shift (-72)%Z;shift (-72)%Z].
Definition pass474 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (93)%Z;shift (80)%Z;shift (129)%Z;shift (80)%Z;shift (80)%Z].
Definition pass475 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(-1)%Z;(0)%Z;(1)%Z;(0)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-55)%Z;shift (-24)%Z;shift (-24)%Z;shift (-24)%Z].
Definition pass476 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [make 7;shift (16)%Z;shift (78)%Z;shift (24)%Z;shift (24)%Z].
Definition pass477 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  (Some (Recur [(3)%Z;(-8)%Z;(10)%Z;(0)%Z;(0)%Z] 2 (31)%Z (8)%Z)) [shift (-16)%Z;kill 31;shift (-16)%Z;shift (-16)%Z;shift (-16)%Z].
Definition pass478 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (30)%Z;shift (71)%Z;shift (18)%Z;shift (16)%Z].
Definition pass479 : plan := Plan
  ([ov 0;ov 0])
  (Some (Recur [(-1)%Z;(0)%Z;(1)%Z;(0)%Z] 1 (4)%Z (1)%Z)) [kill 4;shift (-16)%Z;shift (-16)%Z;shift (-16)%Z].
Definition pass480 : plan := Plan
  ([ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0;ov 0])
  None [shift (20)%Z;shift (31)%Z;shift (21)%Z].

Definition plans00 : list plan :=
  [pass000;pass001;pass002;pass003;pass004;pass005;pass006;pass007] ++
[pass008;pass009;pass010;pass011;pass012;pass013;pass014;pass015] ++
[pass016;pass017;pass018;pass019;pass020;pass021;pass022;pass023] ++
[pass024;pass025;pass026;pass027;pass028;pass029;pass030;pass031] ++
[pass032;pass033;pass034;pass035;pass036;pass037;pass038;pass039] ++
[pass040;pass041;pass042;pass043;pass044;pass045;pass046;pass047].

Definition plans01 : list plan :=
  [pass048;pass049;pass050;pass051;pass052;pass053;pass054;pass055] ++
[pass056;pass057;pass058;pass059;pass060;pass061;pass062;pass063] ++
[pass064;pass065;pass066;pass067;pass068;pass069;pass070;pass071] ++
[pass072;pass073;pass074;pass075;pass076;pass077;pass078;pass079] ++
[pass080;pass081;pass082;pass083;pass084;pass085;pass086;pass087] ++
[pass088;pass089;pass090;pass091;pass092;pass093;pass094;pass095].

Definition plans02 : list plan :=
  [pass096;pass097;pass098;pass099;pass100;pass101;pass102;pass103] ++
[pass104;pass105;pass106;pass107;pass108;pass109;pass110;pass111] ++
[pass112;pass113;pass114;pass115;pass116;pass117;pass118;pass119] ++
[pass120;pass121;pass122;pass123;pass124;pass125;pass126;pass127] ++
[pass128;pass129;pass130;pass131;pass132;pass133;pass134;pass135] ++
[pass136;pass137;pass138;pass139;pass140;pass141;pass142;pass143].

Definition plans03 : list plan :=
  [pass144;pass145;pass146;pass147;pass148;pass149;pass150;pass151] ++
[pass152;pass153;pass154;pass155;pass156;pass157;pass158;pass159] ++
[pass160;pass161;pass162;pass163;pass164;pass165;pass166;pass167] ++
[pass168;pass169;pass170;pass171;pass172;pass173;pass174;pass175] ++
[pass176;pass177;pass178;pass179;pass180;pass181;pass182;pass183] ++
[pass184;pass185;pass186;pass187;pass188;pass189;pass190;pass191].

Definition plans04 : list plan :=
  [pass192;pass193;pass194;pass195;pass196;pass197;pass198;pass199] ++
[pass200;pass201;pass202;pass203;pass204;pass205;pass206;pass207] ++
[pass208;pass209;pass210;pass211;pass212;pass213;pass214;pass215] ++
[pass216;pass217;pass218;pass219;pass220;pass221;pass222;pass223] ++
[pass224;pass225;pass226;pass227;pass228;pass229;pass230;pass231] ++
[pass232;pass233;pass234;pass235;pass236;pass237;pass238;pass239].

Definition plans05 : list plan :=
  [pass240;pass241;pass242;pass243;pass244;pass245;pass246;pass247] ++
[pass248;pass249;pass250;pass251;pass252;pass253;pass254;pass255] ++
[pass256;pass257;pass258;pass259;pass260;pass261;pass262;pass263] ++
[pass264;pass265;pass266;pass267;pass268;pass269;pass270;pass271] ++
[pass272;pass273;pass274;pass275;pass276;pass277;pass278;pass279] ++
[pass280;pass281;pass282;pass283;pass284;pass285;pass286;pass287].

Definition plans06 : list plan :=
  [pass288;pass289;pass290;pass291;pass292;pass293;pass294;pass295] ++
[pass296;pass297;pass298;pass299;pass300;pass301;pass302;pass303] ++
[pass304;pass305;pass306;pass307;pass308;pass309;pass310;pass311] ++
[pass312;pass313;pass314;pass315;pass316;pass317;pass318;pass319] ++
[pass320;pass321;pass322;pass323;pass324;pass325;pass326;pass327] ++
[pass328;pass329;pass330;pass331;pass332;pass333;pass334;pass335].

Definition plans07 : list plan :=
  [pass336;pass337;pass338;pass339;pass340;pass341;pass342;pass343] ++
[pass344;pass345;pass346;pass347;pass348;pass349;pass350;pass351] ++
[pass352;pass353;pass354;pass355;pass356;pass357;pass358;pass359] ++
[pass360;pass361;pass362;pass363;pass364;pass365;pass366;pass367] ++
[pass368;pass369;pass370;pass371;pass372;pass373;pass374;pass375] ++
[pass376;pass377;pass378;pass379;pass380;pass381;pass382;pass383].

Definition plans08 : list plan :=
  [pass384;pass385;pass386;pass387;pass388;pass389;pass390;pass391] ++
[pass392;pass393;pass394;pass395;pass396;pass397;pass398;pass399] ++
[pass400;pass401;pass402;pass403;pass404;pass405;pass406;pass407] ++
[pass408;pass409;pass410;pass411;pass412;pass413;pass414;pass415] ++
[pass416;pass417;pass418;pass419;pass420;pass421;pass422;pass423] ++
[pass424;pass425;pass426;pass427;pass428;pass429;pass430;pass431].

Definition plans09 : list plan :=
  [pass432;pass433;pass434;pass435;pass436;pass437;pass438;pass439] ++
[pass440;pass441;pass442;pass443;pass444;pass445;pass446;pass447] ++
[pass448;pass449;pass450;pass451;pass452;pass453;pass454;pass455] ++
[pass456;pass457;pass458;pass459;pass460;pass461;pass462;pass463] ++
[pass464;pass465;pass466;pass467;pass468;pass469;pass470;pass471] ++
[pass472;pass473;pass474;pass475;pass476;pass477;pass478;pass479] ++
[pass480].

Definition plans :=
  plans00 ++ plans01 ++ plans02 ++ plans03 ++ plans04 ++ plans05 ++ plans06 ++ plans07 ++ plans08 ++ plans09.
Lemma plans_count : length plans=481.
Proof. vm_compute. reflexivity. Qed.
