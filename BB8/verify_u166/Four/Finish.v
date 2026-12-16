(** The explicit premise middle is discharged by the finite checks and
    the written induction. There are no admitted lemmas. *)
From Four Require Import Growth4 Terminal.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque Nat.iter diagonal.

Definition middle : Prop :=
 exists (n m k l:nat) (a b c d:nat->nat) (u p h:nat) (v:list nat),
    witness 272 41 117 n a /\
    161<a n /\ restart 40 70 (a n) m b /\
    161<b m /\ restart 40 110 (b m) k c /\
    161<c k /\ restart 82 322 (c k) l d /\
    d l<h /\ valid v /\
    named checkpoint211 -[parse table211]->> u /
      named (DD (pl blank (exit211 p)) h true v).

Theorem conditional_211 :
  middle -> exists T S, run_Z table211 T S /\ D5 < S < T.
Proof.
 intros (n & m & k & l & a & b & c & d & u & p & h & v &
   W & A0 & R1 & B0 & R2 & C0 & R3 & H0 & V & Path).
 destruct from_blank as [s First].
 pose proof (four_stages n a m b k c l d W A0 R1 B0 R2 C0 R3) as Size.
 destruct (terminal211 (s+u) p h v ltac:(lia) V
   (multistep_trans _ _ _ _ _ _ First Path)) as (T & Score & Z & L & U).
 exists T,Score. split;[exact Z|]. split;[|exact U].
 exact (Nat.le_lt_trans _ _ _ Size (Nat.lt_trans _ _ _ H0 L)).
Qed.

Print table211.
Check conditional_211.
Print Assumptions conditional_211.

(** In W205 each H0 costs exactly two more steps. The final tape is unchanged. *)
From Coq Require Import String.
Local Notation tick := G12.GEndpoint.tick.
Local Notation active := G12.GEndpoint.active.
Local Notation cfg := G12.GEndpoint.extended_config.
Definition table205 :=
  "1RB1RG_1RC0LB_1LD1LB_1RE0LC_0RH0RF_0RG1RD_1RA1RF_0LF1RZ"%string.

Definition enteredH (c:cfg) :=
  match c with
  | Some (Some stH,(l,_,_)) => exists u, l=S0 >> u
  | _ => True
  end.
Definition visits (c:cfg) :=
  match c with
  | Some (Some stH,(_,S0,_)) => 1
  | _ => 0
  end.
Fixpoint countH (n:nat) (c:cfg) :=
  match n with
  | 0 => 0
  | S m => visits c + countH m (tick table211 c)
  end.

Lemma entered_step c : enteredH (tick table211 c).
Proof.
 destruct c as [[[q|] [[l b] r]]|]; try exact I.
 destruct q,b; try exact I. exists l. reflexivity.
Qed.

Lemma detour_step c : enteredH c ->
 Nat.iter (1+2*visits c) (tick table205) c=tick table211 c.
Proof.
 destruct c as [[[q|] [[l b] r]]|]; intro H; try reflexivity.
 destruct q,b; try reflexivity.
 destruct H as [u ->]. reflexivity.
Qed.

Lemma detour n c : enteredH c ->
 Nat.iter (n+2*countH n c) (tick table205) c=Nat.iter n (tick table211) c.
Proof.
 revert c. induction n as [|n I];intros c H;[reflexivity|].
 rewrite Nat.iter_succ_r. cbn [countH].
 replace (S n+2*(visits c+countH n (tick table211 c))) with
   ((n+2*countH n (tick table211 c))+(1+2*visits c)) by lia.
 rewrite Nat.iter_add,detour_step by exact H. apply I,entered_step.
Qed.

Theorem detour_score n s : run_Z table211 n s ->
  run_Z table205 (n+2*countH n (active c0)) s.
Proof.
 intros (t & P & Q0). exists t. split;[|exact Q0].
 rewrite detour by exact I. exact P.
Qed.

Theorem conditional_pair : middle -> exists T S,
 run_Z table211 T S /\ run_Z table205 (T+2*countH T (active c0)) S /\
 D5 < S < T.
Proof.
 intro H. destruct (conditional_211 H) as (T & S & R & U).
 exists T,S. split; [exact R|]. split; [exact (detour_score T S R)|exact U].
Qed.

Print table205.
Check conditional_pair.
Print Assumptions conditional_pair.
