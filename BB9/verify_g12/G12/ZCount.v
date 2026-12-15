(** No configuration can repeat before a halt. *)
From G12 Require Export ZGuard.
From Coq Require Import ArithRing.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
(** A finite list containing every covered configuration. *)
Fixpoint words (w:nat) : list (list Sym) :=
  match w with
  | O => [[]]
  | S k => []::(map (cons S0) (words k) ++ map (cons S1) (words k))
  end.
Lemma many_words : forall w, length (words w)+1=2^(S w).
Proof.
  induction w as [|k IH]; [reflexivity|].
  cbn [words length]. rewrite length_app, !length_map.
  rewrite (Nat.pow_succ_r' 2 (S k)), <-IH.
  change (S (length (words k) + length (words k)) + 1 = 2 * (length (words k)+1)).
  clear IH. generalize (length (words k)). intro m. ring.
Qed.
Lemma all_words : forall w x, length x<=w -> In x (words w).
Proof.
  induction w as [|w IH]; intros [|b x] L0; cbn [length] in L0.
  - left. reflexivity.
  - lia.
  - left. reflexivity.
  - right. apply in_or_app. destruct b.
    + left. apply in_map,IH. lia.
    + right. apply in_map,IH. lia.
Qed.
Definition sides (w:nat) := map (fun L => L *> const S0) (words w).
Definition universe (w:nat) : list config :=
  list_prod all_qs (list_prod (list_prod (sides w) all_syms) (sides w)).
Lemma complete : forall c w, covered w c -> In c (universe w).
Proof.
  intros [q [[l s] r]] w [U [V [K [J N]]]]. subst l r.
  apply in_prod; [apply all_qs_spec|]. apply in_prod; [apply in_prod|].
  - unfold sides. apply in_map_iff. exists U. split; [reflexivity|apply all_words;lia].
  - apply all_syms_spec.
  - unfold sides. apply in_map_iff. exists V. split; [reflexivity|apply all_words;lia].
Qed.
Lemma many_configs : forall w, length (universe w)<=2^(2*w+7).
Proof.
  intro w. unfold universe,sides.
  rewrite !length_prod, !length_map.
  change (9*(length (words w)*2*length (words w))<=2^(2*w+7)).
  replace (2*w+7) with (5+(S w+S w)) by lia.
  rewrite !Nat.pow_add_r, <- (many_words w). change (2^5) with 32.
  generalize (length (words w)). intro m. nia.
Qed.


Lemma way_trace : forall k c d, way k c d -> halted gm d -> guard c ->
   forall w W, covered w d -> w+k<=W ->
   covered (w+k) c /\ exists n ps, c -[gm]->> n / d /\
   length ps=S n /\ NoDup ps /\ incl ps (universe W) /\
   (forall e, In e ps -> exists i, i<=n /\ halts_in gm e i).
Proof.
  intros k c d R0. induction R0 as [k c|i k c b d G B0 R0 IH];intros H0 G0 w W Y P0.
  - split;[eapply covered_up;[|exact Y];lia|].
    exists 0,[c]. split;[constructor|]. split;[reflexivity|].
    split;[constructor;[simpl;tauto|constructor]|]. split.
    + intros e [K|K];[subst e;apply complete;eapply covered_up;[|exact Y];lia|contradiction].
    + intros e [K|K];[subst e|contradiction].
      exists 0. split;[lia|]. exists c. split;[constructor|exact H0].
  - destruct (IH H0 (guard_step _ _ G0 G) w W Y ltac:(lia))
      as [U [n [ps [R [D0 [D1 [D2 D3]]]]]]].
    pose proof (B0 _ G0 U) as V.
    split;[replace (w+(i+k)) with (w+k+i) by lia;exact V|].
    exists (S n),(c::ps). split;[eapply multistep_S;eassumption|].
    split;[cbn [length];lia|]. split.
    + constructor; [|exact D1].
      intro Z. destruct (D3 c Z) as [u [L0 J]].
      eapply (exceeds_halt _ _ d (S n) _ J); [lia|].
      eapply multistep_S; eassumption.
    + split.
      * intros e [K|K];[subst e;apply complete;eapply covered_up;[|exact V];lia|exact (D2 e K)].
      * intros e [K|K].
        -- subst e. exists (S n). split; [lia|]. exists d. split; [|exact H0].
           eapply multistep_S; eassumption.
        -- destruct (D3 e K) as [u [L0 J]]. exists u. split; [lia|exact J].
Qed.

Theorem clock : forall k c w, way k (E,tape0) c -> halted gm c -> covered w c ->
    exists n, (E,tape0) -[gm]->> n / c /\ n+1<=2^(2*(w+k)+7).
Proof.
  intros k c w H0 H1 W.
  assert (T:guard (E,tape0)) by (left;reflexivity).
  destruct (way_trace _ _ _ H0 H1 T w (w+k) W ltac:(lia))
    as [_ [n [ps [R [D0 [D1 [D2 _]]]]]]].
  exists n. split;[exact R|].
  replace (n+1) with (length ps) by lia.
  eapply Nat.le_trans; [eapply NoDup_incl_length; eassumption|].
  apply many_configs.
Qed.
Print Assumptions clock.
