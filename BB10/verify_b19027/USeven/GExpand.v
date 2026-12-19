(** Collect the entries of a positive-tail D word in pairs. Padding
    entries of value four are implicit here just as in [evalR]. *)
From USeven Require Export GPass.
Set Default Goal Selector "!".
Open Scope nat_scope.

Fixpoint pairsBody (j:nat) (v:list nat) (n:nat) : bits :=
  match j with
  | 0 => Y ++ Y ++ xr n
  | S k => Y ++ xr (hd 4 v) ++ Y ++ xr (hd 4 (tl v)) ++
           pairsBody k (tl (tl v)) n
  end.
Definition TT (l:side) d j v n : config :=
  pl l (xr d ++ pairsBody j v n) {{F}}> blank.
Definition pairEnd (j:nat) (v:list nat) :=
  match j with 0 => 2*hd 0 v+4 | S _ => 12 end.

Lemma pairs_pad : forall j v n, pairsBody j (v++[4]) n = pairsBody j v n.
Proof.
  induction j as [|j I]; intros [|a [|b v]] n; try reflexivity.
  cbn [pairsBody tl hd app]. rewrite I. reflexivity.
Qed.
Lemma valid_pad : forall v, Forall (good 4) v -> valid (v++[4]).
Proof.
  intros [|a v] V.
  - split; [apply (good_weaken 2 4); [lia|exact good4]|constructor].
  - inversion V as [|x w H T]; subst. split.
    + exact (good_weaken 2 4 _ ltac:(lia) H).
    + apply Forall_app. split; [exact T|constructor; [exact good4|constructor]].
Qed.
Lemma valid_pad_any : forall v, valid v -> valid (v++[4]).
Proof.
  intros [|a v] V; [contradiction|]. destruct V as [H T]. split; [exact H|].
  apply Forall_app. split; [exact T|constructor; [exact good4|constructor]].
Qed.
Lemma turn_Xs : forall l k,
    turns (pl l (xr (k+1) ++ Y)) (pl (pl l (xr k)) (Y++X)).
Proof.
  intros l k. rewrite rep_plus,<-app_assoc,pl_cat. apply turn_XY.
Qed.
Lemma turn_SX : forall l k,
    turns (pl l (xr (S k) ++ Y)) (pl (pl l (xr k)) (Y++X)).
Proof. intros l k. rewrite <-Nat.add_1_r. apply turn_Xs. Qed.
Lemma pl_one_X : forall l n, pl (pl l X) (xr n) = pl l (xr (S n)).
Proof. intros. rewrite <-pl_cat. reflexivity. Qed.
Lemma pl_last_X : forall l n, pl (pl l (xr n)) X = pl l (xr (S n)).
Proof. intros. rewrite rep_last,pl_cat. reflexivity. Qed.

Lemma slide_XY : forall l n, Nat.even n=true ->
    pl (pl l (X++Y)) (xr n) {{F}}> blank ==>
    pl (pl l Y) (xr (n+2)) {{F}}> blank.
Proof.
  intros l n H.
  eapply evstep_trans; [apply bounce|].
  eapply evstep_trans; [apply back_Xs|].
  eapply evstep_trans; [apply turn_XY|].
  eapply evstep_trans; [apply go_Xs,H|].
  eapply evstep_trans; [apply goes_J|].
  rewrite pl_cat,pl_one_X,pl_last_X. replace (n+2) with (S (S n)) by lia.
  constructor.
Qed.
Lemma slide_Xs : forall l k n, Nat.even n=true ->
    pl (pl l (xr k ++ Y)) (xr n) {{F}}> blank ==>
    pl (pl l Y) (xr (2*k+n)) {{F}}> blank.
Proof.
  intros l k. induction k as [|k I]; intros n H.
  - constructor.
  - rewrite rep_last,<-app_assoc,pl_cat.
    eapply evstep_trans; [apply slide_XY,H|].
    rewrite <- (pl_cat (xr k) Y). replace (2*S k+n) with (2*k+(n+2)) by lia.
    apply I. rewrite Nat.add_comm. exact H.
Qed.

Lemma expand_one : forall l m h a,
    Nat.odd h=true -> good 2 a -> turns l m ->
    DD l h false [a] ==> TT m h 0 [a] (2*a+4).
Proof.
  intros l m h a H K T.
  eapply evstep_trans; [apply odd_last; [exact H|exact K|exact T]|].
  eapply evstep_trans; [apply odd_empty; [apply odd_of_even,K|apply turn_Xs]|].
  replace (a-1+1) with a by (destruct K;lia).
  rewrite !pl_cat,pl_one_X.
  rewrite <- (pl_cat (xr (S a)) Y).
  unfold TT. cbn [pairsBody].
  replace (2*a+4) with (2*S a+2) by lia.
  rewrite (pl_cat (xr h)),(pl_cat Y), (pl_cat Y).
  apply slide_Xs. reflexivity.
Qed.

Theorem expand_positive : forall j l m h v, Nat.odd h=true ->
    valid v -> length v=j+1 -> turns l m ->
    DD l h false v ==> TT m h j v (pairEnd j v).
Proof.
  induction j as [|j I]; intros l m h v H V L T.
  - destruct v as [|a [|b t]]; try (cbn [length] in L;lia).
    apply expand_one; [exact H|apply V|exact T].
  - destruct v as [|a [|b t]]; try (cbn [length] in L;lia).
    destruct V as [A Ht]. inversion Ht as [|x w G U]; subst.
    pose proof (good_weaken 2 4 b ltac:(lia) G) as K.
    eapply evstep_trans.
    + apply odd_interior; [exact H|exact A| |exact T].
      split; [exact (good_forall 2 4 _ ltac:(lia) Ht)|discriminate].
    + eapply evstep_trans.
      * eapply (odd_interior _ _ _ true b t).
        -- apply odd_of_even,A.
        -- exact K.
        -- split; [exact (good_forall 2 4 _ ltac:(lia) U)|intros _; reflexivity].
        -- apply turn_Xs.
      * cbn [incV negb].
        replace (a-1+1) with a by (destruct A;lia).
        rewrite !pl_cat,pl_one_X,<- (pl_cat (xr (S a)) Y).
        eapply evstep_trans.
        -- apply I; [apply odd_of_even,K|apply valid_pad,U| |apply turn_SX].
           rewrite length_app. cbn [length] in L |- *. lia.
        -- assert (P0 : pairEnd j (t++[4])=12).
           { destruct j; [|reflexivity]. destruct t; [reflexivity|cbn [length] in L;lia]. }
           rewrite P0. unfold TT. rewrite pairs_pad.
           cbn [pairsBody pairEnd hd tl]. rewrite !pl_cat,pl_one_X.
           replace (S (b-1)) with b by (destruct K;lia). constructor.
Qed.
