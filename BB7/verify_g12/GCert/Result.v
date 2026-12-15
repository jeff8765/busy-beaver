(** From the finite computation to a terminal live derivation. *)
From GCert Require Export Verify.
From G12 Require GSeed.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque GSeed.seed omega Nat.iter drive commonA commonV first_word final_word plans start_table.
Local Opaque target.

Definition terminal_above b := exists p u v k h t,
 live (terminal p u v k) h false t /\ 0<u /\ 0<v /\ 0<h /\ b<vlevel false t.

Lemma wins_sound : forall x m l r, honest x l r -> running final_word (vals l m) r ->
 wins x m=true -> terminal_above (target 29).
Proof.
 intros x m l [h z v] [H [k [r M]]] R B.
 change (models x l h z v H k r) in M.
 unfold wins in B. repeat rewrite andb_true_iff in B.
 destruct B as [[[[Z P] L] N] T].
 apply Nat.eqb_eq in L,N. rewrite (flag_ok M) in Z. destruct z;[discriminate|].
 pose proof (wallet_ok M) as W.
 pose proof (lpos_ok _ _ P l (funds W) (count_vars W)) as G.
 rewrite (height M) in G.
 pose proof (less_ok _ _ _ T l (funds W) (count_vars W)) as D.
 rewrite scale_ok,(tally M) in D.
 pose proof (record_best W) as U. rewrite N in U.
 assert (A:length (vals l m)=3) by (unfold vals;rewrite length_map;assumption).
 unfold running in R. destruct (vals l m) as [|a [|b [|c [|d t]]]];cbn [length] in A;try discriminate.
 rewrite finish_view in R.
 exists 13,(2*Z.to_nat a+1),(2*Z.to_nat b+1),(Z.to_nat c),h,v.
 split;[exact R|]. repeat split;lia.
Qed.

Lemma record_from_drive : approved=true -> terminal_above (target 29).
Proof.
 intro C. unfold approved in C.
 destruct (drive machine plans start_table []) as [[x m]|] eqn:D;[|discriminate].
 destruct honest_start as [l M].
 assert (S:running first_word (vals l []) (State commonA false commonV)).
 { change (live (view first_word []) commonA false commonV). rewrite start_view. exact live_start. }
 destruct (drive_ok machine honest sound_machine plans first_word final_word
   start_table [] x m l _ route_checked M (Forall_nil _) S D) as [t [b [U [A R]]]].
 exact (wins_sound _ _ _ _ U R C).
Qed.

Local Transparent target.
Theorem record_seed : exists p u v k h t,
 live (terminal p u v k) h false t /\ 0<u /\ 0<v /\ 0<h /\
 Nat.iter 29 omega GSeed.seed < vlevel false t.
Proof. exact (record_from_drive computed). Qed.

Theorem record29 : exists p u v k h t,
 live (terminal p u v k) h false t /\ 0<u /\ 0<v /\ 0<h /\
 Nat.iter 29 omega 29 < vlevel false t.
Proof.
 destruct record_seed as [p [u [v [k [h [t [L [U [V [H B]]]]]]]]]].
 exists p,u,v,k,h,t. split;[exact L|]. split;[exact U|]. split;[exact V|]. split;[exact H|].
 eapply Nat.le_lt_trans;[|exact B]. exact (it_base omega omega_steep omega_mono 29 29 GSeed.seed ltac:(lia) GSeed.seed_lb).
Qed.
Print Assumptions record_seed.
Print Assumptions record29.
