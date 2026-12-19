(** The arithmetic data for an arbitrary number of ordinary returns.
    The last return uses the exceptional residue and a distinct script. *)
From PairReturn Require Swing.
From PairRound Require Export Assess.
Set Default Goal Selector "!".
Open Scope Z_scope.
Local Opaque Nat.iter f big pulse Nat.pow evalR Z.pow Q0 factorM.
Local Notation I := Z.of_nat.

Definition in5 m := Z.of_N (digits_in m).
Definition out5 m := Z.of_N (digits_out m).
Definition column5 m e h :=
 forall i,(5^(e+1051) | entries (column m) i * 5^h).
Definition last5 m b :=
 forall i,(5^(out5 m+1051) |
   entries (column m) i*b-factorM*entries (shift_out m) i).
Definition no_shift m p e :=
 forall i,(p^e|entries (shift_out m) i).

Record arithmetic_checks m (loss eta:nat) b : Prop := ArithmeticChecks {
 loss_min : (40<=loss)%nat;
 digits_max : in5 m<=1051 /\ out5 m<=1051;
 check_balance : balanced m;
 rate2 : (2^(1803-128)|eigenvalue m);
 rate3 : (3^(351-8)|eigenvalue m);
 shift2 : no_shift m 2 1802;
 shift3 : no_shift m 3 351;
 column_in : column5 m (in5 m) (I eta+2*I loss);
 column_out : column5 m (out5 m) (I eta+I loss+960);
 last_value : last5 m b
}.
Arguments loss_min {_ _ _ _} _.
Arguments digits_max {_ _ _ _} _.
Arguments check_balance {_ _ _ _} _.
Arguments rate2 {_ _ _ _} _.
Arguments rate3 {_ _ _ _} _.
Arguments shift2 {_ _ _ _} _ _.
Arguments shift3 {_ _ _ _} _ _.
Arguments column_in {_ _ _ _} _ _.
Arguments column_out {_ _ _ _} _ _.
Arguments last_value {_ _ _ _} _ _.

Definition correct m loss off :=
 exists eta b,arithmetic_checks m loss eta b /\
              Swing.swing loss off eta (eigenvalue m) (seed m) b.

Open Scope nat_scope.
Definition finished m low c :=
 exists w v, boundary (layout m) w v c /\
             matches (outgoing m) v (state1 m) /\ low=size v.
Definition first_result m ps qs :=
 exists n a r s, witness 537 44 106 n a /\ 161<a n /\
   executes ps blank_state r /\ times (executes qs) n r s /\ finished m (a n) s.
Definition next_result m m' loss off ps qs :=
 forall low c,finished m low c ->
 exists n a r s, restart loss off low n a /\ 161<a n /\
   executes ps c r /\ times (executes qs) n r s /\ finished m' (a n) s.
Definition exit_result m ps :=
 forall low c,finished m low c ->
 exists d,executes ps c d /\ low<remH (counters d) /\ flag (counters d)=true.
Theorem exit_round m ps : exit_contract m ps -> exit_result m ps.
Proof.
 intros H low c (w & v & B & M & ->). exact (H w v c B M).
Qed.
Print Assumptions exit_round.
