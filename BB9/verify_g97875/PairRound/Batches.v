(** Any number of resetting groups in each copy. The first few
    descriptors are discarded until the desired pair becomes visible. *)
From PairRound Require Export Blocks Plain.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque Nat.iter f big pulse Nat.pow evalR.

Lemma groups_run ns x d a b v h l :
 kept x (S d) a b v -> length v=l+1 -> good 4 h -> 5<=l ->
 exists w h' e r s, kept x (S e) r s w /\ length w=l+list_sum ns+1 /\
   good 4 h' /\ follows (group_list ns) (State h false v) (State h' false w).
Proof.
  revert d a b v h l. induction ns as [|n ns I];intros d a b v h l H L G J.
  - exists v,h,d,a,b. cbn [list_sum]. rewrite Nat.add_0_r.
    split;[exact H|]. split;[exact L|]. split;[exact G|constructor].
  - destruct (group_run n _ _ _ _ _ _ _ H L G J) as (u & K & M & A & U).
    destruct (I _ _ _ _ _ _ K M A ltac:(lia)) as (w & h' & e & r & s & F & D & B & T).
    exists w,h',e,r,s. split;[exact F|]. split;[change (length w=l+(n+list_sum ns)+1);lia|].
    split;[exact B|exact (follows_cat _ _ _ _ _ U T)].
Qed.

Definition shot j ns i := j+list_sum ns+i.
Definition drift ns i k c := list_sum ns+i+k+c.
Lemma once_body ns i k c x d a b v h l :
 kept x (S d) a b v -> length v=l+1 -> good 4 h -> 5<=l ->
 let j:=shot l ns i in
 exists w h' u,
  source x j u /\ raw j u=h'+2*j+8 /\
  kept (raw j u) 2 (stored (j+k) 6) (stored (j+k) 4) w /\
  length w=l+drift ns i k c+1 /\ good 4 h' /\
  follows (body ns i k c) (State h false v) (State h' false w).
Proof.
  intros H L G J. cbn zeta.
  destruct (groups_run ns _ _ _ _ _ _ _ H L G J)
      as (w & h' & e & r & s & F & D & B & T).
  destruct (group_run i _ _ _ _ _ _ _ F D B ltac:(lia)) as (p & P0 & D1 & B1 & T1).
  destruct (select_head _ _ _ _ _ _ P0) as (u & S0 & R & K).
  destruct (group_run k _ _ _ _ _ _ _ K D1 B1 ltac:(lia)) as (y & Y & D2 & B2 & T2).
  destruct (advance_run c _ _ _ _ _ _ _ Y D2 B2) as (z & Z0 & D3 & B3 & T3).
  exists z,(hd 4 p-2),u. unfold shot,drift.
  split;[exact S0|]. split;[pose proof (proj2 B2);lia|].
  split;[exact Z0|]. split;[lia|]. split;[exact B2|].
  unfold body. eapply follows_cat;[exact T|]. eapply follows_cat;[exact T1|].
  eapply follows_cat;[exact T2|exact T3].
Qed.
Definition penultimate ns i k c l q := shot (l+(q-1)*drift ns i k c) ns i.

Lemma run_batch ns i k c q x d a b v h l :
 1<=q -> kept x (S d) a b v -> length v=l+1 -> good 4 h -> 5<=l ->
 let j:=penultimate ns i k c l q in
 exists w h' u,
  source x j u /\ raw j u=h'+2*j+8 /\
  kept (raw j u) 2 (stored (j+k) 6) (stored (j+k) 4) w /\
  length w=l+q*drift ns i k c+1 /\ good 4 h' /\
  times (follows (body ns i k c)) q (State h false v) (State h' false w).
Proof.
  revert x d a b v h l. induction q as [|q I];intros x d a b v h l Q H L G J; [lia|].
  destruct (once_body ns i k c _ _ _ _ _ _ _ H L G J) as
      (z & g & p & S0 & U & K & D & R & T).
  destruct q as [|q].
  - cbn zeta. unfold penultimate. replace (1-1) with 0 by lia.
    rewrite Nat.mul_0_l,Nat.add_0_r,Nat.mul_1_l.
    exists z,g,p. split;[exact S0|]. split;[exact U|].
    split;[exact K|]. split;[exact D|]. split;[exact R|].
    eapply ti_cons;[exact T|constructor].
  - destruct (I _ _ _ _ _ _ _ ltac:(lia) K D R ltac:(lia))
      as (w & h' & u & E & F & A & B & C & V).
    cbn zeta. unfold penultimate in *.
    replace (l+(S (S q)-1)*drift ns i k c) with
      (l+drift ns i k c+(S q-1)*drift ns i k c)
        by (cbn [Nat.sub Nat.mul];lia).
    exists w,h',u.
    split;[exact (earlier _ _ _ _ (Nat.lt_le_incl _ _ (src_lt _ _ _ S0)) E)|].
    split;[exact F|]. split;[exact A|]. split;[rewrite Nat.mul_succ_l;lia|].
    split;[exact C|]. eapply ti_cons;eassumption.
Qed.
Print Assumptions run_batch.
