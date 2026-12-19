(** Symbolic turns with two possible successful probe rules. The same
    marker alignment is used as for the G12 certificate. Each marker
    represents an arbitrary nonnegative power, possibly zero. *)
From G12 Require Export GPlan.
From UReturn Require Export Route.
Set Default Goal Selector "!".
Open Scope nat_scope.

(** Left padding is blank. A marker cannot supply a bit for a probe. *)
Definition take_zero (l:list token) :=
  match l with []=>Some [] | bit false::t=>Some t | _=>None end.
Lemma take_zero_ok : forall v l t, take_zero l=Some t ->
    leftStack v l = S0 >> leftStack v t.
Proof.
  intros v [|[[]|k i] l] t H; try discriminate; injection H as <-;
    [symmetry;apply blank0|reflexivity].
Qed.
Definition after_pair a r :=
 match take_zero a with
 | None=>None
 | Some b=>Some (Cursor (bit false::b) (rbit false::rbit false::r) true gF)
 end.
Definition on_zero m l r :=
  match take_zero l with
  | None => None
  | Some a =>
    match m with
    | mode211 => match take_zero a with
        | None=>None
        | Some b=>Some (Cursor b (rbit true::rbit false::r) false gE) end
    | mode140 =>
       match take_zero a with
       | Some b => after_pair b r
       | None => match a with
         | bit true::b => Some (Cursor (bit true::b) (rbit false::r) true gG)
         | _=>None end
       end
    end
  end.
Definition on_gate m (c:cursor) :=
  match c with Cursor l r false gA => on_zero m l r | _=>None end.

Lemma gate_ok : forall m v out c d, on_gate m c=Some d ->
    procedure m (readCursor v out c) (readCursor v out d).
Proof.
  intros m v out [l r [] []] d H; try discriminate.
  change (on_zero m l r=Some d) in H. unfold on_zero in H. cbn [readCursor tq].
  destruct (take_zero l) as [a|] eqn:E0; [|discriminate].
  rewrite (take_zero_ok v _ _ E0). destruct m.
  - destruct (take_zero a) as [b|] eqn:E1; [|discriminate].
    rewrite (take_zero_ok v _ _ E1). injection H as <-. apply gate211.
  - destruct (take_zero a) as [b|] eqn:E1.
    + unfold after_pair in H. destruct (take_zero b) as [u|] eqn:E2; [|discriminate].
      rewrite (take_zero_ok v _ _ E1),(take_zero_ok v _ _ E2).
      injection H as <-. apply zero140.
    + destruct a as [|[[]|k i] a]; try discriminate.
      injection H as <-. apply one140.
Qed.

Definition success := (nat * list token)%type.
Definition more i (o:option success) :=
  match o with None=>None | Some (j,w)=>Some (i+j,w) end.
Fixpoint seek_count (fuel:nat) (m:mode) (c:cursor) : option success :=
  match fuel with
  | 0 => None
  | S n =>
    match exitWord c with
    | Some w => Some (0,w)
    | None =>
      match cross c with
      | Some d => seek_count n m d
      | None =>
        match on_gate m c with
        | Some d => more 1 (seek_count n m d)
        | None => None
        end
      end
    end
  end.

Lemma seek_count_ok : forall fuel m v out c k w,
    seek_count fuel m c=Some (k,w) ->
    route m k (readCursor v out c) (pl blank (render v w) {{F}}> out).
Proof.
  induction fuel as [|n IH]; intros m v out c k w H; [discriminate|].
  cbn [seek_count] in H. destruct (exitWord c) as [a|] eqn:L.
  - injection H as <- <-. rewrite (exit_ok v out _ _ L). constructor.
  - destruct (cross c) as [d|] eqn:U.
    + eapply rt_pre; [apply cross_ok,U|apply IH,H].
    + destruct (on_gate m c) as [d|] eqn:J; [|discriminate].
      destruct (seek_count n m d) as [[j t]|] eqn:E0; [|discriminate].
      injection H as <- <-. eapply rt_gate; [apply gate_ok,J|apply IH,E0].
Qed.
Local Opaque sweepBound.
Definition sweep_count m w := seek_count sweepBound m (Cursor (rev' w) [] false gB).
Lemma sweep_count_ok : forall m v x k y, sweep_count m x=Some (k,y) ->
    corner m k (render v x) (render v y).
Proof.
  intros m v x k y H out. unfold sweep_count in H.
  pose proof (seek_count_ok _ _ v out _ _ _ H) as J.
  cbn [readCursor rightStack tq] in J. rewrite left_render in J.
  unfold rev' in J. rewrite <-rev_alt,rev_involutive in J. exact J.
Qed.

Definition pop_count n (o:option success) :=
  match o with
  | None => None
  | Some (i,w) =>
    match popX n w with Some x=>Some (i,x) | None=>None end
  end.
Definition single_word (m:mode) (a:op) (w:list token) : option success :=
  match a with
  | ow => Some (0,w++map bit W)
  | ov n | op1 n => pop_count n (sweep_count m w)
  | oz =>
    match sweep_count m w with
    | Some (i,t) => Some (i,t++map bit Y)
    | None => None
    end
  end.
Lemma single_word_ok : forall m v a w k t, single_word m a w=Some (k,t) ->
    crosses m k a (render v w) (render v t).
Proof.
  intros m v [n|n| |] w k t H; cbn [single_word] in H.
  - destruct (sweep_count m w) as [[i b]|] eqn:E0; [|discriminate].
    cbn [pop_count] in H. destruct (popX n b) as [r|] eqn:J; [|discriminate].
    injection H as <- <-. apply popX_ok in J. subst b.
    pose proof (sweep_count_ok m v _ _ _ E0) as U. rewrite w_render_more in U.
    constructor. exact U.
  - destruct (sweep_count m w) as [[i b]|] eqn:E0; [|discriminate].
    cbn [pop_count] in H. destruct (popX n b) as [r|] eqn:J; [|discriminate].
    injection H as <- <-. apply popX_ok in J. subst b.
    pose proof (sweep_count_ok m v _ _ _ E0) as U. rewrite w_render_more in U.
    constructor. exact U.
  - destruct (sweep_count m w) as [[i b]|] eqn:E0; [|discriminate].
    injection H as <- <-. rewrite w_render_cat.
    exact (cr_oz m _ _ _ (sweep_count_ok m v _ _ _ E0)).
  - injection H as <- <-. rewrite w_render_cat. exact (cr_ow m (render v w)).
Qed.

(** Move every marker to an equivalent position in its run. A turn can
    now use literal units beyond the marker without inspecting any of
    the symbolic copies. No bound on those copies is needed. *)
Definition spread (x:token) (t:list token) :=
  match x with
  | bit b => bit b::t
  | mark k i =>
    let u := rep (unitBits k) 3 in
    match cutLiteral u t with
    | None => x::t
    | Some a => map bit u ++ x::a
    end
  end.
Lemma spread_ok : forall v x t, render v (spread x t)=render v (x::t).
Proof.
  intros v [b|k i] t; [reflexivity|]. unfold spread.
  destruct (cutLiteral (rep (unitBits k) 3) t) as [a|] eqn:H; [|reflexivity].
  apply cutLiteral_ok in H. subst t.
  rewrite w_render_cat,w_render_literal. cbn [render expand].
  rewrite w_render_cat,w_render_literal,!app_assoc,<- !rep_plus,Nat.add_comm. reflexivity.
Qed.
Definition center w := fold_right spread [] (packWord w).
Lemma center_ok : forall v w, render v (center w) = render v w.
Proof.
  intros v w. unfold center. rewrite <- (packWord_ok v w).
  generalize (packWord w). intro t. induction t as [|x t IH]; [reflexivity|].
  cbn [fold_right]. rewrite spread_ok. cbn [render]. rewrite IH. reflexivity.
Qed.
Definition retry m a w :=
  match single_word m a w with
  | Some p => Some p
  | None => single_word m a (center w)
  end.
Lemma retry_ok : forall m v a w k t, retry m a w=Some (k,t) ->
    crosses m k a (render v w) (render v t).
Proof.
  intros m v a w k t H. unfold retry in H.
  destruct (single_word m a w) as [p|] eqn:E0.
  - inversion H;subst. apply single_word_ok,E0.
  - rewrite <- (center_ok v w). apply single_word_ok,H.
Qed.
Fixpoint walk_count (m:mode) (s:list op) (w:list token) : option success :=
  match s with
  | [] => Some (0,w)
  | a::u =>
    match retry m a w with
    | Some (i,t) => more i (walk_count m u t)
    | None => None
    end
  end.
Lemma walk_count_ok : forall m s w k t, walk_count m s w=Some (k,t) ->
    forall v, block_run m k s (render v w) (render v t).
Proof.
  intros m s. induction s as [|a u IH]; intros w k t H ns.
  - injection H as <- <-. constructor.
  - cbn [walk_count] in H.
    destruct (retry m a w) as [[i p]|] eqn:E0; [|discriminate].
    destruct (walk_count m u p) as [[j r]|] eqn:E1; [|discriminate].
    injection H as <- <-. eapply br_cons.
    + apply retry_ok,E0.
    + apply IH,E1.
Qed.

(** All repeated bodies are required to avoid exceptional steps.
    The link back to the symbolic input is checked independently of
    the link from the last iteration to the next instruction. *)
Definition check_word_route m k w s (loop:option (list Z)) g w' :=
  match loop with
  | None =>
    match walk_count m s w with
    | None => false
    | Some (i,t) => Nat.eqb i k && linkWord t g w'
    end
  | Some ds =>
    let delta := map shift ds in
    match walk_count m s (rebase (oldPlan delta) w) with
    | None => false
    | Some (i,t) => Nat.eqb i 0 && Nat.eqb k 0 &&
           sameWord (packWord t) (packWord (rebase (newPlan delta) w)) &&
           linkWord w g w'
    end
  end.

Theorem once_route : forall m k w s g w' a b,
    check_word_route m k w s None g w'=true ->
    aligned g a b -> safe a -> safe b ->
    word_run m k 1 s (view w a) (view w' b).
Proof.
  intros m k w s g w' a b H J A0 B0. unfold check_word_route in H.
  destruct (walk_count m s w) as [[i t]|] eqn:U; [|discriminate].
  apply andb_true_iff in H as [L R0]. apply Nat.eqb_eq in L. subst i.
  rewrite <- (linkWord_ok _ _ _ _ _ R0 J A0 B0).
  rewrite <- (Nat.add_0_r k). eapply wr_cons; [apply walk_count_ok,U|constructor].
Qed.

Theorem many_route : forall m k w s ds g w' q a b c,
    check_word_route m k w s (Some ds) g w'=true ->
    adjusted q ds a b -> aligned g b c -> safe a -> safe b -> safe c ->
    word_run m k q s (view w a) (view w' c).
Proof.
  intros m k w s ds g w' q a b c H J K A0 B0 C0. unfold check_word_route in H.
  destruct (walk_count m s (rebase (oldPlan (map shift ds)) w))
    as [[i t]|] eqn:U; [|discriminate].
  repeat rewrite andb_true_iff in H. destruct H as [[[L M] N] R0].
  apply Nat.eqb_eq in L. apply Nat.eqb_eq in M. subst i k.
  rewrite <- (linkWord_ok _ _ _ _ _ R0 K B0 C0).
  clear K C0 c. revert a J A0. induction q as [|q IH]; intros a J A0.
  - rewrite (adjusted_zero _ _ _ J). constructor.
  - destruct (adjusted_split _ _ _ _ J A0 B0) as [d [D0 [D1 D2]]].
    eapply (wr_cons m 0 0 q _ (view w d)).
    + destruct (plans_exist _ _ _ D0 A0 D2) as [rho [L0 R1]].
      apply sameWord_ok in N.
      rewrite (rebase_ok _ _ _ L0),(rebase_ok _ _ _ R1).
      rewrite <- (packWord_ok (valuation rho) (rebase (newPlan (map shift ds)) w)),
              <-N,packWord_ok.
      apply walk_count_ok,U.
    + apply IH;assumption.
Qed.
Definition check_plan m i w a w' :=
  check_word_route m i w (script a) (option_map shifts (recur a)) (joins a) w'.
Inductive checked (m:mode) : nat -> list token -> list plan -> list token -> Prop :=
| checked_nil : forall w, checked m 0 w [] w
| checked_cons : forall i j w a w' t w'',
    check_plan m i w a w'=true -> checked m j w' t w'' ->
    checked m (i+j) w (a::t) w''.

Lemma checked_cat : forall m i j w a w' b w'',
    checked m i w a w' -> checked m j w' b w'' -> checked m (i+j) w (a++b) w''.
Proof.
  intros m i j w a w' b w'' H. induction H; intro J.
  - exact J.
  - rewrite <-Nat.add_assoc. eapply checked_cons; [eassumption|auto].
Qed.
