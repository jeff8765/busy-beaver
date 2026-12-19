(** A simultaneous stop in the opening. After the checked joint
    step, use the ordinary focused replay for the rest of the path. *)
From UCross Require Import Tied.
From URound Require Import Validate Wide.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque Nat.iter f big pulse Nat.pow evalR Z.pow Q0 factorM.

Lemma join_all u E F G :
 history u E F -> history u F G -> history u E G.
Proof.
 intros [X A W] [Y B V].
 constructor;[eapply ext_trans;eauto|exact B|].
 intros j D. destruct (N.lt_ge_cases j (upto F)) as [L|L].
 - destruct (W j ltac:(lia)) as (k & v & S0 & T & J).
   exists k,v. rewrite (ext_eq Y j ltac:(lia)),(ext_eq Y (N.succ j) ltac:(lia)).
   split;[exact S0|]. split;[exact T|]. eapply wanted_same;[exact (ext_eq Y)|lia|exact J].
 - apply V;lia.
Qed.

Section Initial.
Variable G : long_root.
Definition test_open m qs p rest cut :=
 linked_tie qs &&
 match replay (wide_style certified_five G) first_route (wide_bank certified_five G) qs with
 | Some b=>match tie_step (wide_style certified_five G) first_route b p with
   | Some a=>good_arrival m 2583
        (follow_wide certified_five G first_route a rest cut 2583)
   | _=>false end
 | _=>false end.
Definition full_open m ps span cut :=
 match skipn span ps with
 | p::rest=>test_open m (firstn span ps) p rest cut
 | _=>false end.

Theorem full_open_ok m ps span cut :
  full_open m ps span cut=true -> first_contract m ps.
Proof.
 unfold full_open. destruct (skipn _ _) as [|p rest] eqn:L;[discriminate|].
 unfold test_open. rewrite andb_true_iff. intros [K X].
 destruct (replay _ _ _ _) as [b|] eqn:A;[|discriminate].
 destruct (tie_step _ _ _ _) as [a|] eqn:B;[|discriminate].
 destruct (follow_wide _ _ _ _ _ _ _) as [t|] eqn:C;[|discriminate].
 destruct (replay_ok _ _ _ _ _ A _ _ certified_class (wide_opening certified_five G))
   as (F & z & P & D & H).
 destruct (tie_step_ok _ _ _ _ _ _ _ certified_class H (linked_tie_ok _ _ _ D K) B)
   as (F' & y & Q & R & J).
 destruct (follow_wide_ok _ _ _ _ _ _ _ _ _ _ certified_class J C)
   as (F'' & d & V & W & T & M).
 exists F'',d. split.
 - eapply join_all;[|exact V]. apply (progress_history _ _ _ _ (prog_trans _ _ _ _ _ P Q)).
 - split.
   + rewrite <- (firstn_skipn span ps),L.
     eapply executes_cat;[exact D|]. eapply ex_cons;[exact R|exact W].
   + split;[exact M|]. exact (arrival_read _ _ _ _ _ T X).
Qed.
End Initial.
Print Assumptions full_open_ok.
