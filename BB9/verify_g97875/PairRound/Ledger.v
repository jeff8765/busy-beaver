(** Two descriptors suffice. An empty descriptor simply passes the
    previous bound to its successor. A live descriptor names its level
    and the amount removed after subtracting twice that level. *)
From PairRound Require Export Reserve.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque Nat.iter f big pulse Nat.pow evalR.

Inductive tag := unseen | stored (j b:nat).
Definition decremented a :=
  match a with unseen=>unseen | stored j b=>stored j (b+2) end.
Definition entry x y a h : Prop :=
  match a with
  | unseen=>x=y
  | stored j b=> exists v, source x j v /\ raw j v=y /\ h+2*j+b=y
  end.
Definition kept x d a b v :=
  base<=x /\ valid v /\ exists u y,
    entry x u a (hd 4 v) /\ entry u y b (col2 v) /\ reserve d y v.

Lemma entry_mono x y a h : entry x y a h -> x<=y.
Proof.
  destruct a as [|j b].
  - cbn. lia.
  - intros (v & R & E & _). pose proof (src_lt _ _ _ R). lia.
Qed.
Lemma entry_lower x y a h u : entry x y a h -> u<=x ->
  exists z, entry u z a h /\ z<=y.
Proof.
  destruct a as [|j b].
  - cbn. intros -> L. exists u. auto.
  - intros (v & R & E & F) L. exists y. split;[exists v;split;[|auto]|lia].
    apply earlier with x;assumption.
Qed.
Lemma move_up x y a h : entry x y a h -> 2<=h -> entry x y (decremented a) (h-2).
Proof.
  destruct a as [|j b]; [auto|].
  intros (v & R & E & F) B. exists v. split;[exact R|]. split;lia.
Qed.
Lemma kept_lower x d a b v z : kept x d a b v -> base<=z -> z<=x -> kept z d a b v.
Proof.
  intros (X & V & u & y & A & B & C) Z L.
  destruct (entry_lower _ _ _ _ _ A L) as (u' & A' & L').
  destruct (entry_lower _ _ _ _ _ B L') as (y' & B' & L'').
  split;[exact Z|]. split;[exact V|]. exists u',y'.
  split;[exact A'|]. split;[exact B'|]. eapply reserve_low;eassumption.
Qed.
Lemma kept_len x d a b v : kept x d a b v -> 3<=length v.
Proof. intros (_ & _ & u & y & _ & _ & C). exact (room_len _ _ _ C). Qed.
Lemma kept_pad x d a b v : kept x d a b v -> kept x d a b (v++[4]).
Proof.
  intros (X & V & u & y & A & B & C).
  split;[exact X|]. split;[apply valid_pad,V|]. exists u,y.
  pose proof (reserve_push _ _ _ C). pose proof (room_len _ _ _ C) as L.
  destruct v as [|r [|s w]];cbn [length] in L;try lia. auto.
Qed.
Lemma kept_pop x d a b v j c :
  kept x (S d) (stored j c) b (a::v) ->
  exists w, source x j w /\ raw j w=a+2*j+c /\ kept (raw j w) d b unseen v.
Proof.
  intros (X & V & u & y & (w & R & E & F) & B & _ & C).
  exists w. split;[exact R|]. split;[cbn [hd] in F;lia|].
  split;[pose proof (src_lt _ _ _ R);lia|].
  split;[apply valid_pop with a;[exact V|exact (room_len _ _ _ C)]|].
  exists y,y. split;[rewrite E;exact B|]. split;[reflexivity|exact C].
Qed.
Lemma kept_call x d a b v j : kept x d a b v -> 5<=j ->
  kept x 2 (decremented b) (stored j 4) (f j v).
Proof.
  intros (X & V & u & y & A & B & C) J.
  pose proof (entry_mono _ _ _ _ A) as XU. pose proof (entry_mono _ _ _ _ B) as UY.
  pose proof (reserve_new d y j v J ltac:(lia) V C) as T.
  destruct (entry_lower _ _ _ _ _ B XU) as (z & D & L).
  split;[exact X|]. split;[apply f_valid,V|].
  exists z,(raw j v). split.
  - rewrite head_rule by lia. apply move_up;[exact D|].
    destruct (first_room _ _ _ C) as [_ [_ [G _]]]. lia.
  - split.
    + exists v. split;[exact (earlier _ _ _ _ L T)|]. split;[reflexivity|].
      rewrite raw_convert by lia. reflexivity.
    + exact (reserve_f j d y v J V C).
Qed.
Lemma kept_many n x d a b v j :
  kept x d a b v -> 5<=j -> 2<=n ->
  kept x 2 (stored j 6) (stored j 4) (Nat.iter n (f j) v).
Proof.
  intros H J N. induction N as [|n N I].
  - change (2) with (S (S 0)). rewrite !its,it0.
    exact (kept_call _ _ _ _ _ _ (kept_call _ _ _ _ _ _ H J) J).
  - rewrite its. exact (kept_call _ _ _ _ _ _ I J).
Qed.
Lemma initial_kept : kept R0 0 unseen unseen commonV.
Proof.
  split;[unfold R0;pose proof common_room;lia|].
  split;[exact (fvalid initial_frame)|].
  exists R0,R0. split;[reflexivity|]. split;[reflexivity|apply first_reserve].
Qed.
Print Assumptions kept_call.
Print Assumptions initial_kept.
