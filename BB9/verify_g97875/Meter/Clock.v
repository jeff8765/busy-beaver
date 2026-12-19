(** No configuration can repeat before a halt. *)
From Meter Require Export Guard.
From Five Require Export Compare.
From Coq Require Import ArithRing List.
Import ListNotations.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
(** A finite list containing every covered configuration. *)
Fixpoint words (w:nat) : list (list Sym) :=
  match w with
  | O => [[]]
  | S k => []::(List.map (@cons Sym S0) (words k) ++ List.map (@cons Sym S1) (words k))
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
Definition sides (w:nat) := List.map (fun L => L *> const S0) (words w).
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


Definition stopped c := forall d, hop c d -> False.
Lemma no_core l r d : ~ (A,(l,S0,r)) -[gm]-> d.
Proof. intro H. inversion H;subst;discriminate. Qed.
Lemma test_stops l r : stopped (test S1 l r).
Proof.
 intros d [H|H]; [eapply no_core;exact H|].
 unfold test in H. inversion H.
Qed.
Lemma unambiguous c d e : hop c d -> hop c e -> d=e.
Proof.
 intros [H|G0] [K|U].
 - eapply step_deterministic;eassumption.
 - inversion U; subst. exfalso. eapply no_core;exact H.
 - inversion G0;subst. exfalso. eapply no_core;exact K.
 - inversion G0;subst; inversion U;subst;reflexivity.
Qed.
Inductive journey : nat -> config -> config -> Prop :=
| here : forall c, journey 0 c c
| onward : forall n c d e, hop c d -> journey n d e -> journey (S n) c e.
Lemma fixed_time n c e : journey n c e -> stopped e ->
 forall m, journey m c e -> n=m.
Proof.
 intro H. induction H as [c|n c d e S0' K IH];intros T m P.
 - inversion P;subst;[reflexivity|exfalso;eapply T;eassumption].
 - inversion P as [|j a b r J R];subst.
   + exfalso. eapply T;exact S0'.
   + rewrite (unambiguous _ _ _ J S0') in R. f_equal. apply IH;assumption.
Qed.

Lemma way_trace : forall k c d, way k c d -> stopped d -> guard c ->
   forall w W, covered w d -> w+k<=W ->
   covered (w+k) c /\ exists n ps, journey n c d /\
   length ps=S n /\ NoDup ps /\ incl ps (universe W) /\
   (forall e, In e ps -> exists i, i<=n /\ journey i e d).
Proof.
  intros k c d R0. induction R0 as [k c|i k c b d G B0 R0 IH];intros H0 G0 w W Y P0.
  - split;[eapply covered_up;[|exact Y];lia|].
    exists 0,[c]. split;[constructor|]. split;[reflexivity|].
    split;[constructor;[simpl;tauto|constructor]|]. split.
    + intros e [K|K];[subst e;apply complete;eapply covered_up;[|exact Y];lia|contradiction].
    + intros e [K|K];[subst e|contradiction].
      exists 0. split;[lia|]. constructor.
  - destruct (IH H0 (hop_guard _ _ G0 G) w W Y ltac:(lia))
      as [U [n [ps [R [D0 [D1 [D2 D3]]]]]]].
    pose proof (B0 _ G0 U) as V.
    split;[replace (w+(i+k)) with (w+k+i) by lia;exact V|].
    exists (S n),(c::ps). split;[eapply onward;eassumption|].
    split;[cbn [length];lia|]. split.
    + constructor; [|exact D1].
      intro Z. destruct (D3 c Z) as [u [L0 J]].
      pose proof (fixed_time u c d J H0 (S n) (onward n c b d G R)). lia.
    + split.
      * intros e [K|K];[subst e;apply complete;eapply covered_up;[|exact V];lia|exact (D2 e K)].
      * intros e [K|K].
        -- subst e. exists (S n). split; [lia|].
           eapply onward; eassumption.
        -- destruct (D3 e K) as [u [L0 J]]. exists u. split; [lia|exact J].
Qed.

Theorem clock : forall k start c w, guard start -> way k start c -> stopped c -> covered w c ->
    exists n, journey n start c /\ n+1<=2^(2*(w+k)+7).
Proof.
  intros k start c w T H0 H1 W.
  destruct (way_trace _ _ _ H0 H1 T w (w+k) W ltac:(lia))
    as [_ [n [ps [R [D0 [D1 [D2 _]]]]]]].
  exists n. split;[exact R|].
  replace (n+1) with (length ps) by lia.
  eapply Nat.le_trans; [eapply NoDup_incl_length; eassumption|].
  apply many_configs.
Qed.
Print Assumptions clock.


Lemma drop_hop n c d e : journey n c e -> hop c d -> c<>e ->
 exists m, m<=n /\ journey m d e.
Proof.
 intros P T E. inversion P as [|j a b r J R];subst;[contradiction|].
 rewrite (unambiguous _ _ _ J T) in R. exists j. split;[lia|exact R].
Qed.
Lemma joined_suffix n l r : journey n Eblank (test S1 l r) ->
 exists m, m<=n /\ journey m joined (test S1 l r).
Proof.
 intro P.
 destruct (drop_hop _ _ _ _ P (hop_step _ _
   (@step_left gm E G S0 S1 blank blank eq_refl)) ltac:(discriminate)) as (a & A0 & H).
 destruct (drop_hop _ _ _ _ H (hop_step _ _
   (@step_left gm G F S0 S1 blank (S1 >> blank) eq_refl)) ltac:(discriminate)) as (b & B0 & J).
 destruct (drop_hop _ _ _ _ J (hop_step _ _
   (@step_right gm F D S0 S1 blank (S1 >> S1 >> blank) eq_refl)) ltac:(discriminate)) as (u & D0 & K).
 destruct (drop_hop _ _ _ _ K (hop_step _ _
   (@step_right gm D F S1 S0 (S1 >> blank) (S1 >> blank) eq_refl)) ltac:(discriminate)) as (m & F0 & R).
 exists m. split;[lia|exact R].
Qed.
Lemma real_cost v n c d : journey n c d ->
 exists m, m<=11*n /\ named v c -[parse (program v)]->> m / named v d.
Proof.
 intro H. induction H as [c|n c d e G0 J (m & L & K)].
 - exists 0. split;[lia|constructor].
 - destruct G0 as [H|G0].
   + exists (S m). split;[lia|]. eapply multistep_S;[apply renamed_step,H|exact K].
   + exists (cost v+m). split;[destruct v;cbn [cost];lia|].
     eapply multistep_trans;[apply successful,G0|exact K].
Qed.
Theorem to_time v x y w k :
 way k Eblank (test S1 (pl blank x) (pr y blank)) ->
 covered w (test S1 (pl blank x) (pr y blank)) ->
 exists t s, run_Z (program v) t s /\ t<=17+11*2^(2*(w+k)+7).
Proof.
 intros H W.
 destruct (clock _ Eblank _ _ I H (test_stops _ _) W) as (n & R & L).
 destruct (joined_suffix _ _ _ R) as (m & E & K).
 destruct (real_cost v _ _ _ K) as (j & U & T).
 exists (total v j 0),(population x+population y+last_ones v). split.
 - apply last_steps. unfold before. rewrite Nat.mul_0_r,Nat.add_0_r.
   eapply multistep_trans;[apply start_all|exact T].
 - unfold total,before. rewrite Nat.mul_0_r.
   destruct v;cbn [opening finish];lia.
Qed.
Print Assumptions to_time.
