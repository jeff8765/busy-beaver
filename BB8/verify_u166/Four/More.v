(** U166 is W205 with E as the start state. *)
From Four Require Import Finish Terminal Growth4.
From Coq Require Import String.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Notation tick := G12.GEndpoint.tick.
Local Notation active := G12.GEndpoint.active.
Local Notation cfg := G12.GEndpoint.extended_config.

Definition u166 :=
  "0RB0RC_0LC1RZ_0RD1RH_1RE1RC_1RF1RD_1RG0LF_1LH1LF_1RA0LG"%string.
Definition translate (q:Q) :=
  match q with
  | E=>A | stH=>B | F=>C | G=>D | A=>E | B=>F | C=>G | D=>stH
  end.
Definition rename_cfg (c:cfg) :=
  match c with
  | Some (Some q,t) => Some (Some (translate q),t)
  | _ => c
  end.

Lemma renamed_step c :
  tick u166 (rename_cfg c) = rename_cfg (tick table205 c).
Proof.
 destruct c as [[[q|] [[l b] r]]|];try reflexivity.
 destruct q,b;reflexivity.
Qed.

Lemma renamed_run n c :
 Nat.iter n (tick u166) (rename_cfg c) =
 rename_cfg (Nat.iter n (tick table205) c).
Proof.
 induction n as [|n I];[reflexivity|].
 rewrite !Nat.iter_succ,I. apply renamed_step.
Qed.

Lemma join166 :
 Nat.iter 8 (tick u166) (active c0) =
 rename_cfg (Nat.iter 6 (tick table205) (active c0)).
Proof.
 change (Some (Some G, (S1 >> (S0 >> const S0), S1, S0 >> (S1 >> const S0))) =
         Some (Some G, (S1 >> const S0, S1, S0 >> (S1 >> const S0)))).
 rewrite <- const_unfold. reflexivity.
Qed.

Theorem extra_two n s : run_Z table205 n s -> run_Z u166 (n+2) s.
Proof.
 intros (t & Path & Ones). exists t. split; [|exact Ones].
 destruct n as [|[|[|[|[|[|n]]]]]];try discriminate Path.
 replace (S (S (S (S (S (S n)))))) with (n+6) in Path by lia.
 replace (S (S (S (S (S (S n)))))+2) with (n+8) by lia.
 rewrite Nat.iter_add in Path.
 rewrite Nat.iter_add,join166,renamed_run,Path. reflexivity.
Qed.

Theorem conditional_166 : middle -> exists n s,
 run_Z table205 n s /\ run_Z u166 (n+2) s /\ D5<s<n.
Proof.
 intro M. destruct (conditional_pair M) as (t & s & _ & P & W).
 eexists. exists s. split;[exact P|].
 split;[apply extra_two;exact P|lia].
Qed.

(** In these names the unique stop is B1. *)
Theorem u166_slots :
 String.length u166=55 /\
 (forall q b, slot u166 q b <> None) /\
 (forall q b, parse u166 (q,b)=None -> q=B /\ b=S1) /\
 slot u166 B S1=Some (S1,R,None).
Proof.
 split;[reflexivity|]. split;[intros [] [];discriminate|].
 split;[intros [] [] H;try discriminate;split;reflexivity|reflexivity].
Qed.

(** The blank run actually uses all eight states before the join. *)
Theorem visits_all : forall q : Q, exists n t, n < 8 /\
 Nat.iter n (tick u166) (active c0) = Some (Some q,t).
Proof.
 intros []; [exists 0|exists 1|exists 2|exists 3|exists 4|exists 5|exists 6|exists 7];
   eexists; split; first [lia | reflexivity].
Qed.

(** Statement about actual terminal tapes. The result includes all runs
    from blank, without using middle or any growth assumption. *)
Theorem same_tape n t :
 Nat.iter n (tick u166) (active c0) = Some (None,t) <->
 exists m, n=m+2 /\ Nat.iter m (tick table205) (active c0) = Some (None,t).
Proof.
 split.
 - intro P. destruct n as [|[|[|[|[|[|[|[|n]]]]]]]];try discriminate P.
   exists (n+6). split; [lia|].
   replace (S (S (S (S (S (S (S (S n)))))))) with (n+8) in P by lia.
   rewrite Nat.iter_add,join166,renamed_run,<-Nat.iter_add in P.
   destruct (Nat.iter (n+6) (tick table205) (active c0))
     as [[[q|] u]|];try discriminate P. exact P.
 - intros (m & -> & P).
   destruct m as [|[|[|[|[|[|m]]]]]];try discriminate P.
   replace (S (S (S (S (S (S m)))))) with (m+6) in P by lia.
   replace (S (S (S (S (S (S m)))))+2) with (m+8) by lia.
   rewrite Nat.iter_add in P.
   rewrite Nat.iter_add,join166,renamed_run,P. reflexivity.
Qed.

Theorem exact_transfer n s :
 run_Z u166 n s <-> exists m, n=m+2 /\ run_Z table205 m s.
Proof.
 split.
 - intros (t & P & W). apply same_tape in P.
   destruct P as (m & -> & P). exists m. split;[reflexivity|].
   exists t. split;assumption.
 - intros (m & -> & R). exact (extra_two _ _ R).
Qed.

(** The explicit bound with the two intermediate times and common score. *)
Theorem four_stage_u166 : middle ->
 exists t s, let m := t + 2 * countH t (active c0) in
   run_Z table211 t s /\ run_Z table205 m s /\ run_Z u166 (m+2) s /\
   diagonal (diagonal (diagonal (diagonal (diagonal 273)))) < s /\
   s < t /\ t <= m /\ m < m+2.
Proof.
 intro M. destruct (conditional_pair M) as (t & s & T & P & V & W).
 exists t,s. split;[exact T|]. split;[exact P|].
 split;[exact (extra_two _ _ P)|].
 split;[exact V|]. split;[exact W|]. split;lia.
Qed.
