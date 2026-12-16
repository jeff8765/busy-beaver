(** Four-stage endpoint. The block preservation lemmas are adapted from
    maxilism, g12-return/Tape.v, CC BY 4.0. *)
From G12 Require GTimes.
From FourTM Require Export GTerminal.
From Four Require Export Opening.
Set Default Goal Selector "!".
Open Scope nat_scope.

Local Ltac run_bits :=
  first [apply multistep_0 |
    eapply multistep_S; [first [apply @step_left;reflexivity | apply @step_right;reflexivity]|
    cbn [move_left move_right]; run_bits]].

Definition preserved (a:bits) :=
  exists b, bitScore b=bitScore a /\ forall l r,
    pl l a <{{B}} r -[gm]->> (length a) / l <{{B}} pr b r.
Lemma preserved_cat : forall a b,
   preserved a -> preserved b -> preserved (a++b).
Proof.
  intros a b [x [U V]] [y [J K]]. exists (x++y).
  split;[rewrite !bitScore_cat,U,J;reflexivity|].
  intros l r. rewrite pl_cat,pr_cat,length_app,Nat.add_comm.
  eapply multistep_trans;[apply K|apply V].
Qed.
Lemma preserved_nil : preserved [].
Proof. exists ([]:bits). split;[reflexivity|intros;constructor]. Qed.
Lemma preserved_rep : forall a, preserved a -> forall k, preserved (rep a k).
Proof.
  intros a H k. induction k;[exact preserved_nil|apply preserved_cat;assumption].
Qed.
Lemma preserved_X : preserved X.
Proof. exists X. split;[reflexivity|intros l r;run_bits]. Qed.
Lemma preserved_XW : preserved (X++W).
Proof. exists Vb. split;[reflexivity|intros l r;run_bits]. Qed.
Lemma preserved_P : preserved P.
Proof. exists (midBits BP). split;[reflexivity|intros l r;run_bits]. Qed.
Lemma preserved_block : forall a, 0<a -> preserved (xr a ++ W).
Proof.
  intros [|a] H;[lia|]. rewrite rep_last,<-app_assoc.
  apply preserved_cat;[apply preserved_rep,preserved_X|exact preserved_XW].
Qed.
Lemma bounce3 : forall l, l {{F}}> blank -[gm]->> 3 / l <{{B}} pr Jb blank.
Proof. intros. run_bits. Qed.


Lemma body_keep : forall t, Forall (good 2) t -> preserved (body true t).
Proof.
  intros t T. induction T as [|a v [H J] V I].
  - exact preserved_nil.
  - cbn [body]. destruct (endV true v).
    + apply preserved_rep,preserved_X.
    + rewrite app_assoc. apply preserved_cat;[apply preserved_block;lia|exact I].
Qed.

Definition leftR a := rep P a ++ [true].
Definition lockR : bits := [false;true;false;false;true;true;false;true;true;false;true;false;true;true;false].
Definition markR : bits := [true;false;true;true;false;true;true;true;false;false;true;true;true;false].
Definition exit211 a := leftR a ++ lockR.
Definition lastR a v :=
  named (pl blank (leftR a ++ lockR) <{{B}} pr v (pr Jb blank)).
Definition tapeR a v :=
  (pr (markR ++ v ++ Jb) blank,S0,pl blank (leftR a)).

Lemma stopR : forall a v,
    Nat.iter 14 (G12.GEndpoint.tick table211) (G12.GEndpoint.active (lastR a v))=Some (None,tapeR a v).
Proof. intros a v. unfold lastR,tapeR. rewrite pl_cat,!pr_cat. reflexivity. Qed.

Lemma scoreR : forall a v, ones (A,tapeR a v) (bitScore v + 3*a+11).
Proof.
  intros a v. unfold tapeR.
  exists A,(map tb (markR++v++Jb)),(rev (map tb (leftR a))),S0.
  split;[rewrite pr_list,pl_list;reflexivity|].
  rewrite count1_rev. fold (bitScore (markR++v++Jb)) (bitScore (leftR a)).
  unfold leftR. rewrite !bitScore_cat,bitScore_rep.
  change (bitScore P) with 3. change (bitScore [true]) with 1.
  change (bitScore Jb) with 1. change (bitScore markR) with 9.
  cbn [sym_val]. lia.
Qed.

Lemma score_at_DD : forall u,
    ones (named (pl blank u {{F}}> blank)) (bitScore u).
Proof.
  intro u. apply rename_ones.
  exists F,(rev (map tb u)),([]:list Sym),S0.
  split;[rewrite pl_list;reflexivity|].
  rewrite count1_rev. unfold bitScore. cbn [count1 sym_val]. lia.
Qed.
Lemma transferR : forall c d n, c -[gm]->> n / d ->
    named c -[parse table211]->> n / named d.
Proof.
  intros [q l] [p r] n H.
  exact (perm_multistep _ _ _ renamed n q (flip_tape l) p (flip_tape r)
            (flip_multistep gm n _ _ H)).
Qed.

Theorem terminal211 : forall n a h t, 0<h -> valid t ->
    c0 -[parse table211]->> n / named (DD (pl blank (exit211 a)) h true t) ->
    exists T S, run_Z table211 T S /\ h<S<T.
Proof.
  intros n a h t H V R0.
  set (coast := dword h true t).
  assert (Stay:preserved coast).
  { unfold coast,dword. rewrite app_assoc.
    apply preserved_cat;[apply preserved_block;lia|].
    apply body_keep,(valid_ready true _ V). }
  destruct Stay as [v [Pop Path]].
  assert (Work:named (DD (pl blank (exit211 a)) h true t)
      -[parse table211]->> (3+length coast) / lastR a v).
  { unfold lastR. apply transferR. unfold DD, coast, exit211.
     eapply multistep_trans;[apply bounce3|apply Path]. }
  pose proof (multistep_trans _ _ _ _ _ _ R0 Work) as End.
  exists (14+(n+(3+length coast))),(bitScore v+3*a+11).
  split.
  - exists (tapeR a v). split.
    + rewrite Nat.iter_add,(G12.GEndpoint.steps_tick _ _ _ _ End). apply stopR.
    + apply scoreR.
  - assert (Empty:ones c0 0).
    { exists A,([]:list Sym),([]:list Sym),S0. split;reflexivity. }
    unfold DD in R0. rewrite <-pl_cat in R0.
    destruct (G12.GTimes.steps_ones _ _ _ _ _ R0 Empty) as [M [Count N]].
    pose proof (ones_unique _ _ _ Count (score_at_DD _)) as Eq.
    unfold exit211,leftR,dword in Eq. unfold coast,dword in Pop.
    rewrite !bitScore_cat in Eq. rewrite !bitScore_cat in Pop.
    rewrite !bitScore_rep in Eq. rewrite !bitScore_rep in Pop.
    change (bitScore P) with 3 in Eq. change (bitScore [true]) with 1 in Eq.
    change (bitScore lockR) with 8 in Eq.
    change (bitScore X) with 1 in Eq,Pop. lia.
Qed.

Print Assumptions terminal211.
