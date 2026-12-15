(** The two machines use the same literal semantics, including
    their final 1RZ. The lower bound separates the two runs. *)
From Relay Require RResult.
From Meter Require Export BCeiling.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque omega Nat.iter diagonal.

Theorem compare_relay :
    exists t s t' s',
      G12.GEndpoint.run_Z Bank.GNorm.champion t s /\
      G12.GEndpoint.run_Z Relay.GNorm.champion t' s' /\
      s<t /\ t<diagonal (diagonal 36) /\ diagonal (diagonal 36)<s' /\
      s'<t' /\ t<s'.
Proof.
  destruct bank_time as [t [s [R H]]].
  destruct Bank.BFinish.bank_result as [n [u [U [_ [K J]]]]].
  destruct (J _ _ R) as [-> ->].
  destruct Relay.RResult.relay_result as [m [v [V [L [D _]]]]].
  exists n,u,m,v. split;[exact R|]. split;[exact V|]. lia.
Qed.
Print Assumptions compare_relay.
