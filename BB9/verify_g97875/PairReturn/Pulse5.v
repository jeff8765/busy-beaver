(** 5-adic return data for the actual machines, including arbitrary
    long inputs. The finite equalities are checked by inductive arithmetic. *)
From Coq Require Import ZArith.
From PairReturn Require Export SeedCheck SeriesCheck.
Set Default Goal Selector "!".
Local Open Scope Z_scope.
Local Notation I := Z.of_nat.
Local Opaque pulseResult base5 U rate Z.pow Nat.pow Nat.iter.
Theorem defect5 j v : (4<=j)%nat -> ginput v ->
 let k:=K j v in exists m:Z,
 I (GTwo.second (f j v)+2*j+4)=c5 k+
  5^(I k+1)*(U*rate^(I (k/2-480))+5^960*m).
Proof.
  exact (series_lift5 pulseResult U rate (result5_ok pulse_seed power_factor)
           checkedSeries5 j v).
Qed.
Print Assumptions defect5.
