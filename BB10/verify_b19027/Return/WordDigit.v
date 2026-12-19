(** Base 125 arithmetic with functional tables. All lookup results are
    ordinary inductive data. The tables have no primitive integer axioms. *)
From Coq Require Import List ZArith Lia Ring.
Import ListNotations.
Set Default Goal Selector "!".
Open Scope Z_scope.

Inductive digit : Set :=
 | d0 | d1 | d2 | d3 | d4 | d5 | d6 | d7 | d8 | d9 | d10 | d11 | d12 | d13 | d14 | d15 | d16 | d17 | d18 | d19 | d20 | d21 | d22 | d23 | d24 | d25 | d26 | d27 | d28 | d29 | d30 | d31 | d32 | d33 | d34 | d35 | d36 | d37 | d38 | d39 | d40 | d41 | d42 | d43 | d44 | d45 | d46 | d47 | d48 | d49 | d50 | d51 | d52 | d53 | d54 | d55 | d56 | d57 | d58 | d59 | d60 | d61 | d62 | d63 | d64 | d65 | d66 | d67 | d68 | d69 | d70 | d71 | d72 | d73 | d74 | d75 | d76 | d77 | d78 | d79 | d80 | d81 | d82 | d83 | d84 | d85 | d86 | d87 | d88 | d89 | d90 | d91 | d92 | d93 | d94 | d95 | d96 | d97 | d98 | d99 | d100 | d101 | d102 | d103 | d104 | d105 | d106 | d107 | d108 | d109 | d110 | d111 | d112 | d113 | d114 | d115 | d116 | d117 | d118 | d119 | d120 | d121 | d122 | d123 | d124.

Definition dz (d:digit) : Z :=
 match d with
 | d0 => 0
 | d1 => 1
 | d2 => 2
 | d3 => 3
 | d4 => 4
 | d5 => 5
 | d6 => 6
 | d7 => 7
 | d8 => 8
 | d9 => 9
 | d10 => 10
 | d11 => 11
 | d12 => 12
 | d13 => 13
 | d14 => 14
 | d15 => 15
 | d16 => 16
 | d17 => 17
 | d18 => 18
 | d19 => 19
 | d20 => 20
 | d21 => 21
 | d22 => 22
 | d23 => 23
 | d24 => 24
 | d25 => 25
 | d26 => 26
 | d27 => 27
 | d28 => 28
 | d29 => 29
 | d30 => 30
 | d31 => 31
 | d32 => 32
 | d33 => 33
 | d34 => 34
 | d35 => 35
 | d36 => 36
 | d37 => 37
 | d38 => 38
 | d39 => 39
 | d40 => 40
 | d41 => 41
 | d42 => 42
 | d43 => 43
 | d44 => 44
 | d45 => 45
 | d46 => 46
 | d47 => 47
 | d48 => 48
 | d49 => 49
 | d50 => 50
 | d51 => 51
 | d52 => 52
 | d53 => 53
 | d54 => 54
 | d55 => 55
 | d56 => 56
 | d57 => 57
 | d58 => 58
 | d59 => 59
 | d60 => 60
 | d61 => 61
 | d62 => 62
 | d63 => 63
 | d64 => 64
 | d65 => 65
 | d66 => 66
 | d67 => 67
 | d68 => 68
 | d69 => 69
 | d70 => 70
 | d71 => 71
 | d72 => 72
 | d73 => 73
 | d74 => 74
 | d75 => 75
 | d76 => 76
 | d77 => 77
 | d78 => 78
 | d79 => 79
 | d80 => 80
 | d81 => 81
 | d82 => 82
 | d83 => 83
 | d84 => 84
 | d85 => 85
 | d86 => 86
 | d87 => 87
 | d88 => 88
 | d89 => 89
 | d90 => 90
 | d91 => 91
 | d92 => 92
 | d93 => 93
 | d94 => 94
 | d95 => 95
 | d96 => 96
 | d97 => 97
 | d98 => 98
 | d99 => 99
 | d100 => 100
 | d101 => 101
 | d102 => 102
 | d103 => 103
 | d104 => 104
 | d105 => 105
 | d106 => 106
 | d107 => 107
 | d108 => 108
 | d109 => 109
 | d110 => 110
 | d111 => 111
 | d112 => 112
 | d113 => 113
 | d114 => 114
 | d115 => 115
 | d116 => 116
 | d117 => 117
 | d118 => 118
 | d119 => 119
 | d120 => 120
 | d121 => 121
 | d122 => 122
 | d123 => 123
 | d124 => 124
 end.

Definition allD : list digit := [d0;d1;d2;d3;d4;d5;d6;d7;d8;d9;d10;d11;d12;d13;d14;d15;d16;d17;d18;d19;d20;d21;d22;d23;d24;d25;d26;d27;d28;d29;d30;d31;d32;d33;d34;d35;d36;d37;d38;d39;d40;d41;d42;d43;d44;d45;d46;d47;d48;d49;d50;d51;d52;d53;d54;d55;d56;d57;d58;d59;d60;d61;d62;d63;d64;d65;d66;d67;d68;d69;d70;d71;d72;d73;d74;d75;d76;d77;d78;d79;d80;d81;d82;d83;d84;d85;d86;d87;d88;d89;d90;d91;d92;d93;d94;d95;d96;d97;d98;d99;d100;d101;d102;d103;d104;d105;d106;d107;d108;d109;d110;d111;d112;d113;d114;d115;d116;d117;d118;d119;d120;d121;d122;d123;d124].
Definition fromSmall (n:Z) := nth (Z.to_nat n) allD d0.
Lemma dz_range i : 0<=dz i<125.
Proof. destruct i;vm_compute;split;discriminate || reflexivity. Qed.
Lemma dz_get n : 0<=n<125 -> dz (fromSmall n)=n.
Proof.
  intros N. unfold fromSmall. rewrite <-map_nth.
  change (map dz allD) with (map Z.of_nat (seq 0 125)).
  change (dz d0) with (Z.of_nat 0).
  rewrite map_nth,seq_nth by lia.
  rewrite Nat.add_0_l,Z2Nat.id by lia. reflexivity.
Qed.

(** Evaluating the right sides once shares each of the 125 results. *)
Definition lookupD {A:Type} (f:digit->A) : digit->A :=
 let a0 := f d0 in
 let a1 := f d1 in
 let a2 := f d2 in
 let a3 := f d3 in
 let a4 := f d4 in
 let a5 := f d5 in
 let a6 := f d6 in
 let a7 := f d7 in
 let a8 := f d8 in
 let a9 := f d9 in
 let a10 := f d10 in
 let a11 := f d11 in
 let a12 := f d12 in
 let a13 := f d13 in
 let a14 := f d14 in
 let a15 := f d15 in
 let a16 := f d16 in
 let a17 := f d17 in
 let a18 := f d18 in
 let a19 := f d19 in
 let a20 := f d20 in
 let a21 := f d21 in
 let a22 := f d22 in
 let a23 := f d23 in
 let a24 := f d24 in
 let a25 := f d25 in
 let a26 := f d26 in
 let a27 := f d27 in
 let a28 := f d28 in
 let a29 := f d29 in
 let a30 := f d30 in
 let a31 := f d31 in
 let a32 := f d32 in
 let a33 := f d33 in
 let a34 := f d34 in
 let a35 := f d35 in
 let a36 := f d36 in
 let a37 := f d37 in
 let a38 := f d38 in
 let a39 := f d39 in
 let a40 := f d40 in
 let a41 := f d41 in
 let a42 := f d42 in
 let a43 := f d43 in
 let a44 := f d44 in
 let a45 := f d45 in
 let a46 := f d46 in
 let a47 := f d47 in
 let a48 := f d48 in
 let a49 := f d49 in
 let a50 := f d50 in
 let a51 := f d51 in
 let a52 := f d52 in
 let a53 := f d53 in
 let a54 := f d54 in
 let a55 := f d55 in
 let a56 := f d56 in
 let a57 := f d57 in
 let a58 := f d58 in
 let a59 := f d59 in
 let a60 := f d60 in
 let a61 := f d61 in
 let a62 := f d62 in
 let a63 := f d63 in
 let a64 := f d64 in
 let a65 := f d65 in
 let a66 := f d66 in
 let a67 := f d67 in
 let a68 := f d68 in
 let a69 := f d69 in
 let a70 := f d70 in
 let a71 := f d71 in
 let a72 := f d72 in
 let a73 := f d73 in
 let a74 := f d74 in
 let a75 := f d75 in
 let a76 := f d76 in
 let a77 := f d77 in
 let a78 := f d78 in
 let a79 := f d79 in
 let a80 := f d80 in
 let a81 := f d81 in
 let a82 := f d82 in
 let a83 := f d83 in
 let a84 := f d84 in
 let a85 := f d85 in
 let a86 := f d86 in
 let a87 := f d87 in
 let a88 := f d88 in
 let a89 := f d89 in
 let a90 := f d90 in
 let a91 := f d91 in
 let a92 := f d92 in
 let a93 := f d93 in
 let a94 := f d94 in
 let a95 := f d95 in
 let a96 := f d96 in
 let a97 := f d97 in
 let a98 := f d98 in
 let a99 := f d99 in
 let a100 := f d100 in
 let a101 := f d101 in
 let a102 := f d102 in
 let a103 := f d103 in
 let a104 := f d104 in
 let a105 := f d105 in
 let a106 := f d106 in
 let a107 := f d107 in
 let a108 := f d108 in
 let a109 := f d109 in
 let a110 := f d110 in
 let a111 := f d111 in
 let a112 := f d112 in
 let a113 := f d113 in
 let a114 := f d114 in
 let a115 := f d115 in
 let a116 := f d116 in
 let a117 := f d117 in
 let a118 := f d118 in
 let a119 := f d119 in
 let a120 := f d120 in
 let a121 := f d121 in
 let a122 := f d122 in
 let a123 := f d123 in
 let a124 := f d124 in
 fun x=> match x with
 | d0 => a0
 | d1 => a1
 | d2 => a2
 | d3 => a3
 | d4 => a4
 | d5 => a5
 | d6 => a6
 | d7 => a7
 | d8 => a8
 | d9 => a9
 | d10 => a10
 | d11 => a11
 | d12 => a12
 | d13 => a13
 | d14 => a14
 | d15 => a15
 | d16 => a16
 | d17 => a17
 | d18 => a18
 | d19 => a19
 | d20 => a20
 | d21 => a21
 | d22 => a22
 | d23 => a23
 | d24 => a24
 | d25 => a25
 | d26 => a26
 | d27 => a27
 | d28 => a28
 | d29 => a29
 | d30 => a30
 | d31 => a31
 | d32 => a32
 | d33 => a33
 | d34 => a34
 | d35 => a35
 | d36 => a36
 | d37 => a37
 | d38 => a38
 | d39 => a39
 | d40 => a40
 | d41 => a41
 | d42 => a42
 | d43 => a43
 | d44 => a44
 | d45 => a45
 | d46 => a46
 | d47 => a47
 | d48 => a48
 | d49 => a49
 | d50 => a50
 | d51 => a51
 | d52 => a52
 | d53 => a53
 | d54 => a54
 | d55 => a55
 | d56 => a56
 | d57 => a57
 | d58 => a58
 | d59 => a59
 | d60 => a60
 | d61 => a61
 | d62 => a62
 | d63 => a63
 | d64 => a64
 | d65 => a65
 | d66 => a66
 | d67 => a67
 | d68 => a68
 | d69 => a69
 | d70 => a70
 | d71 => a71
 | d72 => a72
 | d73 => a73
 | d74 => a74
 | d75 => a75
 | d76 => a76
 | d77 => a77
 | d78 => a78
 | d79 => a79
 | d80 => a80
 | d81 => a81
 | d82 => a82
 | d83 => a83
 | d84 => a84
 | d85 => a85
 | d86 => a86
 | d87 => a87
 | d88 => a88
 | d89 => a89
 | d90 => a90
 | d91 => a91
 | d92 => a92
 | d93 => a93
 | d94 => a94
 | d95 => a95
 | d96 => a96
 | d97 => a97
 | d98 => a98
 | d99 => a99
 | d100 => a100
 | d101 => a101
 | d102 => a102
 | d103 => a103
 | d104 => a104
 | d105 => a105
 | d106 => a106
 | d107 => a107
 | d108 => a108
 | d109 => a109
 | d110 => a110
 | d111 => a111
 | d112 => a112
 | d113 => a113
 | d114 => a114
 | d115 => a115
 | d116 => a116
 | d117 => a117
 | d118 => a118
 | d119 => a119
 | d120 => a120
 | d121 => a121
 | d122 => a122
 | d123 => a123
 | d124 => a124
 end.

Lemma lookupD_ok {A} (f:digit->A) i : lookupD f i=f i.
Proof. destruct i;reflexivity. Qed.
Definition cacheD {A:Type} (f:digit->digit->A) :=
 lookupD (fun x=>lookupD (f x)).
Lemma cacheD_ok {A} (f:digit->digit->A) i j : cacheD f i j=f i j.
Proof. unfold cacheD. rewrite !lookupD_ok. reflexivity. Qed.
Local Opaque cacheD.

Definition bitD (b:bool) : Z := if b then 1 else 0.
Definition signD (minus:bool) : Z := if minus then -1 else 1.
Definition adcBase (minus carry:bool) x y :=
 let z:=dz x+signD minus*(dz y+bitD carry) in
 (fromSmall (z mod 125), if minus then z <? 0 else 125 <=? z).

Definition plus0D := cacheD (adcBase false false).
Definition plus1D := cacheD (adcBase false true).
Definition sub0D := cacheD (adcBase true false).
Definition sub1D := cacheD (adcBase true true).
Definition adcD (s c: bool) :=
 if s then if c then sub1D else sub0D
 else if c then plus1D else plus0D.

Lemma bitD_range b : 0<=bitD b<=1.
Proof. destruct b;unfold bitD;lia. Qed.
Lemma adcD_ok s c x y :
 let z:=adcD s c x y in
 dz (fst z)+signD s*125*bitD (snd z) =
 dz x+signD s*(dz y+bitD c).
Proof.
  assert (E:adcD s c x y=adcBase s c x y)
    by (destruct s,c;apply cacheD_ok).
  rewrite E. unfold adcBase. cbn [fst snd].
  rewrite dz_get by (apply Z.mod_pos_bound;lia).
  pose proof (dz_range x). pose proof (dz_range y).
  pose proof (bitD_range c).
  set (u:=dz x+signD s*(dz y+bitD c)).
  rewrite Z.mod_eq by lia.
  destruct s;cbn [signD] in *.
  - destruct (Z.ltb_spec u 0);unfold bitD at 1.
    + replace (u/125) with (-1) by (apply Z.div_unique with (r:=u+125);lia). ring.
    + rewrite Z.div_small by lia. ring.
  - destruct (Z.leb_spec 125 u);unfold bitD at 1.
    + replace (u/125) with 1 by (apply Z.div_unique with (r:=u-125);lia). ring.
    + rewrite Z.div_small by lia. ring.
Qed.

Definition productBase x y :=
 let z:=dz x*dz y in (fromSmall (z mod 125),fromSmall (z/125)).
Definition productD := cacheD productBase.
Lemma productD_ok x y :
 let t:=productD x y in dz (fst t)+125*dz (snd t)=dz x*dz y.
Proof.
  unfold productD. rewrite cacheD_ok. unfold productBase. cbn [fst snd].
  rewrite dz_get by (apply Z.mod_pos_bound;lia).
  pose proof (dz_range x). pose proof (dz_range y).
  rewrite dz_get by (split;[apply Z.div_pos|apply Z.div_lt_upper_bound];nia).
  rewrite Z.mod_eq by lia. ring.
Qed.
