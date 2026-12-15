(** The same register values and the same marker counts are valid for
    starts E and F. Their terminal words differ by one P on the left. *)
From G12 Require Export GShared GThirty.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque seed omega Nat.iter drive commonA commonV first_word final_word plans start_table.
Local Opaque target.

Definition dual_above b := exists u v k h t,
 live (terminal 13 u v k) h false t /\
 from_path Fblank (terminal 12 u v k) h false t /\
 0<u /\ 0<v /\ 0<h /\ b<hd 0 t.

Lemma dual_wins : forall x m l r, honest x l r ->
    held (view final_word (vals l m)) r ->
    from_held Fblank (view (clip final_word) (vals l m)) r ->
    wins x m && deep x=true -> dual_above (target 30).
Proof.
  intros x m l [h z v] [H [k [r M]]] R0 R1 B0.
  change (models x l h z v H k r) in M.
  unfold wins in B0. repeat rewrite andb_true_iff in B0.
  destruct B0 as [[[[[Z P0] L0] N] T] D0].
  apply Nat.eqb_eq in L0,N. rewrite (flag_ok M) in Z. destruct z; [discriminate|].
  pose proof (wallet_ok M) as W0.
  pose proof (lpos_ok _ _ P0 l (funds W0) (count_vars W0)) as G0.
  rewrite (height M) in G0.
  pose proof (deep_ok _ _ _ _ _ _ _ _ M N D0) as U.
  assert (A0:length (vals l m)=3) by (unfold vals;rewrite length_map;assumption).
  destruct (vals l m) as [|a [|b [|c [|d t]]]]; cbn [length] in A0; try discriminate.
  rewrite finish_view in R0. rewrite clip_finish in R1.
  exists (2*Z.to_nat a+1),(2*Z.to_nat b+1),(Z.to_nat c),h,v.
  split; [exact R0|]. split; [exact R1|]. repeat split; lia.
Qed.
Theorem dual_result : dual_above (target 30).
Proof.
  pose proof last_checked as C0. unfold last_success in C0.
  destruct (drive machine plans start_table []) as [[x m]|] eqn:D0; [|discriminate].
  destruct honest_start as [l M].
  destruct (simultaneous machine honest sound_machine plans start_table [] x m l
    _ M (Forall_nil _) D0) as [t [b [U [A0 T0]]]].
  eapply (dual_wins x m t b U); [| |exact C0].
  - apply (T0 _ _ route_checked held sync_one).
    change (vals l []) with ([]:list Z). rewrite start_view. exact live_start.
  - apply (T0 _ _ route_clipped (from_held Fblank) (from_one Fblank)).
    change (vals l []) with ([]:list Z). rewrite clip_start. exact from_F.
Qed.
Print Assumptions dual_result.
