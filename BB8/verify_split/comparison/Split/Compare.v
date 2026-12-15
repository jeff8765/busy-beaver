(** Compare the two literal eight-state machines on blank tape.
    The time counts the final 1RZ. Both tables retain the scanned one. *)
From Split Require Export UResult.
From G12 Require UResult.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Local Opaque omega Nat.iter.

Lemma cutoffs : F_omega_plus_one 98 < F_omega_plus_one 172.
Proof.
  unfold F_omega_plus_one.
  pose proof (it_mono omega omega_steep 98 172 172 ltac:(lia) ltac:(lia)).
  pose proof (it_base omega omega_steep omega_mono 98 98 172 ltac:(lia) ltac:(lia)). lia.
Qed.
Lemma shared_scale : forall n, G12.GEight.F_omega_plus_one n=F_omega_plus_one n.
Proof. intro n. reflexivity. Qed.
Local Opaque F_omega_plus_one G12.GEight.F_omega_plus_one.

Theorem compare_direct :
  exists t s u v,
    run_Z G12.GNorm.champion t s /\ run_Z Split.GNorm.champion u v /\
    F_omega_plus_one 97<s /\ s<t /\ t<F_omega_plus_one 98 /\
    F_omega_plus_one 98<F_omega_plus_one 172 /\
    F_omega_plus_one 172<v /\ v<u /\ u<F_omega_plus_one 173 /\ t<v.
Proof.
  destruct G12.UResult.exact_eight as [t [s [D [L [_ [P [_ [T _]]]]]]]].
  destruct exact_split as [u [v [R [W [_ [Y [_ [Z0 _]]]]]]]].
  rewrite shared_scale in L,T.
  exists t,s,u,v. split;[exact D|]. split;[exact R|].
  pose proof cutoffs. repeat split;lia.
Qed.
From Coq Require Import String.
Local Open Scope string_scope.
Print G12.GNorm.champion.
Print Split.GNorm.champion.
Check compare_direct.
Print Assumptions compare_direct.
