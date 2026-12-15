(** Check all 3173 script blocks against the machine. *)
From Split Require Export GRouteWords.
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
Lemma segment00 : route first_word plans00 tape0040.
Proof. apply (checkRoute_ok _ _ via00). vm_compute. reflexivity. Qed.
Lemma segment01 : route tape0040 plans01 tape0080.
Proof. apply (checkRoute_ok _ _ via01). vm_compute. reflexivity. Qed.
Lemma segment02 : route tape0080 plans02 tape0120.
Proof. apply (checkRoute_ok _ _ via02). vm_compute. reflexivity. Qed.
Lemma segment03 : route tape0120 plans03 tape0160.
Proof. apply (checkRoute_ok _ _ via03). vm_compute. reflexivity. Qed.
Lemma segment04 : route tape0160 plans04 tape0200.
Proof. apply (checkRoute_ok _ _ via04). vm_compute. reflexivity. Qed.
Lemma segment05 : route tape0200 plans05 tape0240.
Proof. apply (checkRoute_ok _ _ via05). vm_compute. reflexivity. Qed.
Lemma segment06 : route tape0240 plans06 tape0280.
Proof. apply (checkRoute_ok _ _ via06). vm_compute. reflexivity. Qed.
Lemma segment07 : route tape0280 plans07 tape0320.
Proof. apply (checkRoute_ok _ _ via07). vm_compute. reflexivity. Qed.
Lemma segment08 : route tape0320 plans08 tape0360.
Proof. apply (checkRoute_ok _ _ via08). vm_compute. reflexivity. Qed.
Lemma segment09 : route tape0360 plans09 tape0400.
Proof. apply (checkRoute_ok _ _ via09). vm_compute. reflexivity. Qed.
Lemma segment10 : route tape0400 plans10 tape0440.
Proof. apply (checkRoute_ok _ _ via10). vm_compute. reflexivity. Qed.
Lemma segment11 : route tape0440 plans11 tape0480.
Proof. apply (checkRoute_ok _ _ via11). vm_compute. reflexivity. Qed.
Lemma segment12 : route tape0480 plans12 tape0520.
Proof. apply (checkRoute_ok _ _ via12). vm_compute. reflexivity. Qed.
Lemma segment13 : route tape0520 plans13 tape0560.
Proof. apply (checkRoute_ok _ _ via13). vm_compute. reflexivity. Qed.
Lemma segment14 : route tape0560 plans14 tape0600.
Proof. apply (checkRoute_ok _ _ via14). vm_compute. reflexivity. Qed.
Lemma segment15 : route tape0600 plans15 tape0640.
Proof. apply (checkRoute_ok _ _ via15). vm_compute. reflexivity. Qed.
Lemma segment16 : route tape0640 plans16 tape0680.
Proof. apply (checkRoute_ok _ _ via16). vm_compute. reflexivity. Qed.
Lemma segment17 : route tape0680 plans17 tape0720.
Proof. apply (checkRoute_ok _ _ via17). vm_compute. reflexivity. Qed.
Lemma segment18 : route tape0720 plans18 tape0760.
Proof. apply (checkRoute_ok _ _ via18). vm_compute. reflexivity. Qed.
Lemma segment19 : route tape0760 plans19 tape0800.
Proof. apply (checkRoute_ok _ _ via19). vm_compute. reflexivity. Qed.
Lemma segment20 : route tape0800 plans20 tape0840.
Proof. apply (checkRoute_ok _ _ via20). vm_compute. reflexivity. Qed.
Lemma segment21 : route tape0840 plans21 tape0880.
Proof. apply (checkRoute_ok _ _ via21). vm_compute. reflexivity. Qed.
Lemma segment22 : route tape0880 plans22 tape0920.
Proof. apply (checkRoute_ok _ _ via22). vm_compute. reflexivity. Qed.
Lemma segment23 : route tape0920 plans23 tape0960.
Proof. apply (checkRoute_ok _ _ via23). vm_compute. reflexivity. Qed.
Lemma segment24 : route tape0960 plans24 tape1000.
Proof. apply (checkRoute_ok _ _ via24). vm_compute. reflexivity. Qed.
Lemma segment25 : route tape1000 plans25 tape1040.
Proof. apply (checkRoute_ok _ _ via25). vm_compute. reflexivity. Qed.
Lemma segment26 : route tape1040 plans26 tape1080.
Proof. apply (checkRoute_ok _ _ via26). vm_compute. reflexivity. Qed.
Lemma segment27 : route tape1080 plans27 tape1120.
Proof. apply (checkRoute_ok _ _ via27). vm_compute. reflexivity. Qed.
Lemma segment28 : route tape1120 plans28 tape1160.
Proof. apply (checkRoute_ok _ _ via28). vm_compute. reflexivity. Qed.
Lemma segment29 : route tape1160 plans29 tape1200.
Proof. apply (checkRoute_ok _ _ via29). vm_compute. reflexivity. Qed.
Lemma segment30 : route tape1200 plans30 tape1240.
Proof. apply (checkRoute_ok _ _ via30). vm_compute. reflexivity. Qed.
Lemma segment31 : route tape1240 plans31 tape1280.
Proof. apply (checkRoute_ok _ _ via31). vm_compute. reflexivity. Qed.
Lemma segment32 : route tape1280 plans32 tape1320.
Proof. apply (checkRoute_ok _ _ via32). vm_compute. reflexivity. Qed.
Lemma segment33 : route tape1320 plans33 tape1360.
Proof. apply (checkRoute_ok _ _ via33). vm_compute. reflexivity. Qed.
Lemma segment34 : route tape1360 plans34 tape1400.
Proof. apply (checkRoute_ok _ _ via34). vm_compute. reflexivity. Qed.
Lemma segment35 : route tape1400 plans35 tape1440.
Proof. apply (checkRoute_ok _ _ via35). vm_compute. reflexivity. Qed.
Lemma segment36 : route tape1440 plans36 tape1480.
Proof. apply (checkRoute_ok _ _ via36). vm_compute. reflexivity. Qed.
Lemma segment37 : route tape1480 plans37 tape1520.
Proof. apply (checkRoute_ok _ _ via37). vm_compute. reflexivity. Qed.
Lemma segment38 : route tape1520 plans38 tape1560.
Proof. apply (checkRoute_ok _ _ via38). vm_compute. reflexivity. Qed.
Lemma segment39 : route tape1560 plans39 tape1600.
Proof. apply (checkRoute_ok _ _ via39). vm_compute. reflexivity. Qed.
Lemma segment40 : route tape1600 plans40 tape1640.
Proof. apply (checkRoute_ok _ _ via40). vm_compute. reflexivity. Qed.
Lemma segment41 : route tape1640 plans41 tape1680.
Proof. apply (checkRoute_ok _ _ via41). vm_compute. reflexivity. Qed.
Lemma segment42 : route tape1680 plans42 tape1720.
Proof. apply (checkRoute_ok _ _ via42). vm_compute. reflexivity. Qed.
Lemma segment43 : route tape1720 plans43 tape1760.
Proof. apply (checkRoute_ok _ _ via43). vm_compute. reflexivity. Qed.
Lemma segment44 : route tape1760 plans44 tape1800.
Proof. apply (checkRoute_ok _ _ via44). vm_compute. reflexivity. Qed.
Lemma segment45 : route tape1800 plans45 tape1840.
Proof. apply (checkRoute_ok _ _ via45). vm_compute. reflexivity. Qed.
Lemma segment46 : route tape1840 plans46 tape1880.
Proof. apply (checkRoute_ok _ _ via46). vm_compute. reflexivity. Qed.
Lemma segment47 : route tape1880 plans47 tape1920.
Proof. apply (checkRoute_ok _ _ via47). vm_compute. reflexivity. Qed.
Lemma segment48 : route tape1920 plans48 tape1960.
Proof. apply (checkRoute_ok _ _ via48). vm_compute. reflexivity. Qed.
Lemma segment49 : route tape1960 plans49 tape2000.
Proof. apply (checkRoute_ok _ _ via49). vm_compute. reflexivity. Qed.
Lemma segment50 : route tape2000 plans50 tape2040.
Proof. apply (checkRoute_ok _ _ via50). vm_compute. reflexivity. Qed.
Lemma segment51 : route tape2040 plans51 tape2080.
Proof. apply (checkRoute_ok _ _ via51). vm_compute. reflexivity. Qed.
Lemma segment52 : route tape2080 plans52 tape2120.
Proof. apply (checkRoute_ok _ _ via52). vm_compute. reflexivity. Qed.
Lemma segment53 : route tape2120 plans53 tape2160.
Proof. apply (checkRoute_ok _ _ via53). vm_compute. reflexivity. Qed.
Lemma segment54 : route tape2160 plans54 tape2200.
Proof. apply (checkRoute_ok _ _ via54). vm_compute. reflexivity. Qed.
Lemma segment55 : route tape2200 plans55 tape2240.
Proof. apply (checkRoute_ok _ _ via55). vm_compute. reflexivity. Qed.
Lemma segment56 : route tape2240 plans56 tape2280.
Proof. apply (checkRoute_ok _ _ via56). vm_compute. reflexivity. Qed.
Lemma segment57 : route tape2280 plans57 tape2320.
Proof. apply (checkRoute_ok _ _ via57). vm_compute. reflexivity. Qed.
Lemma segment58 : route tape2320 plans58 tape2360.
Proof. apply (checkRoute_ok _ _ via58). vm_compute. reflexivity. Qed.
Lemma segment59 : route tape2360 plans59 tape2400.
Proof. apply (checkRoute_ok _ _ via59). vm_compute. reflexivity. Qed.
Lemma segment60 : route tape2400 plans60 tape2440.
Proof. apply (checkRoute_ok _ _ via60). vm_compute. reflexivity. Qed.
Lemma segment61 : route tape2440 plans61 tape2480.
Proof. apply (checkRoute_ok _ _ via61). vm_compute. reflexivity. Qed.
Lemma segment62 : route tape2480 plans62 tape2520.
Proof. apply (checkRoute_ok _ _ via62). vm_compute. reflexivity. Qed.
Lemma segment63 : route tape2520 plans63 tape2560.
Proof. apply (checkRoute_ok _ _ via63). vm_compute. reflexivity. Qed.
Lemma segment64 : route tape2560 plans64 tape2600.
Proof. apply (checkRoute_ok _ _ via64). vm_compute. reflexivity. Qed.
Lemma segment65 : route tape2600 plans65 tape2640.
Proof. apply (checkRoute_ok _ _ via65). vm_compute. reflexivity. Qed.
Lemma segment66 : route tape2640 plans66 tape2680.
Proof. apply (checkRoute_ok _ _ via66). vm_compute. reflexivity. Qed.
Lemma segment67 : route tape2680 plans67 tape2720.
Proof. apply (checkRoute_ok _ _ via67). vm_compute. reflexivity. Qed.
Lemma segment68 : route tape2720 plans68 tape2760.
Proof. apply (checkRoute_ok _ _ via68). vm_compute. reflexivity. Qed.
Lemma segment69 : route tape2760 plans69 tape2800.
Proof. apply (checkRoute_ok _ _ via69). vm_compute. reflexivity. Qed.
Lemma segment70 : route tape2800 plans70 tape2840.
Proof. apply (checkRoute_ok _ _ via70). vm_compute. reflexivity. Qed.
Lemma segment71 : route tape2840 plans71 tape2880.
Proof. apply (checkRoute_ok _ _ via71). vm_compute. reflexivity. Qed.
Lemma segment72 : route tape2880 plans72 tape2920.
Proof. apply (checkRoute_ok _ _ via72). vm_compute. reflexivity. Qed.
Lemma segment73 : route tape2920 plans73 tape2960.
Proof. apply (checkRoute_ok _ _ via73). vm_compute. reflexivity. Qed.
Lemma segment74 : route tape2960 plans74 tape3000.
Proof. apply (checkRoute_ok _ _ via74). vm_compute. reflexivity. Qed.
Lemma segment75 : route tape3000 plans75 tape3040.
Proof. apply (checkRoute_ok _ _ via75). vm_compute. reflexivity. Qed.
Lemma segment76 : route tape3040 plans76 tape3080.
Proof. apply (checkRoute_ok _ _ via76). vm_compute. reflexivity. Qed.
Lemma segment77 : route tape3080 plans77 tape3120.
Proof. apply (checkRoute_ok _ _ via77). vm_compute. reflexivity. Qed.
Lemma segment78 : route tape3120 plans78 tape3160.
Proof. apply (checkRoute_ok _ _ via78). vm_compute. reflexivity. Qed.
Lemma segment79 : route tape3160 plans79 final_word.
Proof. apply (checkRoute_ok _ _ via79). vm_compute. reflexivity. Qed.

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
  eapply route_app; [exact segment36|].
  eapply route_app; [exact segment37|].
  eapply route_app; [exact segment38|].
  eapply route_app; [exact segment39|].
  eapply route_app; [exact segment40|].
  eapply route_app; [exact segment41|].
  eapply route_app; [exact segment42|].
  eapply route_app; [exact segment43|].
  eapply route_app; [exact segment44|].
  eapply route_app; [exact segment45|].
  eapply route_app; [exact segment46|].
  eapply route_app; [exact segment47|].
  eapply route_app; [exact segment48|].
  eapply route_app; [exact segment49|].
  eapply route_app; [exact segment50|].
  eapply route_app; [exact segment51|].
  eapply route_app; [exact segment52|].
  eapply route_app; [exact segment53|].
  eapply route_app; [exact segment54|].
  eapply route_app; [exact segment55|].
  eapply route_app; [exact segment56|].
  eapply route_app; [exact segment57|].
  eapply route_app; [exact segment58|].
  eapply route_app; [exact segment59|].
  eapply route_app; [exact segment60|].
  eapply route_app; [exact segment61|].
  eapply route_app; [exact segment62|].
  eapply route_app; [exact segment63|].
  eapply route_app; [exact segment64|].
  eapply route_app; [exact segment65|].
  eapply route_app; [exact segment66|].
  eapply route_app; [exact segment67|].
  eapply route_app; [exact segment68|].
  eapply route_app; [exact segment69|].
  eapply route_app; [exact segment70|].
  eapply route_app; [exact segment71|].
  eapply route_app; [exact segment72|].
  eapply route_app; [exact segment73|].
  eapply route_app; [exact segment74|].
  eapply route_app; [exact segment75|].
  eapply route_app; [exact segment76|].
  eapply route_app; [exact segment77|].
  eapply route_app; [exact segment78|].
  exact segment79.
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

Theorem finish_view : forall a b c d:Z,
    view final_word [a;b;c;d] = terminal (Z.to_nat a) (Z.to_nat b) (Z.to_nat c) (Z.to_nat d).
Proof.
  intros. unfold view,final_word,literals.
  rewrite !w_render_cat,!w_render_literal,!render_marker.
  cbn [nth]. reflexivity.
Qed.
Print Assumptions route_checked.
