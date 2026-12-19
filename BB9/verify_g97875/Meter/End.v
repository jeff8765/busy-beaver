(** The cap on the terminal tape and the bound on backwards
    width loss are both for the same path from a blank input. *)
From Meter Require Export Itinerary Clock.
From Size Require Export Score.
From Coq Require Import List.
Import ListNotations.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque diagonal Nat.iter omega fin_fgh Nat.pow per Meter.Itinerary.budget journey_fee.
Lemma exit_cost M b v :
 b<=M -> (forall i, v i<=b+9) ->
 exists x y, length x+length y<=5*(b+9)*160 /\
    forall out, way (90*per (M+9)) (pl blank (last_word v) <{{B}} out)
                (test S1 (pl blank x) (pr y out)).
Proof.
  intros L G. destruct short_walk as (l & r & H & T).
  destruct (right_length b v r G) as (w & V & J).
  exists (render v (rev l)),w. split.
  - pose proof (render_length b v (rev l) G). rewrite length_rev in *. nia.
  - intro out.
  assert (Z:within (M+9) v) by (intro i;specialize (G i);lia).
  pose proof (walk_price _ _ v out _ _ Z H) as U.
  unfold last_start in U. cbn [readCursor tq] in U.
  rewrite (left_render v (rev' final_tokens)) in U. unfold rev' in U.
  rewrite <- rev_alt,rev_involutive in U.
  cbn [leftStack expand pl tb] in U. rewrite (left_render v l),J in U.
  exact U.
Qed.


Lemma cover_final M b h z v x y :
 100<=b -> fin_fgh 4 b<=M -> h<=b -> length v<=b -> below b v ->
 length x+length y<=5*(b+9)*160 ->
 covered M (test S1 (pl blank x) (pr (y++preserved h z v) blank)).
Proof.
 intros L U H D T C.
 unfold test. rewrite pl_list,pr_list.
 exists (S0::S1::rev (map tb x)),(map tb (y++preserved h z v)).
 split;[reflexivity|]. split;[reflexivity|].
 cbn [length]. rewrite length_rev,!length_map,length_app.
 pose proof (compact b h z v H D T).
 eapply Nat.le_trans;[|exact U].
 eapply Nat.le_trans;[|exact (pad_f 2 4 b ltac:(lia) ltac:(lia))].
 eapply Nat.le_trans;[|exact (square_budget b L)]. nia.
Qed.
Definition toll M := journey_fee M + 90*per (M+9).
Definition clock_bound M := 17+11*2^(2*(M+toll M)+7).
Theorem measure c M :
 paid M c -> 0<remH (counters c) -> valid (vec (counters c)) ->
 way (journey_fee M) Eblank (last_state c) ->
 forall w, exists t s, run_Z (program w) t s /\ t<=clock_bound M.
Proof.
 intros (b & L & U & (T & A & Q) & (B & V) & P) H R R0 w.
 unfold last_state in R0.
 set (v:=vec (counters c)) in *.
 set (h:=remH (counters c)) in *.
 set (z:=flag (counters c)) in *.
 set (p:=endpowers (amounts c)) in *.
 pose proof (Nat.le_trans _ _ _ batchMin L) as S.
 pose proof (Nat.le_trans _ _ _ (grow_f 4 b ltac:(lia)) U) as J.
 destruct (exit_cost M b p J (light_power _ _ P)) as (x & y & X & Y).
 assert (S0' : way (toll M) Eblank
          (test S1 (pl blank x) (pr (y++preserved h z v) blank))).
 { unfold DD,dword in R0. rewrite app_assoc,pl_cat in R0.
   unfold toll. eapply join; [exact R0|].
   eapply Guard.prepend; [apply compact_bounce|].
   eapply Guard.prepend; [apply compact_back_body,(valid_ready z v R)|].
   eapply Guard.prepend; [apply compact_back_block,H|].
   unfold preserved. rewrite !pr_cat. apply Y. }
 exact (to_time w _ _ M _ S0' (cover_final _ _ _ _ _ _ _ S U B T V X)).
Qed.
Theorem time_bound w n s : run_Z (program w) n s -> n<=clock_bound Meter.Itinerary.budget.
Proof.
 intro H. destruct metered_w208 as (c & K & L & V & R).
 destruct (measure c Meter.Itinerary.budget K L V R w) as (t & b & T & U).
 rewrite (proj1 (unique_counts _ _ _ _ _ H T)). exact U.
Qed.
Print Assumptions time_bound.
