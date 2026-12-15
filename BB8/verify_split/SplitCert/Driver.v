(** Compose a sound scalar engine with the independently checked
    word trajectory. Compute the final marker counts before a jump:
    the engine may replace its variable environment during the jump. *)
From SplitCert Require Export MarkCalc Sync.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition close_marks {A} (E:engine A) (g:list glue) (out:option (A*list lin)) :=
  match out with
  | Some (y,m) =>
    match join_marks g m with
    | Some n => if marks_safe (nvar E y) n then Some (y,n) else None
    | None => None
    end
  | None => None
  end.

Definition advance_plan {A} (E:engine A) (a:plan) (x:A) (m:list lin) :=
  let out :=
    match recur a with
    | None => pass E (script a) x m
    | Some d =>
      match loop_count (nvar E x) (headH E x) m d with
      | None => None
      | Some u =>
        match shift_marks u (shifts d) m with
        | None => None
        | Some m2 =>
          if marks_safe (nvar E x) m2 then jump E (script a) u x m2 else None
        end
      end
    end in
  close_marks E (joins a) out.

Fixpoint drive {A} (E:engine A) (ps:list plan) (x:A) (m:list lin) :
    option (A*list lin) :=
  match ps with
  | [] => Some (x,m)
  | a::t =>
    match advance_plan E a x m with
    | Some (y,n) => drive E t y n
    | None => None
    end
  end.

Lemma drive_app : forall {A} (E:engine A) ps qs x m y n,
    drive E ps x m=Some (y,n) -> drive E (ps++qs) x m=drive E qs y n.
Proof.
  intros A E ps. induction ps as [|a ps I]; intros qs x m y n H.
  - injection H as -> ->. reflexivity.
  - cbn [app drive] in H |- *.
    destruct (advance_plan E a x m) as [[u v]|] eqn:J; [|discriminate].
    apply I,H.
Qed.

Section Verified.
Context {A:Type} (E:engine A) (ok:A->list Z->regs->Prop) (cert:sound E ok).

Lemma close_marks_ok : forall g u v y n t s,
    ok u t s -> close_marks E g (Some (u,v))=Some (y,n) ->
    ok y t s /\ safe (vals t n) /\ aligned g (vals t v) (vals t n).
Proof.
  intros g u v y n t s H J.
  destruct (denoted _ _ cert _ _ _ H) as [D [L _]].
  cbn [close_marks] in J.
  destruct (join_marks g v) as [w|] eqn:V; [|discriminate].
  destruct (marks_safe (nvar E u) w) eqn:W; [|discriminate].
  injection J as <- <-. split; [exact H|].
  split; [exact (marks_safe_ok _ _ _ W D L)|apply join_marks_ok,V].
Qed.

Lemma advance_plan_ok : forall a w w' x m y n l r,
   left_ok w a w'=true -> ok x l r -> safe (vals l m) ->
   running w (vals l m) r -> advance_plan E a x m=Some (y,n) ->
   exists t s, ok y t s /\ safe (vals t n) /\ running w' (vals t n) s.
Proof.
  intros a w w' x m y n l r P H K R J.
  unfold left_ok in P. unfold advance_plan in J.
  destruct (recur a) as [d|] eqn:Rec.
  - destruct (loop_count (nvar E x) (headH E x) m d) as [u|] eqn:U;
       [|discriminate].
    destruct (shift_marks u (shifts d) m) as [m2|] eqn:F; [|discriminate].
    destruct (marks_safe (nvar E x) m2) eqn:I; [|discriminate].
    destruct (jump E (script a) u x m2) as [[b v]|] eqn:V; [|discriminate].
    destruct (denoted _ _ cert _ _ _ H) as [D [L _]].
    destruct (loop_count_ok _ _ _ _ _ U _ D L) as [q [Q C]].
    pose proof (marks_safe_ok _ _ _ I D L) as T.
    pose proof (shift_marks_ok _ _ _ _ F _ q C) as Sh.
    destruct (jump_ok _ _ cert _ _ _ _ _ _ _ _ _ H Q C V)
      as [t [s [B [M Z0]]]].
    destruct (close_marks_ok _ _ _ _ _ _ _ B J) as [Y [N G]].
    rewrite M in G. exists t,s. split; [exact Y|]. split; [exact N|].
    exact (sync_times _ _ _ _ _ _ (word_many _ _ _ _ _ _ _ _ _ P Sh G K T N) Z0 R).
  - destruct (pass E (script a) x m) as [[b v]|] eqn:V; [|discriminate].
    destruct (pass_ok _ _ cert _ _ _ _ _ _ _ H V) as [t [s [B [M Z0]]]].
    destruct (close_marks_ok _ _ _ _ _ _ _ B J) as [Y [N G]].
    rewrite M in G. exists t,s. split; [exact Y|]. split; [exact N|].
    exact (sync_script _ _ _ _ _ (word_once _ _ _ _ _ _ P G K N) Z0 R).
Qed.

Theorem drive_ok : forall ps w w' x m y n l r, route w ps w' ->
 ok x l r -> safe (vals l m) -> running w (vals l m) r ->
 drive E ps x m=Some (y,n) ->
 exists t s, ok y t s /\ safe (vals t n) /\ running w' (vals t n) s.
Proof.
  intros ps w w' x m y n l r P. revert x m y n l r.
  induction P as [w|w a w' t w'' F U I]; intros x m y n l r H K R D.
  - injection D as <- <-. exists l,r. auto.
  - cbn [drive] in D. destruct (advance_plan E a x m) as [[b v]|] eqn:B;
      [|discriminate].
    destruct (advance_plan_ok _ _ _ _ _ _ _ _ _ F H K R B)
      as [l' [r' [J [L T]]]].
    exact (I _ _ _ _ _ _ J L T D).
Qed.

End Verified.
Print Assumptions drive_ok.
Print Assumptions drive_app.
