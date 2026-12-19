(** Structural correctness of the evaluator. The small linear lower
    bound here suffices for all recursive calls, independently of any
    estimates in the fast-growing hierarchy. *)
From G12 Require Export GValid.
Set Default Goal Selector "!".
Open Scope nat_scope.

Lemma good_weaken : forall m n a, m<=n -> good n a -> good m a.
Proof. unfold good. intros. intuition lia. Qed.
Lemma good_forall : forall m n w, m<=n -> Forall (good n) w -> Forall (good m) w.
Proof.
  intros m n w H J. eapply Forall_impl; [|exact J].
  intros a. apply good_weaken,H.
Qed.
Lemma good_m2 : forall n a, good n a -> good (n-2) (a-2).
Proof.
  intros n a [E H]. split; [|lia].
  destruct a as [|[|a]]; [reflexivity|reflexivity|].
  replace (S (S a)-2) with a by lia. exact E.
Qed.
Lemma good_p2 : forall n a, good n a -> good (n+2) (a+2).
Proof. intros n a [E H]. split; [rewrite Nat.add_comm; exact E|lia]. Qed.
Lemma good4 : good 4 4.
Proof. split; reflexivity. Qed.
Lemma good12 : good 12 12.
Proof. split; reflexivity. Qed.
Lemma good_hd : forall w, Forall (good 4) w -> good 4 (hd 4 w).
Proof. intros w H. destruct H; [exact good4|assumption]. Qed.
Lemma good_tl : forall w, Forall (good 4) w -> Forall (good 4) (tl w).
Proof. intros w H. destruct H; [constructor|assumption]. Qed.

(** [ginput] permits arbitrary implicit padding by 4. *)
Definition ginput (w:list nat) := good 2 (hd 4 w) /\ Forall (good 4) (tl w).
Definition gmarg (m a:nat) (w:list nat) :=
  match w with [] => False | x::t => good m x /\ Forall (good a) t end.
Lemma gmarg_weaken : forall m a n b w, m<=n -> a<=b ->
    gmarg n b w -> gmarg m a w.
Proof.
  intros m a n b [|x w] H J V; [contradiction|].
  destruct V as [I K]. split.
  - exact (good_weaken m n x H I).
  - exact (good_forall a b w J K).
Qed.
Lemma gmarg_valid : forall m a w, 2<=m -> 4<=a -> gmarg m a w -> valid w.
Proof. intros m a w H J V. exact (gmarg_weaken 2 4 m a w H J V). Qed.
Lemma valid_input : forall w, valid w -> ginput w.
Proof. intros [|x w] H; [contradiction|exact H]. Qed.
Lemma ginput_tl : forall w, ginput w -> ginput (tl w).
Proof.
  intros w [_ H]. split.
  - exact (good_weaken 2 4 _ ltac:(lia) (good_hd _ H)).
  - apply good_tl,H.
Qed.

(** Every step sends a two-coordinate margin (m,a) to at least
    (min(a-2,2m+6),4m+8), including the empty evaluator. *)
Definition gadvance (j:nat) :=
  forall m a w, 2<=m -> 4<=a -> length w=j+1 -> gmarg m a w ->
     gmarg (Nat.min (a-2) (2*m+6)) (4*m+8) (f j w).

Lemma empty_advance : gadvance 0.
Proof.
  intros m a [|x w] H J _ V; [contradiction|].
  destruct V as [[I K] _]. split; [|constructor].
  split; [|cbn [hd];lia]. apply Nat.even_spec. exists (x+3). cbn [hd]. lia.
Qed.
Lemma gmarg_pair : forall j, gadvance j -> forall m w,
    2<=m -> length w=j+1 -> gmarg m (m+2) w -> gmarg (m+8) (m+8+2) (f j (f j w)).
Proof.
  intros j H m w M L V.
  pose proof (H m (m+2) w M ltac:(lia) L V) as V1.
  replace (Nat.min (m+2-2) (2*m+6)) with m in V1 by lia.
  pose proof (H m (4*m+8) (f j w) M ltac:(lia) (f_length _ _) V1) as V2.
  eapply gmarg_weaken; [| |exact V2]; lia.
Qed.
Lemma gmarg_pairs : forall j, gadvance j -> forall u w,
    Nat.even u = true -> length w=j+1 -> gmarg 10 12 w ->
    gmarg (10+4*u) (10+4*u+2) (Nat.iter u (f j) w).
Proof.
  intros j H u w E L V. apply Nat.even_spec in E. destruct E as [k ->].
  induction k as [|k IH].
  - exact V.
  - replace (2*S k) with (S (S (2*k))) by lia.
    replace (10+4*S (S (2*k))) with (10+4*(2*k)+8) by lia.
    apply gmarg_pair; [exact H|lia| |exact IH].
    apply (iter_invariant (fun v=>length v=j+1)); [intros;apply f_length|exact L].
Qed.
Lemma gmarg_list : forall m a w, m<=a -> gmarg m a w -> Forall (good m) w.
Proof.
  intros m a [|x w] H V; [contradiction|].
  destruct V as [J K]. constructor; [exact J|exact (good_forall m a w H K)].
Qed.
Lemma gmarg_run : forall j, gadvance j -> forall u w,
    Nat.even u=true -> length w=j+1 -> gmarg 2 16 w ->
    Forall (good (4*u+8)) (Nat.iter (u+1) (f j) w).
Proof.
  intros j H u w E L V. rewrite Nat.iter_add.
  pose proof (H 2 16 w ltac:(lia) ltac:(lia) L V) as W.
  assert (W' : gmarg 10 12 (f j w)) by (eapply gmarg_weaken; [| |exact W]; lia).
  pose proof (gmarg_pairs j H u _ E (f_length _ _) W') as I.
  eapply good_forall; [|eapply gmarg_list; [|exact I]]; lia.
Qed.

Lemma gadvance_succ : forall j,
    (forall w n, ginput w -> good 12 n ->
       gmarg 2 (4*hd 4 w+8) (evalR (S j) w n)) ->
    gadvance (S j).
Proof.
  intros j K m a w H J L V.
  pose proof (K w 12 (valid_input w (gmarg_valid _ _ _ H J V)) good12) as I.
  destruct w as [|x w]; [contradiction|]. destruct V as [[_ X] T].
  unfold f.
  rewrite evalR_succ in I |- *. destruct I as [_ U].
  split.
  - destruct T as [|e t G T].
    + cbn [length] in L. lia.
    + eapply good_weaken; [|apply good_m2,G]. lia.
  - eapply good_forall; [|exact U]. cbn [hd]. lia.
Qed.

Theorem evalR_margin : forall j w n, ginput w -> good 12 n ->
    gmarg 2 (4*hd 4 w+8) (evalR j w n).
Proof.
  induction j as [|j IH]; intros w n V N.
  - split; [|constructor]. exact (good_weaken 2 14 _ ltac:(lia) (good_p2 12 n N)).
  - assert (J : gadvance j).
    { destruct j; [apply empty_advance|apply gadvance_succ,IH]. }
    rewrite evalR_succ. split.
    + apply (good_m2 4),good_hd,V.
    + apply gmarg_run; [exact J|apply V|apply evalR_length|].
      pose proof (ginput_tl _ (ginput_tl w V)) as T.
      pose proof (IH _ n T N) as K. destruct T as [[_ H] _].
      eapply gmarg_weaken; [| |exact K]; lia.
Qed.

Theorem f_advance : forall j, gadvance j.
Proof. intros [|j]; [apply empty_advance|apply gadvance_succ,evalR_margin]. Qed.
Theorem f_valid : forall j v, valid v -> valid (f j v).
Proof.
  intros [|j] v V.
  - split; [|constructor]. split; [apply Nat.even_spec; exists (hd 0 v+3); lia|lia].
  - unfold f. pose proof (evalR_margin (S j) v 12 (valid_input v V) good12) as H.
    eapply gmarg_valid; [| |exact H];lia.
Qed.
Theorem evalR_valid : forall j v n, valid v -> good 12 n -> valid (evalR j v n).
Proof.
  intros j v n V N. pose proof (evalR_margin j v n (valid_input v V) N) as H.
  eapply gmarg_valid; [| |exact H];lia.
Qed.
