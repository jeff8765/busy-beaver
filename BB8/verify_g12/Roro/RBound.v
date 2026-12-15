(** The printed table, including its final write. *)
From Roro Require Export RRuns.
From G12 Require GEndpoint GNorm GTimes.
From GCert Require Fgh.
From BB8 Require Import KOnes.
From Coq Require Import String.
Import ListNotations.
Set Default Goal Selector "!".
Local Open Scope nat_scope.

Definition december :=
  "1RB1LA_1RF0RG_0RD1RH_0LE0LD_0LA1LE_1RC1RF_0LD0RF_1RZ0LE"%string.
Lemma literal_table : forall p, GNorm.parse december p=tm p.
Proof. intros [[] []];reflexivity. Qed.
Lemma convert : forall n c d, multistep tm n c d ->
    multistep (GNorm.parse december) n c d.
Proof.
  intros n c d H. induction H as [|n c d e S0' Q IH];[constructor|].
  econstructor;[|exact IH]. destruct S0'; [apply step_left|apply step_right];rewrite literal_table;assumption.
Qed.
Local Transparent f f_omega f_omega1 iter Fgh.fin_fgh.
Lemma same_iter : forall (a b:nat->nat), (forall x, a x=b x) ->
    forall n x, iter n a x=Nat.iter n b x.
Proof.
  intros a b E n. induction n; intro x; [reflexivity|].
  change (a (iter n a x)=b (Nat.iter n b x)). rewrite E,IHn. reflexivity.
Qed.
Lemma same_fgh : forall k x, f k x=Fgh.fin_fgh k x.
Proof.
  induction k; intro x.
  - reflexivity.
  - rewrite f_S,Fgh.f_iter. exact (same_iter _ _ IHk x x).
Qed.
Lemma same_cap : forall x n, cap x n=Nat.iter n Fgh.omega x.
Proof.
  intros. exact (same_iter f_omega Fgh.omega (fun t=>same_fgh t t) n x).
Qed.
Local Opaque f f_omega iter cap Fgh.omega Nat.iter.
Lemma endpoint : forall a d r n, multistep tm n c0 (fst (stop_node a d r)) ->
   exists w, GEndpoint.run_Z december (S n) w /\ w<=S n.
Proof.
  intros a d r n T. pose proof (GEndpoint.steps_tick _ _ _ _ (convert _ _ _ T)) as P.
  assert (I:ones c0 0) by (exists A,(@nil Sym),(@nil Sym),S0;split;reflexivity).
  destruct (GTimes.steps_ones _ _ _ _ _ T I) as [v [V L]].
  set (left:=[S1]^^(5+4*(3*a+4)+2) *> const S0).
  set (right:=S0 >> [S1]^^d *> rb r (const S0)).
  assert (W:fst (stop_node a d r) -[fun _=>Some (S1,R,A)]->
       (A,move_right (left,S1,right))).
  { apply step_right. reflexivity. }
  destruct (GTimes.step_ones _ _ _ _ W V) as [w [E B0]].
  exists w. split;[|lia]. exists (move_right (left,S1,right)). split;[|exact E].
  change (GEndpoint.tick december (Nat.iter n (GEndpoint.tick december) (GEndpoint.active c0))=Some (None,move_right (left,S1,right))).
  rewrite P. reflexivity.
Qed.
Theorem december_run : exists t s, GEndpoint.run_Z december t s /\
     s<=t /\ t<=Nat.iter 45 Fgh.omega 97.
Proof.
  destruct timed as (a & d & r & n & T & L).
  destruct (endpoint a d r n T) as (s & R & S0').
  exists (S n),s. rewrite <- same_cap. split;[exact R|lia].
Qed.
Print december.
Check december_run.
Print Assumptions december_run.
