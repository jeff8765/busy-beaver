(** Call lists are chronological in reverse. Every [trail] is ordered
    since padding increases the available length and calls preserve it. *)
From G12 Require Export GValid.
From Split Require Export GCounter.
Set Default Goal Selector "!".
Open Scope nat_scope.

Theorem trail_join : forall v p w q u,
    trail v p w -> trail w q u -> trail v (q++p) u.
Proof.
  intros v p w q u H J. induction J as [|q b K I|q b k K I L].
  - exact H.
  - apply tr_pad,I.
  - apply tr_call;assumption.
Qed.
Lemma trail_order : forall v p w, trail v p w ->
    StronglySorted ge p /\ Forall (fun i=>i<length w) p.
Proof.
  intros v p w H. induction H as [|p a J [I K]|p a k J [I K] L].
  - split;constructor.
  - split; [exact I|]. eapply Forall_impl; [|exact K].
    intros x D. cbn in D. rewrite length_app. cbn [length]. lia.
  - split.
    + constructor; [exact I|]. eapply Forall_impl; [|exact K]. intros x D. cbn in D. unfold ge. lia.
    + constructor; [rewrite f_length;lia|].
      eapply Forall_impl; [|exact K]. intros x D. cbn in D. rewrite f_length. lia.
Qed.
Lemma trail_sorted : forall v p w, trail v p w -> StronglySorted ge p.
Proof. intros v p w H. apply (trail_order _ _ _ H). Qed.

Lemma last_suffix : forall (p:list nat) q, q<>[] -> last (p++q) 0 = last q 0.
Proof.
  induction p as [|a p I]; intros [|b q] N; try contradiction; [reflexivity|].
  destruct p; [reflexivity|apply I,N].
Qed.
Lemma last_offset : forall m (p:list nat), p<>[] ->
    last (map (Nat.add m) p) 0 = m + last p 0.
Proof.
  intros m p. induction p as [|a p I]; intro N; [contradiction|].
  destruct p; [reflexivity|apply I;discriminate].
Qed.

Lemma accounts_append : forall s j q a b, 1<=q ->
    accounts s j 1 a -> accounts s (j+gainJ s) q b ->
    StronglySorted ge (b++a) -> accounts s j (S q) (b++a).
Proof.
  intros s j q a b Q H I K. unfold accounts in H,I |- *.
  destruct (visits s) as [v|]; [|subst;reflexivity].
  destruct H as [l [A [L _]]],I as [r [B _]].
  exists (r++a). split.
  - rewrite B. replace (j+gainJ s+(q-1)*gainJ s) with
        (j+(S q-1)*gainJ s) by nia. reflexivity.
  - split; [rewrite last_suffix by (rewrite A;discriminate);exact L|exact K].
Qed.

Lemma odd_false_even : forall h, Nat.odd h=false -> Nat.even h=true.
Proof. intros h H. rewrite <-Nat.negb_odd,H. reflexivity. Qed.
Lemma odd_kept : forall h k d, Z.even d=true ->
    (Z.of_nat k=Z.of_nat h+d)%Z -> Nat.odd k=Nat.odd h.
Proof.
  intros h k d E H. apply Z.even_spec in E. destruct E as [e U].
  destruct (Nat.odd k) eqn:K, (Nat.odd h) eqn:J; try reflexivity.
  - apply odd_false_even,Nat.even_spec in J. apply Nat.odd_spec in K.
    destruct J as [i I],K as [j L]. lia.
  - apply odd_false_even,Nat.even_spec in K. apply Nat.odd_spec in J.
    destruct J as [i I],K as [j L]. lia.
Qed.
