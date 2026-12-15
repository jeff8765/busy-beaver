(** Check all 1759 script blocks against the machine. *)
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
Lemma segment00 : route first_word plans00 tape0048.
Proof. apply (checkRoute_ok _ _ via00). vm_compute. reflexivity. Qed.
Lemma segment01 : route tape0048 plans01 tape0096.
Proof. apply (checkRoute_ok _ _ via01). vm_compute. reflexivity. Qed.
Lemma segment02 : route tape0096 plans02 tape0144.
Proof. apply (checkRoute_ok _ _ via02). vm_compute. reflexivity. Qed.
Lemma segment03 : route tape0144 plans03 tape0192.
Proof. apply (checkRoute_ok _ _ via03). vm_compute. reflexivity. Qed.
Lemma segment04 : route tape0192 plans04 tape0240.
Proof. apply (checkRoute_ok _ _ via04). vm_compute. reflexivity. Qed.
Lemma segment05 : route tape0240 plans05 tape0288.
Proof. apply (checkRoute_ok _ _ via05). vm_compute. reflexivity. Qed.
Lemma segment06 : route tape0288 plans06 tape0336.
Proof. apply (checkRoute_ok _ _ via06). vm_compute. reflexivity. Qed.
Lemma segment07 : route tape0336 plans07 tape0384.
Proof. apply (checkRoute_ok _ _ via07). vm_compute. reflexivity. Qed.
Lemma segment08 : route tape0384 plans08 tape0432.
Proof. apply (checkRoute_ok _ _ via08). vm_compute. reflexivity. Qed.
Lemma segment09 : route tape0432 plans09 tape0480.
Proof. apply (checkRoute_ok _ _ via09). vm_compute. reflexivity. Qed.
Lemma segment10 : route tape0480 plans10 tape0528.
Proof. apply (checkRoute_ok _ _ via10). vm_compute. reflexivity. Qed.
Lemma segment11 : route tape0528 plans11 tape0576.
Proof. apply (checkRoute_ok _ _ via11). vm_compute. reflexivity. Qed.
Lemma segment12 : route tape0576 plans12 tape0624.
Proof. apply (checkRoute_ok _ _ via12). vm_compute. reflexivity. Qed.
Lemma segment13 : route tape0624 plans13 tape0672.
Proof. apply (checkRoute_ok _ _ via13). vm_compute. reflexivity. Qed.
Lemma segment14 : route tape0672 plans14 tape0720.
Proof. apply (checkRoute_ok _ _ via14). vm_compute. reflexivity. Qed.
Lemma segment15 : route tape0720 plans15 tape0768.
Proof. apply (checkRoute_ok _ _ via15). vm_compute. reflexivity. Qed.
Lemma segment16 : route tape0768 plans16 tape0816.
Proof. apply (checkRoute_ok _ _ via16). vm_compute. reflexivity. Qed.
Lemma segment17 : route tape0816 plans17 tape0864.
Proof. apply (checkRoute_ok _ _ via17). vm_compute. reflexivity. Qed.
Lemma segment18 : route tape0864 plans18 tape0912.
Proof. apply (checkRoute_ok _ _ via18). vm_compute. reflexivity. Qed.
Lemma segment19 : route tape0912 plans19 tape0960.
Proof. apply (checkRoute_ok _ _ via19). vm_compute. reflexivity. Qed.
Lemma segment20 : route tape0960 plans20 tape1008.
Proof. apply (checkRoute_ok _ _ via20). vm_compute. reflexivity. Qed.
Lemma segment21 : route tape1008 plans21 tape1056.
Proof. apply (checkRoute_ok _ _ via21). vm_compute. reflexivity. Qed.
Lemma segment22 : route tape1056 plans22 tape1104.
Proof. apply (checkRoute_ok _ _ via22). vm_compute. reflexivity. Qed.
Lemma segment23 : route tape1104 plans23 tape1152.
Proof. apply (checkRoute_ok _ _ via23). vm_compute. reflexivity. Qed.
Lemma segment24 : route tape1152 plans24 tape1200.
Proof. apply (checkRoute_ok _ _ via24). vm_compute. reflexivity. Qed.
Lemma segment25 : route tape1200 plans25 tape1248.
Proof. apply (checkRoute_ok _ _ via25). vm_compute. reflexivity. Qed.
Lemma segment26 : route tape1248 plans26 tape1296.
Proof. apply (checkRoute_ok _ _ via26). vm_compute. reflexivity. Qed.
Lemma segment27 : route tape1296 plans27 tape1344.
Proof. apply (checkRoute_ok _ _ via27). vm_compute. reflexivity. Qed.
Lemma segment28 : route tape1344 plans28 tape1392.
Proof. apply (checkRoute_ok _ _ via28). vm_compute. reflexivity. Qed.
Lemma segment29 : route tape1392 plans29 tape1440.
Proof. apply (checkRoute_ok _ _ via29). vm_compute. reflexivity. Qed.
Lemma segment30 : route tape1440 plans30 tape1488.
Proof. apply (checkRoute_ok _ _ via30). vm_compute. reflexivity. Qed.
Lemma segment31 : route tape1488 plans31 tape1536.
Proof. apply (checkRoute_ok _ _ via31). vm_compute. reflexivity. Qed.
Lemma segment32 : route tape1536 plans32 tape1584.
Proof. apply (checkRoute_ok _ _ via32). vm_compute. reflexivity. Qed.
Lemma segment33 : route tape1584 plans33 tape1632.
Proof. apply (checkRoute_ok _ _ via33). vm_compute. reflexivity. Qed.
Lemma segment34 : route tape1632 plans34 tape1680.
Proof. apply (checkRoute_ok _ _ via34). vm_compute. reflexivity. Qed.
Lemma segment35 : route tape1680 plans35 tape1728.
Proof. apply (checkRoute_ok _ _ via35). vm_compute. reflexivity. Qed.
Lemma segment36 : route tape1728 plans36 final_word.
Proof. apply (checkRoute_ok _ _ via36). vm_compute. reflexivity. Qed.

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
  eapply route_app; [exact segment09|].
  eapply route_app; [exact segment10|].
  eapply route_app; [exact segment11|].
  eapply route_app; [exact segment12|].
  eapply route_app; [exact segment13|].
  eapply route_app; [exact segment14|].
  eapply route_app; [exact segment15|].
  eapply route_app; [exact segment16|].
  eapply route_app; [exact segment17|].
  eapply route_app; [exact segment18|].
  eapply route_app; [exact segment19|].
  eapply route_app; [exact segment20|].
  eapply route_app; [exact segment21|].
  eapply route_app; [exact segment22|].
  eapply route_app; [exact segment23|].
  eapply route_app; [exact segment24|].
  eapply route_app; [exact segment25|].
  eapply route_app; [exact segment26|].
  eapply route_app; [exact segment27|].
  eapply route_app; [exact segment28|].
  eapply route_app; [exact segment29|].
  eapply route_app; [exact segment30|].
  eapply route_app; [exact segment31|].
  eapply route_app; [exact segment32|].
  eapply route_app; [exact segment33|].
  eapply route_app; [exact segment34|].
  eapply route_app; [exact segment35|].
  exact segment36.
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

Theorem finish_view : forall a:Z, view final_word [a] = terminal 32 (2*Z.to_nat a+1).
Proof.
  intros a. unfold view,final_word,literals.
  rewrite !w_render_cat,!w_render_literal,!render_marker,!twice_X.
  cbn [nth]. unfold terminal. rewrite !w_rep_add.
  repeat rewrite <-app_assoc. reflexivity.
Qed.
Print Assumptions route_checked.
