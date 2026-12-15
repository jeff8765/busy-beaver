(** Complete finite word checker. A loop body is checked exactly once
    with independent symbolic markers. The induction is over the actual
    repetition count, including when it is far too large to evaluate. *)
From Split Require Export GAlign GSlide.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition linkWord (w:list token) (g:list glue) (w':list token) : bool :=
  sameWord (packWord (rebase (oldPlan g) w))
           (packWord (rebase (newPlan g) w')).
Lemma linkWord_ok : forall w g w' a b,
   linkWord w g w'=true -> aligned g a b -> safe a -> safe b ->
   view w a = view w' b.
Proof.
  intros w g w' a b H J A B.
  destruct (plans_exist _ _ _ J A B) as [rho [L R]].
  unfold linkWord in H. apply sameWord_ok in H.
  rewrite (rebase_ok _ _ _ L),(rebase_ok _ _ _ R).
  rewrite <- (packWord_ok (valuation rho) (rebase (oldPlan g) w)),H,packWord_ok.
  reflexivity.
Qed.
Definition check_word (w:list token) (ops:list op) (loop:option (list Z))
                      (g:list glue) (w':list token) : bool :=
  match walkOps ops w with
  | None => false
  | Some t =>
    match loop with
    | None => linkWord t g w'
    | Some ds => andb (linkWord t (map shift ds) w) (linkWord w g w')
    end
  end.

Theorem word_once : forall w ops g w' a b,
  check_word w ops None g w'=true ->
  aligned g a b -> safe a -> safe b ->
  plays ops (view w a) (view w' b).
Proof.
  intros w ops g w' a b H J A B. unfold check_word in H.
  destruct (walkOps ops w) as [t|] eqn:U; [|discriminate].
  rewrite <- (linkWord_ok _ _ _ _ _ H J A B). apply walkOps_ok,U.
Qed.

Lemma adjusted_zero : forall ds a b, adjusted 0 ds a b -> a=b.
Proof.
  intros ds a b J. induction J as [|d ds a b x J I]; [reflexivity|].
  rewrite I. f_equal. lia.
Qed.
Lemma adjusted_split : forall q ds a b,
    adjusted (S q) ds a b -> safe a -> safe b ->
    exists c, aligned (map shift ds) a c /\ adjusted q ds c b /\ safe c.
Proof.
  intros q ds a b H. induction H as [|d ds a b x H I]; intros A B.
  - exists ([]:list Z). repeat split; constructor.
  - destruct (safe_uncons _ _ A) as [X A'],(safe_uncons _ _ B) as [Y B'].
    destruct (I A' B') as [c [L [R C]]].
    exists ((x+d)%Z::c). split.
    + constructor. exact L.
    + split.
      * replace (x+Z.of_nat (S q)*d)%Z with (x+d+Z.of_nat q*d)%Z by
          (rewrite Nat2Z.inj_succ; unfold Z.succ; ring).
        constructor. exact R.
      * constructor; [|exact C]. rewrite Nat2Z.inj_succ in Y.
        destruct (Z_le_gt_dec 0 d); nia.
Qed.
Lemma repeat_adjusted : forall w ops ds,
    (forall a b, aligned (map shift ds) a b -> safe a -> safe b ->
                  plays ops (view w a) (view w b)) ->
    forall q a b, adjusted q ds a b -> safe a -> safe b ->
    times (plays ops) q (view w a) (view w b).
Proof.
  intros w ops ds H q. induction q as [|q I]; intros a b J A B.
  - rewrite (adjusted_zero _ _ _ J). constructor.
  - destruct (adjusted_split _ _ _ _ J A B) as [c [U [V C]]].
    eapply ti_cons; [exact (H _ _ U A C)|exact (I _ _ V C B)].
Qed.
Theorem word_many : forall w ops ds g w' q a b c,
  check_word w ops (Some ds) g w'=true ->
  adjusted q ds a b -> aligned g b c -> safe a -> safe b -> safe c ->
  times (plays ops) q (view w a) (view w' c).
Proof.
  intros w ops ds g w' q a b c H J K A B C. unfold check_word in H.
  destruct (walkOps ops w) as [t|] eqn:U; [|discriminate].
  apply andb_true_iff in H as [L R].
  rewrite <- (linkWord_ok _ _ _ _ _ R K B C).
  apply (repeat_adjusted _ _ ds); [|exact J|exact A|exact B].
  intros x y I X Y. rewrite <- (linkWord_ok _ _ _ _ _ L I X Y).
  apply walkOps_ok,U.
Qed.
Print Assumptions word_once.
Print Assumptions word_many.
