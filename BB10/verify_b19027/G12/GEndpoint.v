(** An explicit halting-state semantics for the original table.
    [Some (None,t)] is the configuration in state Z, on tape t.
    An additional tick there yields [None], so a successful run ending
    in Z always counts exactly the transitions up to and including 1RZ. *)
From G12 Require Export GNorm.
From Coq Require Import Lia PeanoNat.
Local Notation config := (Q * tape)%type.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition extended_config := option (option Q * tape).
Definition tick (s:String.string) (c:extended_config) : extended_config :=
  match c with
  | Some (Some q,(l,x,r)) =>
    match slot s q x with
    | Some (w,d,next) =>
      Some (next, match d with
                  | L => move_left (l,w,r)
                  | R => move_right (l,w,r)
                  end)
    | None => None
    end
  | _ => None
  end.
Definition active (c:config) : extended_config := Some (Some (fst c),snd c).
Definition run_Z (s:String.string) (n count:nat) :=
  exists t, Nat.iter n (tick s) (active c0) = Some (None,t) /\ ones (A,t) count.

Lemma parse_active : forall s q x w d p,
    parse s (q,x)=Some (w,d,p) -> slot s q x=Some (w,d,Some p).
Proof.
  intros s q x w d p. unfold parse.
  destruct (slot s q x) as [[[a b] [r|]]|]; intros H; try discriminate.
  injection H as -> -> ->. reflexivity.
Qed.
Lemma step_tick : forall s c c',
    c -[parse s]-> c' -> tick s (active c)=active c'.
Proof.
  intros s c c' H. destruct H as [q p x w l r J|q p x w l r J];
  cbn [tick active fst snd]; rewrite (parse_active _ _ _ _ _ _ J); reflexivity.
Qed.
Lemma steps_tick : forall s n c c',
    c -[parse s]->> n / c' ->
    Nat.iter n (tick s) (active c)=active c'.
Proof.
  intros s n c c' H. induction H as [c|n c d e H R0 I].
  - reflexivity.
  - rewrite Nat.iter_succ_r,(step_tick _ _ _ H). exact I.
Qed.
