(** A lossless projection of the accepted symbolic run, recording
    the count for each loop and the total number of elementary passes. *)
From Split Require Export UShort.
From SplitCert Require Export Driver.
Set Default Goal Selector "!".
Local Open Scope nat_scope.

Definition source (d:recurrence) (r:regs) (m:list Z) :=
  nth (which d) (Z.of_nat (remH r)::m) 0%Z.

Inductive job (p:plan) (r:regs) (m:list Z) (s:regs) (n:list Z) : nat -> Prop :=
| singleton : recur p=None -> follows (script p) r s ->
     aligned (joins p) m n -> job p r m s n (length (script p))
| chunk : forall d q u, recur p=Some d ->
     (stride d * Z.of_nat q + stop d = source d r m)%Z ->
     (0 < stride d)%Z ->
     times (follows (script p)) q r s ->
     adjusted q (shifts d) m u -> aligned (joins p) u n ->
     job p r m s n (q * length (script p)).

Inductive journal : list plan -> regs -> list Z -> regs -> list Z -> nat -> Prop :=
| log_nil : forall r m, journal [] r m r m 0
| log_cons : forall p ps r m s n v o i j, job p r m s n i ->
     journal ps s n v o j -> journal (p::ps) r m v o (i+j).

Lemma counted_loop : forall n h m d u, loop_count n h m d=Some u ->
  forall l r q, number l h=Z.of_nat (remH r) -> number l u=Z.of_nat q ->
   (stride d * Z.of_nat q + stop d = source d r (vals l m))%Z /\
   (0 < stride d)%Z.
Proof.
  intros n h m d u C l r q H Q. unfold loop_count in C.
  destruct (nth_error (h::m) (which d)) as [x|] eqn:X;[|discriminate].
  destruct (Z.ltb 0 (stride d)) eqn:S;[|discriminate].
  destruct (exactq (offset x (-stop d)) (stride d)) as [y|] eqn:Y;[|discriminate].
  destruct (leq n (lit 2) y);[|discriminate]. injection C as <-.
  split;[|apply Z.ltb_lt,S].
  pose proof (exactq_ok _ _ _ Y l) as T. rewrite Q,offset_ok in T.
  assert (E:nth_error (map (number l) (h::m)) (which d)=Some (number l x)).
  { rewrite nth_error_map,X. reflexivity. }
  unfold source,vals. rewrite <-H. cbn [map] in E.
  apply nth_error_nth with (d:=0%Z) in E. rewrite E. lia.
Qed.

Lemma trip_held : forall k l r u s, journey k l r u s ->
    held l r -> held u s.
Proof.
  intros k l r u s J. induction J;intro Init;[exact Init|].
  apply IHJ. eapply sync_one;[apply short_strip;eassumption|eassumption|assumption].
Qed.

Section Evaluation.
Context {A:Type} (E:engine A) (ok:A->list Z->regs->Prop) (cert:sound E ok).
Lemma record_job : forall a w w' x m y n l r,
   left_ok w a w'=true -> ok x l r -> safe (vals l m) ->
   advance_plan E a x m=Some (y,n) ->
   exists t s k, ok y t s /\ safe (vals t n) /\
    job a r (vals l m) s (vals t n) k /\
    journey k (view w (vals l m)) r (view w' (vals t n)) s.
Proof.
  intros a w w' x m y n l r P H K J.
  unfold left_ok in P. unfold advance_plan in J.
  destruct (recur a) as [d|] eqn:Rec.
  - destruct (loop_count (nvar E x) (headH E x) m d) as [u|] eqn:U;
       [|discriminate].
    destruct (shift_marks u (shifts d) m) as [m2|] eqn:F; [|discriminate].
    destruct (marks_safe (nvar E x) m2) eqn:I; [|discriminate].
    destruct (jump E (script a) u x m2) as [[b v]|] eqn:V; [|discriminate].
    destruct (denoted _ _ cert _ _ _ H) as [D [L ZH]].
    destruct (loop_count_ok _ _ _ _ _ U _ D L) as [q [Q C]].
    pose proof (marks_safe_ok _ _ _ I D L) as T.
    pose proof (shift_marks_ok _ _ _ _ F _ q C) as Sh.
    destruct (jump_ok _ _ cert _ _ _ _ _ _ _ _ _ H Q C V)
      as [t [s [B [M Z0]]]].
    destruct (close_marks_ok E ok cert _ _ _ _ _ _ _ B J) as [Y [N G]].
    rewrite M in G. exists t,s,(q * length (script a)).
    split;[exact Y|]. split;[exact N|]. split.
    + destruct (counted_loop _ _ _ _ _ U _ r _ ZH C).
      eapply chunk; eassumption.
    + exact (many_trips _ _ _ _ _ _ (short_many _ _ _ _ _ _ _ _ _ P Sh G K T N) Z0).
  - destruct (pass E (script a) x m) as [[b v]|] eqn:V; [|discriminate].
    destruct (pass_ok _ _ cert _ _ _ _ _ _ _ H V) as [t [s [B [M Z0]]]].
    destruct (close_marks_ok E ok cert _ _ _ _ _ _ _ B J) as [Y [N G]].
    rewrite M in G. exists t,s,(length (script a)).
    split;[exact Y|]. split;[exact N|]. split.
    + apply singleton;assumption.
    + exact (one_trip _ _ _ _ _ (short_once _ _ _ _ _ _ P G K N) Z0).
Qed.
Theorem record_drive : forall ps w w' x m y n l r, route w ps w' ->
 ok x l r -> safe (vals l m) -> drive E ps x m=Some (y,n) ->
 exists t s k, ok y t s /\ safe (vals t n) /\
    journal ps r (vals l m) s (vals t n) k /\
    journey k (view w (vals l m)) r (view w' (vals t n)) s.
Proof.
  intros ps w w' x m y n l r P. revert x m y n l r.
  induction P as [w|w a w' t w'' F U I]; intros x m y n l r H K D.
  - injection D as <- <-. exists l,r,0. split;[exact H|]. split;[exact K|].
    split;constructor.
  - cbn [drive] in D. destruct (advance_plan E a x m) as [[b v]|] eqn:B;
      [|discriminate].
    destruct (record_job _ _ _ _ _ _ _ _ _ F H K B)
      as [l' [r' [i [J [L [T Y]]]]]].
    destruct (I _ _ _ _ _ _ J L D) as [t' [s [j [S [Q [X Z0]]]]]].
    exists t',s,(i+j). split;[exact S|]. split;[exact Q|]. split.
    + eapply log_cons; eassumption.
    + eapply join_trip; eassumption.
Qed.
End Evaluation.
