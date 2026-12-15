(** All five terminal configurations. The successive k residues
    modulo 5 are 2, 2, 1, 4, 3. Only the final one stops. *)
From Roro Require Export RBegin RStop.
Import ListNotations.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Local Opaque cap x20 x21 base.

Lemma k2even : k2 mod 2=0.
Proof. unfold k2. pose proof (proj1 early_mod). residues. Qed.
Lemma mod2run : forall y k q, 100<=k -> 2*k<=y -> k=5*q+2 ->
  k mod 625=502 -> y mod 1000=212 ->
  (3*(y/2)-4*q-2) mod 125=41.
Proof. intros;residues. Qed.
Lemma mod1run : forall y k q, 100<=k -> 2*k<=y -> k=5*q+1 ->
  k mod 125=41 -> y mod 1000=212 ->
  (3*(y/2)-4*q-2) mod 25=9.
Proof. intros;residues. Qed.
Lemma mod4run : forall y k q, 100<=k -> 2*k<=y -> k=5*q+4 ->
  k mod 25=9 -> mark y ->
  (3*(y/2)-4*q-6) mod 5=3.
Proof. unfold mark. intros;residues. Qed.
Lemma cycle2 : forall x y k, k mod 2=0 -> y mod 1000=212 ->
   mark x -> x mod 4=(2*zeros y k+2) mod 4 -> 100<=k -> 2*k<=y ->
   x mod 1000=212.
Proof. unfold mark,zeros. intros;residues. Qed.

Theorem timed : exists a d r n,
   multistep tm n c0 (fst (stop_node a d r)) /\ n+1<=cap 97 45.
Proof.
  destruct warmup as (y2&R2&S2&Y2&K2).
  pose proof (uniform _ _ _ S2).
  assert (A2:k2=5*(k2/5)+2) by (clear -K2;residues).
  destruct (two_remain _ _ _ _ S2 A2) as (y3 & R3 & S3 & T3 & L3).
  destruct S2 as (_ & B2 & D2 & _).
  pose proof (mod2run _ _ _ B2 D2 A2 K2 Y2) as K3.
  pose proof (cycle2 _ _ _ k2even Y2 T3 L3 B2 D2) as Y3.
  set (k3:=3*(y2/2)-4*(k2/5)-2) in *.
  assert (A3:k3=5*(k3/5)+1) by (clear -K3;residues).
  rewrite cap_step in S3.
  destruct (one_remains _ _ _ _ S3 A3) as (y4 & R4 & S4 & Y4).
  destruct S3 as (_ & B3 & D3 & _).
  pose proof (mod1run _ _ _ B3 D3 A3 K3 Y3) as K4.
  set (k4:=3*(y3/2)-4*(k3/5)-2) in *.
  assert (A4:k4=5*(k4/5)+4) by (clear -K4;residues).
  rewrite cap_step in S4.
  destruct (four_remain _ _ _ _ S4 A4) as (y5 & R5 & S5 & Y5).
  destruct S4 as (_ & B4 & D4 & _).
  pose proof (mod4run _ _ _ B4 D4 A4 K4 Y4) as K5.
  set (k5:=3*(y4/2)-4*(k4/5)-6) in *.
  assert (A5:k5=5*(k5/5)+3) by (clear -K5;residues).
  rewrite cap_step in S5.
  destruct (three_remain _ _ _ _ S5 A5) as (a & d & r & R & J).
  rewrite cap_step in J.
  pose proof (paid_trans _ _ _ R2 (paid_trans _ _ _ R3
     (paid_trans _ _ _ R4 (paid_trans _ _ _ R5 R)))) as [n [Z U]].
  change (budget (snd (stop_node a d r))+1<=cap 97 45) in J.
  exists a,d,r,n. split;[exact Z|lia].
Qed.
Print Assumptions timed.
