(** An explicit halting-state semantics for the original table.
    [Some (None,t)] is the configuration in state Z, on tape t.
    An additional tick there yields [None], so a successful run ending
    in Z always counts exactly the transitions up to and including 1RZ. *)
From Bank Require Export GChampion.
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

Lemma tick_stopped : forall s k, Nat.iter k (tick s) None=None.
Proof.
  intros s k. induction k as [|k I]; [reflexivity|rewrite Nat.iter_succ,I;reflexivity].
Qed.
Lemma stopping_order : forall s c n m u v,
    Nat.iter n (tick s) c=Some (None,u) ->
    Nat.iter m (tick s) c=Some (None,v) -> m<=n.
Proof.
  intros s c n m u v H J.
  destruct (Nat.le_gt_cases m n) as [K|K]; [exact K|].
  replace m with (S (m-S n)+n) in J by lia.
  rewrite Nat.iter_add,H,Nat.iter_succ_r in J.
  change (Nat.iter (m-S n) (tick s) None=Some (None,v)) in J.
  rewrite tick_stopped in J. discriminate.
Qed.
Theorem run_Z_unique : forall s n score m count,
    run_Z s n score -> run_Z s m count -> n=m /\ score=count.
Proof.
  intros s n score m count [u [H U]] [v [J V]].
  assert (T:n=m) by
    (apply Nat.le_antisymm; [exact (stopping_order _ _ _ _ _ _ J H) |
                             exact (stopping_order _ _ _ _ _ _ H J)]).
  subst m. rewrite H in J. injection J as ->. split; [reflexivity|].
  eapply ones_unique; eassumption.
Qed.

Lemma ones_state : forall p q t count, ones (p,t) count -> ones (q,t) count.
Proof.
  intros p q t count [p' [l [r [x [H K]]]]]. injection H as -> ->.
  exists q,l,r,x. split; [reflexivity|assumption].
Qed.
Lemma count_last : forall n count, with_final_write n count -> run_Z champion n count.
Proof.
  intros n count [m [q [l [r [H [J [-> V]]]]]]].
  exists (move_right (l,S1,r)). split.
  - rewrite Nat.iter_succ,(steps_tick _ _ _ _ H).
    cbn [active tick fst snd]. rewrite J. reflexivity.
  - exact (ones_state _ _ _ _ V).
Qed.

(** Both counting conventions refer to the very same computation. *)
Theorem counted_endpoint : forall b, champion_above b ->
    exists n c N, c0 -[parse champion]->> n / c /\ halted (parse champion) c /\
                  ones c N /\ b<N /\ N+2<=n /\ run_Z champion (S n) (S N).
Proof.
  intros b [n [c [N [H [J [W [K _]]]]]]].
  exists n,c,N. split; [exact H|]. split; [exact J|]. split; [exact W|].
  split; [exact K|]. split; [exact (time_gap _ _ _ H J W)|].
  apply count_last. exact (append_halt _ _ _ H J W).
Qed.
Theorem counted_conclusions : forall b, champion_above b ->
    exists n score, run_Z champion n score /\ b<score /\ score+2<=n /\
      (forall m count, run_Z champion m count -> m=n /\ count=score).
Proof.
  intros b H. destruct (counted_endpoint _ H) as [n [c [N [_ [_ [_ [K [U R0]]]]]]]].
  exists (S n),(S N). split; [exact R0|]. split; [lia|]. split; [lia|].
  intros m count M. exact (run_Z_unique _ _ _ _ _ M R0).
Qed.
Print Assumptions counted_conclusions.
