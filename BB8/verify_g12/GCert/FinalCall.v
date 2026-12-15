(** One additional diagonal is still encoded in the first vector entry. *)
From GCert Require Export Ordinary.
From G12 Require Export GRoute.
From G12 Require GSeed.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque GSeed.seed GSeed.tower omega Nat.iter drive commonA commonV first_word final_word plans start_table.
Local Opaque strong_target.

Definition wins (x:table) m :=
 tailZ x && lpos (size x) (regH x) &&
 (length (m:list lin)=?1) && (ticks (purse x)=?97).

Definition deep x :=
 match front_code (high x) (peeks x) with
 | None => false
 | Some (p,_) => less (size x) (best (purse x)) (scale 16 (offset p (-2)))
 end.
Local Open Scope Z_scope.
Definition dec12 := 1000000000000.
Definition stamp x z :=
  Z.eqb (free x mod dec12) z &&
    forallb (fun a=>Z.eqb (a mod dec12) 0) (coef x).
Definition marked x (m:list lin) :=
  match peeks x,m with
  | twin p,[a] =>
    tailZ x && lpos (size x) (regH x) && lpos (size x) a &&
    stamp (regH x) 859116148050 && stamp (indexJ x) 304643985921 &&
    stamp (high x) 127245575970 && stamp p 127245575970 &&
    stamp a 706439045972
  | _,_ => false
  end.
Local Close Scope Z_scope.
Definition last_success :=
 match drive machine plans start_table [] with
 | Some (x,m) => wins x m && deep x && marked x m
 | None => false
 end.
Theorem last_checked : last_success=true.
Proof. vm_compute. reflexivity. Qed.

Definition capture :=
  match drive machine plans start_table [] with
  | Some (x,m) => marked x m
  | None => false
  end.
Theorem capture_ok : capture=true.
Proof.
  pose proof last_checked as C. unfold last_success in C. unfold capture.
  destruct (drive machine plans start_table []) as [[x m]|];[|discriminate].
  apply andb_true_iff in C. exact (proj2 C).
Qed.
Lemma deep_ok : forall x l h z v H k r,
 models x l h z v H k r -> ticks (purse x)=97 -> deep x=true ->
 64 * strong_target 98 + 64 <= hd 0 v.
Proof.
 intros x l h z v H k r M N D. unfold deep in D.
 destruct (front_code (high x) (peeks x)) as [[p d]|] eqn:E;[|discriminate].
 destruct (depicts_open _ _ _ _ _ _ _ _ _ (entries M) (latest_level M) E) as [j [J R]].
 pose proof (wallet_ok M) as W.
 pose proof (record_best W) as B. rewrite N in B.
 pose proof (less_ok _ _ _ D l (funds W) (count_vars W)) as L.
 rewrite scale_ok,offset_ok,J in L. pose proof (strong_pos 97).
 assert (A:strong_target 97+2<=j) by lia.
 eapply Nat.le_trans;[exact (strong_step j 97 ltac:(lia) A)|]. apply (proj2 (major R));lia.
Qed.

Definition terminal_deep b := exists p u h t,
 live (terminal p u) h true t /\ 0<u /\ 0<h /\ b<hd 0 t.

Lemma terminal_data : forall x m l r, honest x l r -> running final_word (vals l m) r ->
 wins x m && deep x=true -> terminal_deep (strong_target 98).
Proof.
 intros x m l [h z v] [H [k [r M]]] R B.
 change (models x l h z v H k r) in M.
 unfold wins in B. repeat rewrite andb_true_iff in B.
 destruct B as [[[[Z P] L] N] D].
 apply Nat.eqb_eq in L,N. rewrite (flag_ok M) in Z. subst z.
 pose proof (wallet_ok M) as W.
 pose proof (lpos_ok _ _ P l (funds W) (count_vars W)) as G.
 rewrite (height M) in G.
 pose proof (deep_ok _ _ _ _ _ _ _ _ M N D) as U.
 assert (A:length (vals l m)=1) by (unfold vals;rewrite length_map;assumption).
 unfold running in R. destruct (vals l m) as [|a [|b t]];cbn [length] in A;try discriminate.
 rewrite finish_view in R.
 exists 32,(2*Z.to_nat a+1),h,v. split;[exact R|]. repeat split;lia.
Qed.

Theorem record97_anchor : terminal_deep (strong_target 98).
Proof.
 pose proof last_checked as C. unfold last_success in C.
 destruct (drive machine plans start_table []) as [[x m]|] eqn:D;[|discriminate].
 destruct honest_start as [l M].
 assert (S:running first_word (vals l []) (State commonA false commonV)).
 { change (live (view first_word []) commonA false commonV). rewrite start_view. exact live_start. }
 destruct (drive_ok machine honest sound_machine plans first_word final_word
   start_table [] x m l _ route_checked M (Forall_nil _) S D) as [t [b [U [A R]]]].
 apply andb_true_iff in C. exact (terminal_data _ _ _ _ U R (proj1 C)).
Qed.

Print Assumptions record97_anchor.
