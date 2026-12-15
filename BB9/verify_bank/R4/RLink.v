(** Compare the December R4_1 of maxilism with G12-9B.
    The Q9 library calls its nine-state machine type BB8. Its halting
    configurations are just before the final write. *)
From Coq Require Import String Ascii.
From R4 Require Import RRun RResult.
From Q9 Require Import Q9Statement.
From Bank Require BCompare.
From G12 Require GEndpoint.
Set Default Goal Selector "!".
Local Open Scope nat_scope.

Definition r4_string :=
 "1RC1RA_1LA0RG_0RD0LD_0LE0LI_0LF1LE_1RB1LF_0LD0RA_1LG0RF_1LH1RZ"%string.
Theorem r4_table :
    String.length r4_string=62 /\
    String.substring 59 3 r4_string="1RZ"%string /\
    (forall q s, boost (q,s)=parse_slot r4_string (st_idx q) (sym_idx s)) /\
    (forall q s, boost (q,s)=None -> q=I /\ s=S1).
Proof.
  split; [reflexivity|]. split;[reflexivity|].
  split;[intros [] [];reflexivity|intros [] [] H0;try discriminate;split;reflexivity].
Qed.

Lemma last_write : forall l r n, ones (I,(l,S1,r)) n ->
    ones (I,move_right (l,S1,r)) n.
Proof.
  intros l r n [q [a [b [s [E D]]]]]. injection E as Q0 L0 S0' R0. subst.
  destruct b as [|u b].
  - exists I,(S1::a),(@nil Sym),S0. split;[reflexivity|cbn [count1 sym_val];lia].
  - exists I,(S1::a),b,u. split;[reflexivity|cbn [count1 sym_val];lia].
Qed.

Theorem compare_r4 :
  exists l r n ticks time score,
    multistep boost ticks c0 (I,(l,S1,r)) /\ halted boost (I,(l,S1,r)) /\
    ones (I,move_right (l,S1,r)) n /\
    G12.GEndpoint.run_Z Bank.GNorm.champion time score /\
    n<score /\ ticks+1<score /\ score<time.
Proof.
  destruct r4_records as ([q [[l s] r]] & n & k & t & u & R & H0 & _ & _ & W & Z & _ & _ & _ & D & T & _).
  destruct (proj2 (proj2 (proj2 r4_table)) q s H0) as [-> ->].
  destruct BCompare.compare_countdowns as (t0 & u0 & time & score & Z0 & Z1 & U & _ & _ & _ & V & B0).
  destruct (G12.GEndpoint.run_Z_unique _ _ _ _ _ Z0 Z) as [-> ->].
  exists l,r,n,k,time,score. split;[exact R|]. split;[exact H0|].
  split;[apply last_write,W|]. split;[exact Z1|]. lia.
Qed.
Print Assumptions r4_table.
Print Assumptions compare_r4.
