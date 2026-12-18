(** Invariants of counter vectors. *)
From G12 Require Export GData.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition good (k a:nat) := Nat.even a = true /\ k<=a.
Definition valid (v:list nat) :=
  match v with
  | [] => False
  | a::w => good 2 a /\ Forall (good 4) w
  end.

Lemma iter_invariant {A:Type} (P:A->Prop) (f:A->A)
    (H:forall x, P x -> P (f x)) : forall n x, P x -> P (Nat.iter n f x).
Proof.
  induction n; intros x V.
  - exact V.
  - apply H,IHn,V.
Qed.
Lemma evalR_length : forall j v n, length (evalR j v n) = j+1.
Proof.
  induction j as [|j IH]; intros v n.
  - reflexivity.
  - rewrite evalR_succ. cbn [length Nat.add]. f_equal.
    apply (iter_invariant (fun v => length v = j+1)).
    + intros w _. destruct j; [reflexivity|apply IH].
    + apply IH.
Qed.
Lemma f_length : forall j v, length (f j v) = j+1.
Proof. intros [|j] v; [reflexivity|apply evalR_length]. Qed.
