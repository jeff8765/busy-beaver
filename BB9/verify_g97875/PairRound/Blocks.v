(** Resetting scripts. Each group increments the level by some
    number of free pairs and then performs the same four actions.
    The surviving height always comes from the penultimate group. *)
From PairRound Require Export Ledger.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque Nat.iter f big pulse Nat.pow evalR.

Fixpoint advance n :=
 match n with 0=>[] | S k=>ov 2::ov 2::advance k end.
Definition unit := [ov 1;oz;op1 1;op1 0].
Definition group n := advance n++unit.
Fixpoint group_list (ns:list nat) :=
 match ns with []=>[] | n::t=>group n++group_list t end.
Definition body ns i j k :=
  group_list ns ++ group i ++ group j ++ advance k.

Lemma select_head x d j c b v : kept x d (stored j c) b v ->
 exists u, source x j u /\ raw j u=hd 4 v+2*j+c /\ kept (raw j u) d unseen b v.
Proof.
  intros (L & V & p & y & (u & R & E & H) & G & C).
  exists u. split;[exact R|]. split;[lia|]. split;[pose proof (src_lt _ _ _ R);lia|].
  split;[exact V|]. exists p,y. split;[exact E|auto].
Qed.
Lemma discard_head x d a b h v : kept x (S d) a b (h::v) ->
 kept x d b unseen v /\ good 4 (h-2).
Proof.
  intros (L & V & p & y & A & B & D & C).
  destruct D as [_ [K _]]. cbn [hd] in K.
  split.
  - eapply kept_lower with p; [|exact L|exact (entry_mono _ _ _ _ A)].
    split;[pose proof (entry_mono _ _ _ _ A);lia|].
    split;[apply valid_pop with h;[exact V|exact (room_len _ _ _ C)]|].
    exists y,y. split;[exact B|]. split;[reflexivity|exact C].
  - pose proof (proj1 V) as T. destruct (good_m2 _ _ T) as [E F].
    split;[exact E|pose proof base_lb;lia].
Qed.
Lemma odd_back h : good 4 h -> Nat.odd (h-1)=true.
Proof.
  intros [H T]. apply Nat.even_spec in H. destruct H as [n H].
  apply Nat.odd_spec. exists (n-1). lia.
Qed.
Lemma advance_run n x d a b v h l :
  kept x d a b v -> length v=l+1 -> good 4 h ->
  exists w, kept x d a b w /\ length w=l+n+1 /\ hd 4 w=hd 4 v /\
    follows (advance n) (State h false v) (State h false w).
Proof.
  revert v l. induction n as [|n I];intros v l H L G.
  - exists v. rewrite Nat.add_0_r. split;[exact H|]. split;[exact L|]. split;[reflexivity|constructor].
  - destruct (I _ (l+1) (kept_pad _ _ _ _ _ H) ltac:(rewrite length_app;cbn [length];lia) G)
        as (w & T & Y & D & F).
    exists w. split;[exact T|]. split;[lia|]. split.
    + destruct v;[cbn in L;lia|exact D].
    + destruct G as [E R]. eapply fol_cons;[apply ps_even;[lia|exact E]|].
      replace (h-2+2) with h by lia.
      eapply fol_cons;[apply ps_even;[lia|exact E]|].
      replace (h-2+2) with h by lia. exact F.
Qed.
Lemma unit_run x d a b v h l :
 kept x (S d) a b v -> length v=l+1 -> good 4 h -> 5<=l ->
 exists w, kept x 2 (stored l 6) (stored l 4) w /\ length w=l+1 /\
  good 4 (hd 4 v-2) /\
  follows unit (State h false v) (State (hd 4 v-2) false w).
Proof.
  intros H L G J. destruct v as [|r v];[cbn in L;lia|].
  cbn [length] in L. assert (E:length v=l) by lia. subst l.
  destruct (discard_head _ _ _ _ _ _ H) as [D A].
  pose proof (odd_back _ G) as O.
  set (z:=Nat.iter (h-1+1) (f (length v)) (v++[4])).
  assert (K:kept x 2 (stored (length v) 6) (stored (length v) 4) z).
  { unfold z. apply kept_many with d b unseen; [apply kept_pad,D|exact J|destruct G;lia]. }
  assert (M:length z=length v+1).
  { unfold z. rewrite Nat.add_1_r,Nat.iter_succ. apply f_length. }
  assert (N:Nat.odd (r-1)=true).
  { destruct (proj1 (proj2 H)) as [U L0].
    pose proof (proj2 A). apply odd_back. split;[exact (proj1 U)|lia]. }
  exists (f (length v) (f (length v) z)).
  split;[exact (kept_call _ _ _ _ _ _ (kept_call _ _ _ _ _ _ K J) J)|].
  split;[apply f_length|]. split;[exact A|].
  destruct G as [E T]. cbn [hd]. unfold unit.
  eapply fol_cons;[apply ps_even;[lia|exact E]|].
  replace (h-2+1) with (h-1) by lia.
  eapply fol_cons;[apply ps_zero,O|]. fold z.
  eapply fol_cons;[apply ps_pos,N|].
  assert (R:vlevel false z=length v) by (unfold vlevel;lia).
  rewrite R. pose proof (proj2 A).
  replace (r-1-1+1) with (r-1) by lia.
  eapply fol_cons;[apply ps_pos,N|].
  unfold vlevel. rewrite f_length. replace (length v+1-1) with (length v) by lia.
  replace (r-1-1+0) with (r-2) by lia. constructor.
Qed.
Lemma group_run n x d a b v h l :
 kept x (S d) a b v -> length v=l+1 -> good 4 h -> 5<=l ->
 exists w, kept x 2 (stored (l+n) 6) (stored (l+n) 4) w /\ length w=l+n+1 /\
   good 4 (hd 4 v-2) /\
   follows (group n) (State h false v) (State (hd 4 v-2) false w).
Proof.
  intros H L G J. destruct (advance_run n _ _ _ _ _ _ _ H L G) as (u & K & M & E & S).
  destruct (unit_run _ _ _ _ _ _ _ K M G ltac:(lia)) as (w & Q & R & Y & T).
  rewrite E in Y,T. exists w. split;[exact Q|]. split;[exact R|].
  split;[exact Y|exact (follows_cat _ _ _ _ _ S T)].
Qed.
