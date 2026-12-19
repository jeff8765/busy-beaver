(** The two numerical witnesses. The proof uses the VM only on inductive
    types. Print Assumptions needs no machine integer specifications. *)
From Coq Require Import ZArith.
From PairReturn Require Export SeriesRunner.
Set Default Goal Selector "!".
Local Open Scope Z_scope.
Definition readPair5 (p:word*word) :=
 (value 9 (fst p) mod precision5,value 9 (snd p) mod precision5).
Theorem checkedSeries5 : readPair5 pulseResult = (U,rate).
Proof. vm_compute. reflexivity. Qed.
Print Assumptions checkedSeries5.
