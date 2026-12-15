(** End-to-end word certificate for all 481 blocks. Every hint is
    checked independently against [left_ok], including every join and
    every single-iteration identity required to authorize a loop. *)
From G12 Require Export GRouteWords.
Set Default Goal Selector "!".
Open Scope nat_scope.

Fixpoint checkRoute (w:list token) (ps:list plan) (via:list (list token))
                    (dest:list token) : bool :=
  match ps,via with
  | [],[] => sameWord w dest
  | p::t,u::v =>
      if left_ok w p u then checkRoute u t v dest else false
  | _,_ => false
  end.
Lemma checkRoute_ok : forall w ps via dest, checkRoute w ps via dest=true ->
    route w ps dest.
Proof.
  intros w ps. revert w. induction ps as [|p ps I]; intros w [|u via] dest H;
    try discriminate.
  - apply sameWord_ok in H. subst. constructor.
  - cbn [checkRoute] in H. destruct (left_ok w p u) eqn:K; [|discriminate].
    eapply route_cons; [exact K|apply (I _ via),H].
Qed.
Lemma route_app : forall a ps b qs c, route a ps b -> route b qs c ->
    route a (ps++qs) c.
Proof.
  intros a ps b qs c P0 Q0. induction P0 as [w|w p w' t w'' J K I].
  - exact Q0.
  - eapply route_cons; [exact J|apply I,Q0].
Qed.

Lemma segment00 : route first_word plans00 tape048.
Proof. apply (checkRoute_ok _ _ via00). vm_compute. reflexivity. Qed.
Lemma segment01 : route tape048 plans01 tape096.
Proof. apply (checkRoute_ok _ _ via01). vm_compute. reflexivity. Qed.
Lemma segment02 : route tape096 plans02 tape144.
Proof. apply (checkRoute_ok _ _ via02). vm_compute. reflexivity. Qed.
Lemma segment03 : route tape144 plans03 tape192.
Proof. apply (checkRoute_ok _ _ via03). vm_compute. reflexivity. Qed.
Lemma segment04 : route tape192 plans04 tape240.
Proof. apply (checkRoute_ok _ _ via04). vm_compute. reflexivity. Qed.
Lemma segment05 : route tape240 plans05 tape288.
Proof. apply (checkRoute_ok _ _ via05). vm_compute. reflexivity. Qed.
Lemma segment06 : route tape288 plans06 tape336.
Proof. apply (checkRoute_ok _ _ via06). vm_compute. reflexivity. Qed.
Lemma segment07 : route tape336 plans07 tape384.
Proof. apply (checkRoute_ok _ _ via07). vm_compute. reflexivity. Qed.
Lemma segment08 : route tape384 plans08 tape432.
Proof. apply (checkRoute_ok _ _ via08). vm_compute. reflexivity. Qed.
Lemma segment09 : route tape432 plans09 final_word.
Proof. apply (checkRoute_ok _ _ via09). vm_compute. reflexivity. Qed.

Theorem route_checked : route first_word plans final_word.
Proof.
  unfold plans.
  eapply route_app; [exact segment00|].
  eapply route_app; [exact segment01|].
  eapply route_app; [exact segment02|].
  eapply route_app; [exact segment03|].
  eapply route_app; [exact segment04|].
  eapply route_app; [exact segment05|].
  eapply route_app; [exact segment06|].
  eapply route_app; [exact segment07|].
  eapply route_app; [exact segment08|].
  exact segment09.
Qed.

Theorem start_view : view first_word []=commonLeft.
Proof. apply w_render_literal. Qed.
Lemma render_marker : forall v k i,
    render v [mark k i] = rep (unitBits k) (v i).
Proof. intros. cbn [render expand]. rewrite app_nil_r. reflexivity. Qed.
Lemma twice_X : forall n, rep (unitBits XX) n = rep X (2*n).
Proof.
  induction n as [|n I]; [reflexivity|]. cbn [rep].
  replace (2*S n) with (2+2*n) by lia. rewrite w_rep_add,I. reflexivity.
Qed.
Theorem finish_view : forall a b c:Z,
 view final_word [a;b;c] =
 terminal 13 (2*Z.to_nat a+1) (2*Z.to_nat b+1) (Z.to_nat c).
Proof.
  intros a b c. unfold view,final_word,literals.
  rewrite !w_render_cat,!w_render_literal,!render_marker,!twice_X.
  cbn [nth]. unfold terminal. rewrite !w_rep_add.
  repeat rewrite <-app_assoc. reflexivity.
Qed.
Print Assumptions route_checked.
