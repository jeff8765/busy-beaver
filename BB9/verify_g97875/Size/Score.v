(** The bound includes the last write and all four choices of
    final transition. It is independent of determinism shortcuts. *)
From Budget Require Export Path.
From Size Require Export Tape.
From Cross Require Export Conventions.
From Return Require Import Growth.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque diagonal Nat.iter fin_fgh Nat.pow.

Lemma light_power b ns : light b ns -> forall i, endpowers ns i<=b+9.
Proof.
 intros D i. unfold endpowers. revert i.
 induction D as [|w ns W D IH]; intros [|i]; cbn [nth];try lia.
 specialize (IH i). lia.
Qed.
Lemma population_cap b h z v x y w :
 100<=b -> h<=b -> length v<=b -> below b v ->
 length x+length y<=5*(b+9)*160 ->
 population x+population (y++preserved h z v)+last_ones w<=fin_fgh 4 b.
Proof.
 intros L A B C D.
 pose proof (compact b h z v A B C).
 pose proof (population_length x).
 pose proof (population_length (y++preserved h z v)) as R.
 rewrite length_app in R.
 assert (N:last_ones w<=3) by (destruct w;cbn [last_ones];lia).
 eapply Nat.le_trans;[|exact (pad_f 2 4 b ltac:(lia) ltac:(lia))].
 eapply Nat.le_trans;[|exact (square_budget b L)]. nia.
Qed.

Theorem score_cap c k bound :
 paid bound c -> 0<remH (counters c) -> valid (vec (counters c)) ->
 route mode208 k Eblank (last_state c) ->
 forall w, exists t s, run_Z (program w) t s /\ s<=bound.
Proof.
 intros (b & L & U & (T & A & Q) & (B & V) & P) H R R0 w.
 unfold last_state in R0.
 set (v:=vec (counters c)) in *.
 set (h:=remH (counters c)) in *.
 set (z:=flag (counters c)) in *.
 set (p:=endpowers (amounts c)) in *.
 destruct (short_core b p (light_power _ _ P)) as (x & y & X & Y).
 assert (S0' : route mode208 k Eblank
          (test S1 (pl blank x) (pr (y++preserved h z v) blank))).
 { unfold DD,dword in R0. rewrite app_assoc,pl_cat in R0.
   eapply rt_post; [exact R0|].
   eapply evstep_trans; [apply bounce|].
   eapply evstep_trans; [apply back_body,(valid_ready z v R)|].
   eapply evstep_trans; [apply back_block,H|].
   unfold preserved. rewrite !pr_cat. apply Y. }
 destruct (before_all _ _ _ S0') as [n J].
 exists (total w n k),(population x+population (y++preserved h z v)+last_ones w).
 split.
 - apply last_steps,J.
 - eapply Nat.le_trans;[|exact U].
   exact (population_cap _ _ _ _ _ _ _ (Nat.le_trans _ _ _ batchMin L) B T V X).
Qed.

Theorem W208_score_upper w n s : run_Z (program w) n s -> s<=sixfold 450.
Proof.
 intro H. destruct budget_w208 as (c & k & P & L & G & R).
 destruct (score_cap _ _ _ P L G R w) as (t & u & M & U).
 rewrite (proj2 (unique_counts _ _ _ _ _ H M)). exact U.
Qed.
Print Assumptions W208_score_upper.
