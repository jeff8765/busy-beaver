(** Pay for an arbitrary batch of equal-level calls by one omega.
    Store an upper bound on the largest entry, length and live height. *)
From Ceiling Require Export Pairs.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque f big evalR omega Nat.iter fin_fgh Nat.pow.

Lemma times16 x : 100<=x -> 16*x<=omega x.
Proof.
  intros X. change (16*x<=fin_fgh x x). apply many_times;lia.
Qed.

Lemma iter_f_cap d n x v :
   100<=x -> 1<=d -> d+3<=x -> n<=x+5 -> below x v ->
   below (omega x) (Nat.iter n (f d) v).
Proof.
  intros X D L N V.
  eapply below_cut;[|exact (below_iter d (bound_all d D) n v x X V)].
  eapply Nat.le_trans with
    (m:=fin_fgh (S (S d)) (fin_fgh (S (S d)) x)).
  - pose proof (many_times (S (S d)) x ltac:(lia) ltac:(lia)) as I.
    rewrite f_iter at 1.
    change (Nat.iter (2*n) (fin_fgh (S d)) x <=
        Nat.iter (fin_fgh (S (S d)) x) (fin_fgh (S d))
          (Nat.iter x (fin_fgh (S d)) x)).
    rewrite <-itplus. apply many_steps;lia.
  - eapply Nat.le_trans with (m:=fin_fgh (S (S (S d))) x).
    + rewrite (f_iter (S (S d)) x).
      pose proof (it_mono _ (steep_f (S (S d))) 2 x x ltac:(lia) ltac:(lia)) as H.
      change (fin_fgh (S (S d)) (fin_fgh (S (S d)) x) + (x-2) <=
         Nat.iter x (fin_fgh (S (S d))) x) in H. lia.
    + change (fin_fgh (S (S (S d))) x <= fin_fgh x x). apply f_index;lia.
Qed.

Definition cap x v := 100<=x /\ length v+8<=x /\ below x v.
Definition pocket x h v := h<=x /\ cap x v.

Lemma cap_tl x v : cap x v -> cap x (tl v).
Proof.
  intros (X & D & V). split; [exact X|]. split.
  - destruct v;cbn [tl length] in *;lia.
  - apply below_tl,V.
Qed.
Lemma hd0_le x v : below x v -> hd 0 v <= x.
Proof. intros V. destruct v;[apply Nat.le_0_l|inversion V;assumption]. Qed.
Lemma cap_head x v : cap x v -> hd 0 v<=x.
Proof. intros (_ & _ & V). apply hd0_le,V. Qed.

Lemma cap_pad x v : 100<=x -> below x v -> below x (v++[4]).
Proof.
  intros X V. apply Forall_app. split; [exact V|]. constructor;[lia|constructor].
Qed.

Lemma cap_run x h d n v :
   h<=x -> d=length v -> 1<=d -> 1<=n<=x+5 -> cap x v ->
   h<=x /\ cap (omega x) (Nat.iter n (f d) (v++[4])).
Proof.
  intros H E D N (X & L & V). split; [exact H|]. pose proof (times16 x X).
  split; [lia|]. split.
  - destruct n as [|n];[lia|]. rewrite its,f_length. lia.
  - apply iter_f_cap;[lia|lia|lia|lia|apply cap_pad;assumption].
Qed.

Lemma cap_finish x h u :
   100<=x -> h<=x -> length u<=x -> below (omega x) u ->
   cap (omega x) (u++repeat 4 (h/4)).
Proof.
  intros X H U V. pose proof (times16 x X).
  split;[lia|]. split.
  - rewrite length_app,repeat_length.
    pose proof (Nat.div_mod h 4 ltac:(lia)).
    pose proof (Nat.mod_upper_bound h 4 ltac:(lia)). lia.
  - apply Forall_app. split;[exact V|]. unfold below.
    apply Forall_forall. intros k E. apply repeat_spec in E. lia.
Qed.
