(** A final diagonal application, still on the tape when A reads zero.
    Use the first entry of the terminal vector, not merely its length. *)
From GCert Require Export Result.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque GSeed.seed GSeed.tower omega Nat.iter drive commonA commonV first_word final_word plans start_table.
Local Opaque target.

Definition deep x :=
 match front_code (high x) (peeks x) with
 | None => false
 | Some (p,_) => less (size x) (best (purse x)) (scale 16 (offset p (-2)))
 end.
Definition last_success :=
 match drive machine plans start_table [] with
 | Some (x,m) => wins x m && deep x
 | None => false
 end.
Theorem last_checked : last_success=true.
Proof. vm_compute. reflexivity. Qed.

Lemma deep_ok : forall x l h z v H k r,
 models x l h z v H k r -> ticks (purse x)=29 -> deep x=true ->
 64 * target 30 + 64 <= hd 0 v.
Proof.
 intros x l h z v H k r M N D. unfold deep in D.
 destruct (front_code (high x) (peeks x)) as [[p d]|] eqn:E;[|discriminate].
 destruct (depicts_open _ _ _ _ _ _ _ _ _ (entries M) (latest_level M) E) as [j [J R]].
 pose proof (wallet_ok M) as W.
 pose proof (record_best W) as B. rewrite N in B.
 pose proof (less_ok _ _ _ D l (funds W) (count_vars W)) as L.
 rewrite scale_ok,offset_ok,J in L. pose proof (target_pos 29).
 assert (A:target 29+2<=j) by lia.
 eapply Nat.le_trans;[exact (target_step j 29 A)|]. apply (proj2 (major R));lia.
Qed.

Definition terminal_deep b := exists p u v k h t,
 live (terminal p u v k) h false t /\ 0<u /\ 0<v /\ 0<h /\ b<hd 0 t.

Lemma terminal_data : forall x m l r, honest x l r -> running final_word (vals l m) r ->
 wins x m && deep x=true -> terminal_deep (target 30).
Proof.
 intros x m l [h z v] [H [k [r M]]] R B.
 change (models x l h z v H k r) in M.
 unfold wins in B. repeat rewrite andb_true_iff in B.
 destruct B as [[[[[Z P] L] N] T] D].
 apply Nat.eqb_eq in L,N. rewrite (flag_ok M) in Z. destruct z;[discriminate|].
 pose proof (wallet_ok M) as W.
 pose proof (lpos_ok _ _ P l (funds W) (count_vars W)) as G.
 rewrite (height M) in G.
 pose proof (deep_ok _ _ _ _ _ _ _ _ M N D) as U.
 assert (A:length (vals l m)=3) by (unfold vals;rewrite length_map;assumption).
 unfold running in R. destruct (vals l m) as [|a [|b [|c [|d t]]]];cbn [length] in A;try discriminate.
 rewrite finish_view in R.
 exists 13,(2*Z.to_nat a+1),(2*Z.to_nat b+1),(Z.to_nat c),h,v.
 split;[exact R|]. repeat split;lia.
Qed.

Theorem record30_seed : terminal_deep (target 30).
Proof.
 pose proof last_checked as C. unfold last_success in C.
 destruct (drive machine plans start_table []) as [[x m]|] eqn:D;[|discriminate].
 destruct honest_start as [l M].
 assert (S:running first_word (vals l []) (State commonA false commonV)).
 { change (live (view first_word []) commonA false commonV). rewrite start_view. exact live_start. }
 destruct (drive_ok machine honest sound_machine plans first_word final_word
   start_table [] x m l _ route_checked M (Forall_nil _) S D) as [t [b [U [A R]]]].
 exact (terminal_data _ _ _ _ U R C).
Qed.

Lemma seed30 : 30<=GSeed.seed.
Proof.
 pose proof (GSeed.tower_inc 4).
 assert (B:29 <= GSeed.tower 4).
 { rewrite GSeed.tower_s, GSeed.tower3. change (29<=2^16).
   eapply Nat.le_trans with (m:=2^5);[change (29<=32);lia|apply Nat.pow_le_mono_r;lia]. }
 pose proof (GSeed.tower_lb (GSeed.tower 5)). change (30<=GSeed.tower (GSeed.tower 5)). lia.
Qed.
Local Transparent target.
Theorem record30 : terminal_deep (Nat.iter 30 omega 30).
Proof.
 destruct record30_seed as [p [u [v [k [h [t [L [U [V [H B]]]]]]]]]].
 exists p,u,v,k,h,t. split;[exact L|]. split;[exact U|]. split;[exact V|]. split;[exact H|].
 eapply Nat.le_lt_trans;[|exact B]. exact (it_base omega omega_steep omega_mono 30 30 GSeed.seed ltac:(lia) seed30).
Qed.
Print Assumptions record30_seed.
Print Assumptions record30.
