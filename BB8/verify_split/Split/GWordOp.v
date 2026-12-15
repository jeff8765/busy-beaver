(** One symbolic traversal of a block of ledger operations. Words
    remain literal between markers, which are never evaluated here. *)
From Split Require Export GWordAPI.
Set Default Goal Selector "!".
Open Scope nat_scope.

Lemma w_render_cat : forall v a b,
    render v (a++b) = render v a ++ render v b.
Proof.
  intros v a b. induction a; [reflexivity|].
  cbn [app render]. rewrite IHa,app_assoc. reflexivity.
Qed.
Lemma w_render_literal : forall v a, render v (map bit a) = a.
Proof.
  intros v a. induction a; [reflexivity|].
  cbn [map render expand app]. now rewrite IHa.
Qed.
Lemma w_render_more : forall v a b, render v (a++map bit b) = render v a ++ b.
Proof. intros. rewrite w_render_cat,w_render_literal. reflexivity. Qed.
Lemma w_rev {A:Type} : forall a:list A, rev' a = rev a.
Proof. intros a. unfold rev'. symmetry. apply rev_alt. Qed.

(** Strip a literal prefix only if every bit is present. *)
Fixpoint cutLiteral (u:bits) (w:list token) : option (list token) :=
  match u with
  | [] => Some w
  | b::t =>
    match w with
    | bit c::r => if Bool.eqb b c then cutLiteral t r else None
    | _ => None
    end
  end.
Lemma cutLiteral_ok : forall u w r, cutLiteral u w = Some r -> w=map bit u ++ r.
Proof.
  induction u as [|b t I]; intros w r H.
  - injection H as ->. reflexivity.
  - destruct w as [|[c|k i] w]; try discriminate.
    cbn [cutLiteral] in H. destruct (Bool.eqb b c) eqn:E; [|discriminate].
    pose proof (proj1 (Bool.eqb_true_iff b c) E) as Eq. subst c. rewrite (I _ _ H). reflexivity.
Qed.
Definition popX (n:nat) (w:list token) : option (list token) :=
  match n with
  | 0 => Some w
  | S _ =>
      match cutLiteral (rev' (rep X n)) (rev' w) with
      | None => None
      | Some r => Some (rev' r)
      end
  end.
Lemma popX_ok : forall n w r, popX n w = Some r ->
    w=r++map bit (rep X n).
Proof.
  intros [|n] w r H.
  - injection H as ->. now rewrite app_nil_r.
  - unfold popX in H.
    destruct (cutLiteral (rev' (rep X (S n))) (rev' w)) as [q|] eqn:C;
       [|discriminate].
    injection H as <-. apply cutLiteral_ok in C. rewrite !w_rev in C |- *.
    apply (f_equal (@rev token)) in C.
    rewrite rev_involutive,rev_app_distr,(@w_rev bool),map_rev,rev_involutive in C. exact C.
Qed.

Definition apply_op (i:op) (w:list token) : option (list token) :=
  match i with
  | ow => Some (w++map bit W)
  | _ =>
    match sweep w with
    | None => None
    | Some t =>
      match i with
      | ov n | op1 n => popX n t
      | oz => Some (t++map bit Y)
      | ow => None
      end
    end
  end.
Fixpoint walkOps (ops:list op) (w:list token) : option (list token) :=
  match ops with
  | [] => Some w
  | i::t =>
    match apply_op i w with
    | None => None
    | Some y => walkOps t y
    end
  end.
Lemma apply_op_ok : forall i w t, apply_op i w=Some t ->
    forall v, strip_step i (render v w) (render v t).
Proof.
  intros [n|n| |] w t H v; cbn [apply_op] in H.
  - destruct (sweep w) as [m|] eqn:E; [|discriminate].
    apply popX_ok in H. subst m. pose proof (sweep_ok v _ _ E) as J.
    rewrite w_render_more in J. constructor. exact J.
  - destruct (sweep w) as [m|] eqn:E; [|discriminate].
    apply popX_ok in H. subst m. pose proof (sweep_ok v _ _ E) as J.
    rewrite w_render_more in J. constructor. exact J.
  - destruct (sweep w) as [m|] eqn:E; [|discriminate].
    injection H as <-. rewrite w_render_cat. exact (ss_zero _ _ (sweep_ok v _ _ E)).
  - injection H as <-. rewrite w_render_cat. exact (ss_fold (render v w)).
Qed.
Theorem walkOps_ok : forall ops w t, walkOps ops w=Some t ->
    forall ns, plays ops (view w ns) (view t ns).
Proof.
  induction ops as [|i ops I]; intros w t H ns.
  - injection H as <-. constructor.
  - cbn [walkOps] in H. destruct (apply_op i w) as [m|] eqn:E; [|discriminate].
    eapply pl_cons; [apply apply_op_ok,E|apply I,H].
Qed.
