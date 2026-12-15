(** The F start uses the identical list of plans and joins. Removing the
    first five tokens from each boundary gives fresh hints, checked from
    scratch by the ordinary symbolic tape verifier. *)
From G12 Require Export GAlternative.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition clip (w:list token) := skipn 5 w.
Lemma clip_segment00 : route (clip first_word) plans00 (clip tape048).
Proof. apply (checkRoute_ok _ _ (map clip via00)). vm_compute. reflexivity. Qed.
Lemma clip_segment01 : route (clip tape048) plans01 (clip tape096).
Proof. apply (checkRoute_ok _ _ (map clip via01)). vm_compute. reflexivity. Qed.
Lemma clip_segment02 : route (clip tape096) plans02 (clip tape144).
Proof. apply (checkRoute_ok _ _ (map clip via02)). vm_compute. reflexivity. Qed.
Lemma clip_segment03 : route (clip tape144) plans03 (clip tape192).
Proof. apply (checkRoute_ok _ _ (map clip via03)). vm_compute. reflexivity. Qed.
Lemma clip_segment04 : route (clip tape192) plans04 (clip tape240).
Proof. apply (checkRoute_ok _ _ (map clip via04)). vm_compute. reflexivity. Qed.
Lemma clip_segment05 : route (clip tape240) plans05 (clip tape288).
Proof. apply (checkRoute_ok _ _ (map clip via05)). vm_compute. reflexivity. Qed.
Lemma clip_segment06 : route (clip tape288) plans06 (clip tape336).
Proof. apply (checkRoute_ok _ _ (map clip via06)). vm_compute. reflexivity. Qed.
Lemma clip_segment07 : route (clip tape336) plans07 (clip tape384).
Proof. apply (checkRoute_ok _ _ (map clip via07)). vm_compute. reflexivity. Qed.
Lemma clip_segment08 : route (clip tape384) plans08 (clip tape432).
Proof. apply (checkRoute_ok _ _ (map clip via08)). vm_compute. reflexivity. Qed.
Lemma clip_segment09 : route (clip tape432) plans09 (clip final_word).
Proof. apply (checkRoute_ok _ _ (map clip via09)). vm_compute. reflexivity. Qed.

Theorem route_clipped : route (clip first_word) plans (clip final_word).
Proof.
  unfold plans.
  eapply route_app; [exact clip_segment00|].
  eapply route_app; [exact clip_segment01|].
  eapply route_app; [exact clip_segment02|].
  eapply route_app; [exact clip_segment03|].
  eapply route_app; [exact clip_segment04|].
  eapply route_app; [exact clip_segment05|].
  eapply route_app; [exact clip_segment06|].
  eapply route_app; [exact clip_segment07|].
  eapply route_app; [exact clip_segment08|].
  exact clip_segment09.
Qed.


Lemma clip_start : view (clip first_word) []=common 2.
Proof. reflexivity. Qed.
Lemma clip_finish : forall a b c:Z,
 view (clip final_word) [a;b;c] =
 terminal 12 (2*Z.to_nat a+1) (2*Z.to_nat b+1) (Z.to_nat c).
Proof.
  intros a b c. apply (app_inv_head P).
  exact (finish_view a b c).
Qed.
Print Assumptions route_clipped.
