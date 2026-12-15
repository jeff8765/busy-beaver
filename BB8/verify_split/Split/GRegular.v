(** Compress an inspected script to the information needed at the next
    exposure. A lone visit would require one more saved coordinate and
    is deliberately rejected. Every accepted loop is proved for all q. *)
From Split Require Export GScan.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition summarizeScan (r:scanInfo) :=
  let answer := fun a =>
    Some (Slope (deltaH r) (minHead r) (deltaJ r) (outTail r) a) in
  match offsets r with
  | [] => answer None
  | [_] => None
  | x::y::_ => answer (Some (Sites (last (offsets r) 0) y x))
  end.
Definition inspect (p:list op) (z odd:bool) : option slope :=
  match rawScan p z odd with
  | None => None
  | Some r => summarizeScan r
  end.
Lemma summary_need : forall r s, summarizeScan r=Some s -> minHead r=needH s.
Proof.
  intros [d n j t [|x [|y a]]] s H; try discriminate; injection H as <-; reflexivity.
Qed.
Lemma summary_accounts : forall r s j, summarizeScan r=Some s ->
    StronglySorted ge (map (Nat.add j) (offsets r)) ->
    accounts s j 1 (map (Nat.add j) (offsets r)).
Proof.
  intros [d n k t [|x [|y a]]] s j H K; try discriminate; injection H as <-.
  - reflexivity.
  - unfold accounts. cbn [visits initial latest penult gainJ offsets].
    replace (j+(1-1)*k) with j by lia.
    exists (map (Nat.add j) a). split; [reflexivity|].
    split; [apply last_offset;discriminate|exact K].
Qed.

Lemma inspect_once : forall p z odd s h v,
  inspect p z odd=Some s -> Nat.odd h=odd -> 2<=vlevel z v ->
  (needH s<=Z.of_nat h)%Z ->
  exists h' w p',
   follows p (State h z v) (State h' (endZ s) w) /\
   (Z.of_nat h'=Z.of_nat h+gainH s)%Z /\
   vlevel (endZ s) w=vlevel z v+gainJ s /\
   trail v p' w /\ accounts s (vlevel z v) 1 p'.
Proof.
  intros p z odd s h v E O0 J H.
  unfold inspect in E. destruct (rawScan p z odd) as [r|] eqn:R; [|discriminate].
  rewrite <- (summary_need _ _ E) in H.
  destruct (rawScan_ok _ _ _ _ _ _ R O0 J H) as [h' [w [F [D [L T]]]]].
  pose proof (summary_accounts _ _ _ E (trail_sorted _ _ _ T)) as K.
  exists h',w,(map (Nat.add (vlevel z v)) (offsets r)).
  destruct r as [d n k t [|x [|y a]]]; try discriminate;
    injection E as <-; repeat split; assumption.
Qed.

Lemma ramp_next : forall n h d q,
    (1<=q)%nat -> (n<=h)%Z -> (n<=h+Z.of_nat q*d)%Z -> (n<=h+d)%Z.
Proof.
  intros n h d q L A B. destruct (Z_le_gt_dec 0 d); nia.
Qed.
Theorem regular_checked : forall p z odd s h v q,
  inspect p z odd=Some s ->
  Nat.odd h=odd -> 2<=vlevel z v ->
  1<=q -> (q=1 \/ repeatable z s=true) ->
  (needH s<=Z.of_nat h)%Z ->
  (needH s<=Z.of_nat h + Z.of_nat (q-1)*gainH s)%Z ->
  exists h' w p',
   times (follows p) q (State h z v) (State h' (endZ s) w) /\
   (Z.of_nat h'=Z.of_nat h+Z.of_nat q*gainH s)%Z /\
   vlevel (endZ s) w=vlevel z v+q*gainJ s /\
   trail v p' w /\ accounts s (vlevel z v) q p'.
Proof.
  intros p z odd s h v q. revert h v.
  induction q as [|q I]; intros h v E O0 J L R0 A B; [lia|].
  destruct (inspect_once _ _ _ _ _ _ E O0 J A) as [k [u [a [F [D [J1 [T U]]]]]]].
  destruct (Nat.eq_dec q 0) as [Q0|Q0].
  - subst q. exists k,u,a. split.
    + eapply ti_cons; [exact F|constructor].
    + split; [lia|]. split; [lia|]. split; [exact T|exact U].
  - assert (Q : 1<=q) by lia.
    assert (R1 : repeatable z s=true) by (destruct R0; [lia|assumption]).
    pose proof R1 as R2. unfold repeatable in R2. apply andb_true_iff in R2 as [Z0 D0].
    pose proof (proj1 (Bool.eqb_true_iff _ _) Z0) as Z1.
    rewrite <- Z1 in F,J1.
    assert (O1 : Nat.odd k=odd) by (rewrite (odd_kept _ _ _ D0 D);exact O0).
    assert (J2 : 2<=vlevel z u) by lia.
    replace (S q-1) with q in B by lia.
    assert (B1 : (needH s<=Z.of_nat k)%Z).
    { rewrite D. exact (ramp_next _ _ _ q Q A B). }
    assert (B2 : (needH s<=Z.of_nat k+Z.of_nat (q-1)*gainH s)%Z).
    { rewrite D,Nat2Z.inj_sub by lia. nia. }
    destruct (I k u E O1 J2 Q (or_intror R1) B1 B2)
      as [h' [w [b [F' [D' [J' [T' U']]]]]]].
    pose proof (trail_join _ _ _ _ _ T T') as K.
    exists h',w,(b++a). split.
    + eapply ti_cons; [exact F|exact F'].
    + split.
      * rewrite Nat2Z.inj_succ. nia.
      * split; [nia|]. split; [exact K|].
        apply accounts_append; [exact Q|exact U|rewrite <-J1;exact U'|].
        exact (trail_sorted _ _ _ K).
Qed.
Print Assumptions regular_checked.
