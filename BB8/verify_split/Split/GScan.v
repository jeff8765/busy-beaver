(** A regular script contains only even and positive-tail passes. The
    backward scan computes the lowest allowed head, signed displacement,
    level increase, terminal tail, and exact reversed visit offsets. *)
From Split Require Export GTrail.
Set Default Goal Selector "!".
Open Scope nat_scope.

Record scanInfo := ScanInfo {
  deltaH : Z;
  minHead : Z;
  deltaJ : nat;
  outTail : bool;
  offsets : list nat
}.
Definition evenJ (z:bool) := if z then 0 else 1.
Definition evenVec (z:bool) (v:list nat) := if z then v++[4] else v.
Definition addEven z x s :=
  let d := (Z.of_nat x-2)%Z in
  ScanInfo (d+deltaH s) (Z.max 2 (minHead s-d)) (evenJ z+deltaJ s)
    (outTail s) (map (Nat.add (evenJ z)) (offsets s)).
Definition addPos x s :=
  let d := (Z.of_nat x-1)%Z in
  ScanInfo (d+deltaH s) (Z.max 1 (minHead s-d)) (deltaJ s)
    (outTail s) (offsets s++[0]).
Fixpoint rawScan (p:list op) (z odd:bool) : option scanInfo :=
  match p with
  | [] => Some (ScanInfo 0 0 0 z [])
  | ov x::t =>
    if odd then None else option_map (addEven z x) (rawScan t (negb z) (Nat.odd x))
  | op1 x::t =>
    if z then None else
    if odd then option_map (addPos x) (rawScan t false (Nat.odd x)) else None
  | _ => None
  end.

Definition realizesScan p h z v s :=
  exists h' w, follows p (State h z v) (State h' (outTail s) w) /\
    (Z.of_nat h'=Z.of_nat h+deltaH s)%Z /\
    vlevel (outTail s) w=vlevel z v+deltaJ s /\
    trail v (map (Nat.add (vlevel z v)) (offsets s)) w.

Lemma step_even_level : forall z v, 2<=vlevel z v ->
    vlevel (negb z) (evenVec z v)=vlevel z v+evenJ z.
Proof.
  intros [] v H; unfold vlevel,evenVec,evenJ in *; cbn [negb] in *.
  - rewrite length_app. cbn [length]. lia.
  - lia.
Qed.
Lemma append_even_trail : forall z v p w, trail (evenVec z v) p w -> trail v p w.
Proof.
  intros [] v p w T; [|exact T].
  replace p with (p++[]) by apply app_nil_r.
  eapply trail_join; [apply tr_pad,tr_nil|exact T].
Qed.
Lemma map_offsets : forall j d l, map (Nat.add j) (map (Nat.add d) l) =
    map (Nat.add (j+d)) l.
Proof. intros j d l. rewrite map_map. apply map_ext. intros x. lia. Qed.
Lemma scan_even : forall p h z v x s,
    Nat.even h=true -> 2<=h -> 2<=vlevel z v ->
    realizesScan p (h-2+x) (negb z) (evenVec z v) s ->
    realizesScan (ov x::p) h z v (addEven z x s).
Proof.
  intros p h z v x s H N L [h' [w [R [Y [J T]]]]].
  pose proof (step_even_level _ _ L) as D. rewrite D in J,T.
  exists h',w. cbn [addEven deltaH deltaJ outTail offsets].
  split.
  - eapply fol_cons; [apply ps_even; [lia|exact H]|exact R].
  - split; [lia|]. split; [lia|].
    rewrite map_offsets. eapply append_even_trail;exact T.
Qed.
Lemma scan_pos : forall p h v x s,
    Nat.odd h=true -> 2<=vlevel false v ->
    realizesScan p (h-1+x) false (f (vlevel false v) v) s ->
    realizesScan (op1 x::p) h false v (addPos x s).
Proof.
  intros p h v x s H L [h' [w [R [Y [J T]]]]].
  assert (D : vlevel false (f (vlevel false v) v)=vlevel false v).
  { unfold vlevel. rewrite f_length. lia. }
  rewrite D in J,T. exists h',w. cbn [addPos deltaH deltaJ outTail offsets].
  split.
  - eapply fol_cons; [apply ps_pos;exact H|exact R].
  - split.
    + apply Nat.odd_spec in H. destruct H as [n K]. lia.
    + split; [exact J|]. rewrite map_app. cbn [map]. rewrite Nat.add_0_r.
      eapply trail_join; [apply tr_call; [apply tr_nil|unfold vlevel in L |- *;lia]|exact T].
Qed.

Lemma odd_reentry : forall h a x, a<=h -> Nat.even a=Nat.even h ->
    Nat.odd (h-a+x)=Nat.odd x.
Proof.
  intros h a x H D. rewrite Nat.odd_add,<-Nat.negb_even,Nat.even_sub by exact H.
  rewrite D. destruct (Nat.even h);reflexivity.
Qed.

Lemma rawScan_ok : forall p z odd s h v,
  rawScan p z odd=Some s -> Nat.odd h=odd -> 2<=vlevel z v ->
  (minHead s<=Z.of_nat h)%Z -> realizesScan p h z v s.
Proof.
  induction p as [|[x|x| |] p I]; intros z odd s h v S0 O0 L H;
    cbn [rawScan] in S0; try discriminate.
  - injection S0 as <-. exists h,v. cbn [outTail deltaH deltaJ offsets map].
    split; [constructor|]. split; [lia|]. split; [lia|constructor].
  - destruct odd; [discriminate|].
    destruct (rawScan p (negb z) (Nat.odd x)) as [u|] eqn:J; [|discriminate].
    injection S0 as <-. cbn [addEven minHead] in H.
    pose proof (odd_false_even _ O0) as E.
    apply scan_even; [exact E|lia|exact L|].
    eapply I; [exact J| | |].
    + apply odd_reentry; [lia|rewrite E; reflexivity].
    + rewrite step_even_level by exact L. lia.
    + lia.
  - destruct z; [discriminate|]. destruct odd; [|discriminate].
    destruct (rawScan p false (Nat.odd x)) as [u|] eqn:J; [|discriminate].
    injection S0 as <-. cbn [addPos minHead] in H.
    apply scan_pos; [exact O0|exact L|].
    eapply I; [exact J| | |].
    + apply odd_reentry; [lia|rewrite <- (Nat.negb_odd h),O0;reflexivity].
    + unfold vlevel in L |- *. rewrite f_length. lia.
    + lia.
Qed.
