(** The cap on the terminal tape and the bound on backwards
    width loss are both for the same path from a blank input. *)
From UMeter Require Export Itinerary Clock.
From USize Require Export Tape.
From Coq Require Import List.
Import ListNotations.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque diagonal Nat.iter omega fin_fgh Nat.pow per UMeter.Itinerary.budget journey_fee.

Lemma cover_final M b n h z v x :
 100<=b -> fin_fgh 4 b<=M -> h<=b -> length v<=b -> below b v ->
 length x<=5*(b+9)*160 -> n<=2*b+29 ->
 covered M (at_failure x (preserved n h z v)).
Proof.
 intros L U H D T C N. unfold at_failure.
 rewrite pl_cat,(pl_list blank x),(pr_list blank (preserved n h z v)).
 exists (S1::S1::S0::S1::S0::S1::S0::S1::S0::S1::S1::S0::S1::S1::S0::S0::S0::S1::rev (map tb x)),
   (map tb (preserved n h z v)).
 split;[reflexivity|]. split;[reflexivity|].
 cbn [length]. rewrite length_rev,!length_map.
 pose proof (compact b n h z v N H D T).
 eapply Nat.le_trans;[|exact U].
 eapply Nat.le_trans;[|exact (pad_f 2 4 b ltac:(lia) ltac:(lia))].
 eapply Nat.le_trans;[|exact (square_budget b L)]. nia.
Qed.
Definition toll M := journey_fee M + 90*per (M+9).
Definition clock_bound M := 19+3*2^(2*(M+toll M)+7).
Theorem measure c M :
 paid M c -> 2<=remH (counters c) -> valid (vec (counters c)) ->
 way (journey_fee M) Eblank (last_state c) ->
 exists t s, run_Z u18 t s /\ t<=clock_bound M.
Proof.
 intros (b & L & U & (T & A & Q) & (HB & V) & P) H R R0.
 unfold last_state in R0.
 set (v:=vec (counters c)) in *.
 set (h:=remH (counters c)) in *.
 set (z:=flag (counters c)) in *.
 set (p:=endpowers (amounts c)) in *.
 set (n:=tailcount (amounts c)) in *.
 pose proof (Nat.le_trans _ _ _ batchMin L) as S.
 pose proof (light_power _ _ P) as XL.
 pose proof (light_tail _ _ P) as N.
 assert (S0' : way (toll M) Eblank (at_failure p (preserved n h z v))).
 { unfold DD,dword in R0. rewrite app_assoc,pl_cat in R0.
   unfold toll. eapply way_more;[|apply Nat.le_add_r].
   eapply Guard.append_free; [exact R0|].
   eapply Guard.prepend; [apply compact_bounce|].
   eapply Guard.prepend; [apply compact_back_body,(valid_ready z v R)|].
   eapply Guard.prepend; [apply compact_back_block;lia|].
   unfold last_word,at_failure,preserved.
   rewrite (app_assoc p ending),pl_cat.
   rewrite !pr_cat. rewrite <- (pr_cat (xr n) (midBits BP)).
   apply (compact_back_cat B _ _ _ _ (compact_back_rep B X X compact_back_X n) compact_back_P). }
 exact (to_time _ _ M _ S0' (cover_final _ _ _ _ _ _ _ S U HB T V XL N)).
Qed.
Theorem time_bound n s : run_Z u18 n s -> n<=clock_bound UMeter.Itinerary.budget.
Proof.
 intro H. destruct metered_run as (c & K & L & V & R).
 destruct (measure c UMeter.Itinerary.budget K L V R) as (t & b & T & U).
 rewrite (proj1 (unique_counts _ _ _ _ _ H T)). exact U.
Qed.
Print Assumptions time_bound.
