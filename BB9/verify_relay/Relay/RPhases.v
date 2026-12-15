(** Arithmetic for the first countdown. We keep the previous evaluator
    level as well as the current one. Only one parity will be used. *)
From Coq Require Import ZArith Lia.
Set Default Goal Selector "!".
Open Scope Z_scope.

Record phase := Point { px : Z; py : Z; pz : Z }.
Definition turn q := Point (px q - py q/2) (px q+1-pz q) (py q mod 2).
Definition move q a b := Point (px q+a) (py q+b) (pz q).
Definition run n := Nat.iter n turn.
Definition pulse n := 2 ^ Z.of_nat n.
Definition forecast n q := py (run n q) mod 2 = 1.

Lemma run_step : forall n q, run (S n) q = run n (turn q).
Proof.
  induction n; intros; [reflexivity|]. unfold run. rewrite !Nat.iter_succ.
  f_equal. apply IHn.
Qed.
Lemma run_add : forall i j q, run (i+j) q = run i (run j q).
Proof.
  induction i; intros j q; [reflexivity|].
  unfold run. rewrite Nat.add_succ_l,!Nat.iter_succ. f_equal. apply IHi.
Qed.
Lemma move_turn : forall q a b, turn (move q a (2*b)) = move (turn q) (a-b) a.
Proof.
  intros [x y z] a b. unfold move,turn. cbn [px py pz].
  rewrite (Z.mul_comm 2 b), Z.div_add, Z.mod_add by lia. f_equal;lia.
Qed.
Lemma pulse_step : forall n, pulse (S n) = 2*pulse n.
Proof. intro. unfold pulse. rewrite Nat2Z.inj_succ,Z.pow_succ_r;lia. Qed.
Lemma precision : forall n q a b,
    forecast n (move q (pulse (S n)*a) (pulse (S n)*b)) <-> forecast n q.
Proof.
  induction n as [|n IH];intros q a b.
  - unfold forecast. change ((py q+2*b) mod 2=1 <-> py q mod 2=1).
    rewrite Z.mul_comm,Z.mod_add by lia. reflexivity.
  - unfold forecast. rewrite !run_step.
    rewrite (pulse_step (S n)).
    replace (2*pulse (S n)*b) with (2*(pulse (S n)*b)) by ring.
    rewrite move_turn.
    replace (2*pulse (S n)*a-pulse (S n)*b) with (pulse (S n)*(2*a-b)) by ring.
    replace (2*pulse (S n)*a) with (pulse (S n)*(2*a)) by ring.
    apply IH.
Qed.
Lemma advance : forall n q e, (S n<=e)%nat ->
    forecast (S n) q -> forecast n (move (turn q) (10*pulse e) 0).
Proof.
  intros n q e E H. unfold forecast in H. rewrite run_step in H.
  replace (10*pulse e) with (pulse (S n)*(10*pulse (e-S n))).
  - replace 0 with (pulse (S n)*0) at 1 by ring. apply precision,H.
  - unfold pulse. rewrite Nat2Z.inj_sub by lia.
    replace (Z.of_nat e) with (Z.of_nat (S n)+(Z.of_nat e-Z.of_nat (S n))) at 2 by lia.
    rewrite Z.pow_add_r by lia. ring.
Qed.

(** Four rounds preserve the parity branch when the two perturbations
    are multiples of four. Their signs reverse and their sizes quarter. *)
Lemma four : forall q a b, run 4 (move q (4*a) (4*b)) = move (run 4 q) (-a) (-b).
Proof.
  intros q a b. change (turn (turn (turn (turn (move q (4*a) (4*b))))) =
    move (turn (turn (turn (turn q)))) (-a) (-b)).
  replace (4*b) with (2*(2*b)) by ring. rewrite move_turn.
  replace (4*a) with (2*(2*a)) at 2 by ring. rewrite move_turn.
  replace (4*a-2*b) with (2*(2*a-b)) by ring. rewrite move_turn.
  replace (2*(2*a-b)-2*a) with (2*(a-b)) by ring. rewrite move_turn.
  f_equal;ring.
Qed.
Lemma eight : forall q a b, run 8 (move q (16*a) (16*b)) = move (run 8 q) a b.
Proof.
  intros. replace (16*a) with (4*(4*a)) by ring.
  replace (16*b) with (4*(4*b)) by ring.
  change 8%nat with (4+4)%nat. rewrite !run_add.
  rewrite four. replace (-(4*a)) with (4*(-a)) by ring.
  replace (-(4*b)) with (4*(-b)) by ring. rewrite four,!Z.opp_involutive. reflexivity.
Qed.
Lemma span : forall q a b,
    run 24 (move q (65536*a) (65536*b)) = move (run 24 q) (16*a) (16*b).
Proof.
  intros. replace (65536*a) with (16*(16*(16*(16*a)))) by ring.
  replace (65536*b) with (16*(16*(16*(16*b)))) by ring.
  change 24%nat with (8+(8+8))%nat. rewrite !run_add,!eight. reflexivity.
Qed.
Lemma full : forall q a b,
    run 32 (move q (65536*a) (65536*b)) = move (run 32 q) a b.
Proof.
  intros. change 32%nat with (8+24)%nat. rewrite !run_add,span,eight. reflexivity.
Qed.
Lemma last_partial : forall q a b,
    forecast 27 q -> forecast 27 (move q (65536*a) (65536*b)).
Proof.
  intros q a b H. unfold forecast in *. change 27%nat with (3+24)%nat in *.
  rewrite run_add in H. rewrite run_add,span.
  exact (proj2 (precision 3 (run 24 q) a b) H).
Qed.

(** A source exponent is 8 modulo 16. Grouping its binary digits into
    blocks of 16 puts its single contribution at 10 * 2^8 = 2560. *)
Inductive digit : Z -> Prop :=
| off : digit 0
| on : digit 1
| later : forall w, digit w -> digit (65536*w).
Definition one (b:bool) : Z := if b then 1 else 0.
Lemma peel : forall a, digit a -> exists i w, a=one i+65536*w /\ digit w.
Proof.
  intros a H. destruct H as [| |w H].
  - exists false,0. split; [reflexivity|constructor].
  - exists true,0. split; [reflexivity|constructor].
  - exists false,w. split; [reflexivity|assumption].
Qed.
Lemma aligned : forall n, exists w, pulse (16*n+8)=256*w /\ digit w.
Proof.
  induction n as [|n IH].
  - exists 1. split;[reflexivity|constructor].
  - destruct IH as [w [E H]]. exists (65536*w). split;[|constructor;assumption].
    replace (16*S n+8)%nat with (16+(16*n+8))%nat by lia.
    unfold pulse. rewrite Nat2Z.inj_add,Z.pow_add_r by lia.
    change (2^Z.of_nat 16) with 65536. unfold pulse in E. rewrite E. ring.
Qed.
Definition origin (first:bool) :=
  if first then Point (-3) 0 0 else Point 0 0 1.
Definition signal first a b c :=
  move (origin first) (2560*(a+b+c)) (2560*(a+b)).
Lemma pieces : forall f a b c i j k,
    signal f (one i+65536*a) (one j+65536*b) (one k+65536*c) =
    move (signal f (one i) (one j) (one k)) (65536*(2560*(a+b+c))) (65536*(2560*(a+b))).
Proof. intros. unfold signal,move. cbn [px py pz]. f_equal;ring. Qed.
Lemma local_table : forall f i j k,
    let q:=signal f (one i) (one j) (one k) in
    run 32 q=origin false /\ forecast 27 q.
Proof. intros [] [] [] []; split; vm_compute; reflexivity. Qed.
Theorem blocks : forall n f a b c, digit a -> digit b -> digit c ->
    forecast (32*n+27) (signal f a b c).
Proof.
  induction n as [|n IH];intros f a b c A B C;
    destruct (peel _ A) as [i [u [-> U]]];
    destruct (peel _ B) as [j [v [-> V]]];
    destruct (peel _ C) as [k [w [-> W]]];
    rewrite pieces; destruct (local_table f i j k) as [S0 E].
  - apply last_partial,E.
  - replace (32*S n+27)%nat with ((32*n+27)+32)%nat by lia.
    unfold forecast. rewrite run_add,full,S0. exact (IH false u v w U V W).
Qed.
Theorem first_countdown : forall n r s w,
    forecast (32*n+27)
      (Point (10*(pulse (16*r+8)+pulse (16*s+8)+pulse (16*w+8))-3)
             (10*(pulse (16*r+8)+pulse (16*s+8))) 0).
Proof.
  intros n r s w. destruct (aligned r) as [a [-> A]].
  destruct (aligned s) as [b [-> B]]. destruct (aligned w) as [c [-> C]].
  replace (Point (10*(256*a+256*b+256*c)-3) (10*(256*a+256*b)) 0) with (signal true a b c).
  - apply blocks; assumption.
  - unfold signal,move,origin. cbn [px py pz]. f_equal;ring.
Qed.
Print Assumptions first_countdown.
