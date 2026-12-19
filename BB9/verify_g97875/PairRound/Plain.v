(** Checked summaries of stretches with no pops. The visit count is
    allowed to be zero, one, or larger on an unrepeated stretch. *)
From PairRound Require Export Ledger.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque Nat.iter f big pulse Nat.pow evalR.

Definition after_calls (p:list nat) x d a b w : Prop :=
  match p with
  | []=>kept x d a b w
  | [k]=>kept x 2 (decremented b) (stored k 4) w
  | k::l::_=>kept x 2 (stored l 6) (stored k 4) w
  end.
Lemma trail_kept v p w x d a b :
  trail v p w -> kept x d a b v -> Forall (le 5) p -> after_calls p x d a b w.
Proof.
  intros T H. induction T as [|p w _ I|p w k _ I L];intro G.
  - exact H.
  - specialize (I G). destruct p as [|m [|n p]];apply kept_pad;exact I.
  - inversion G as [|? ? K F];subst. specialize (I F).
    destruct p as [|m [|n p]];exact (kept_call _ _ _ _ _ _ I K).
Qed.
Definition level_ok j (p:list nat) :=
  match p with []=>True | _=>5<=j+last p 0 end.
Lemma sorted_last (p:list nat) : StronglySorted ge p -> level_ok 0 p -> Forall (le 5) p.
Proof.
  intro T. induction T as [|h p T I R];intro G;[constructor|].
  destruct p as [|a p].
  - constructor;[exact G|constructor].
  - specialize (I G). constructor;[|exact I]. inversion I. inversion R. lia.
Qed.
Lemma listed j ps : level_ok j ps -> StronglySorted ge (map (Nat.add j) ps) ->
 Forall (le 5) (map (Nat.add j) ps).
Proof.
  intros G T. apply sorted_last;[exact T|].
  destruct ps as [|h t];[exact I|].
  change (5<=last (map (Nat.add j) (h::t)) 0).
  rewrite last_offset by discriminate. exact G.
Qed.
Lemma local_scan p s odd h z v x d a b j :
  kept x d a b v -> j=vlevel z v ->
  rawScan p z odd=Some s -> Nat.odd h=odd -> (minHead s<=Z.of_nat h)%Z ->
  level_ok j (offsets s) ->
  exists h' w, follows p (State h z v) (State h' (outTail s) w) /\
    (Z.of_nat h'=Z.of_nat h+deltaH s)%Z /\
    vlevel (outTail s) w=j+deltaJ s /\
    after_calls (map (Nat.add j) (offsets s)) x d a b w.
Proof.
  intros H -> U O B Y. pose proof (kept_len _ _ _ _ _ H) as L.
  destruct (rawScan_ok _ _ _ _ h v U O ltac:(unfold vlevel;destruct z;lia) B)
      as (h' & w & F & A & J & T).
  exists h',w. split;[exact F|]. split;[exact A|]. split;[exact J|].
  exact (trail_kept _ _ _ _ _ _ _ T H (listed _ _ Y (trail_sorted _ _ _ T))).
Qed.

Definition first_ok j s :=
  match visits s with None=>True | Some i=>5<=j+initial i end.
Definition final_tags j s q x d a b w :=
  match visits s with
  | None=>kept x d a b w
  | Some i=>
    let h:=j+(q-1)*gainJ s in
    kept x 2 (stored (h+penult i) 6) (stored (h+latest i) 4) w
  end.
Lemma regular_script p s odd h z v x d a b j q :
  kept x d a b v -> j=vlevel z v ->
  inspect p z odd=Some s -> Nat.odd h=odd ->
  1<=q -> repeatable z s=true ->
  (needH s<=Z.of_nat h)%Z ->
  (needH s<=Z.of_nat h + Z.of_nat (q-1)*gainH s)%Z ->
  first_ok j s ->
  exists h' w, times (follows p) q (State h z v) (State h' (endZ s) w) /\
   (Z.of_nat h'=Z.of_nat h+Z.of_nat q*gainH s)%Z /\
   vlevel (endZ s) w=j+q*gainJ s /\ final_tags j s q x d a b w.
Proof.
  intros H -> U O Q R B C Y. pose proof (kept_len _ _ _ _ _ H) as L.
  destruct (regular_checked p z odd s h v q U O ltac:(unfold vlevel;destruct z;lia)
      Q (or_intror R) B C) as (h' & w & t & F & A & J & T & E).
  exists h',w. split;[exact F|]. split;[exact A|]. split;[exact J|].
  unfold final_tags,first_ok,accounts in *. destruct (visits s) as [i|].
  - cbn zeta in E. destruct E as (p' & E & M & S). subst t.
    exact (trail_kept _ _ _ _ _ _ _ T H (sorted_last _ S ltac:(unfold level_ok;exact (eq_ind_r (fun l=>5<=l) Y M)))).
  - subst t. exact (trail_kept _ _ _ _ _ _ _ T H (Forall_nil _)).
Qed.

Lemma lower_pop x d a v j c z :
  kept x (S d) (stored j c) a v ->
  exists u w, source x j u /\ kept (raw j u) d a unseen w /\
    vlevel z v=vlevel z w+1 /\
    pulse_step ow (State 0 z v) (State (raw j u-(2*j+c)) z w).
Proof.
  intros H. destruct v as [|h w];[pose proof (kept_len _ _ _ _ _ H);cbn in H0;lia|].
  destruct (kept_pop _ _ _ _ _ _ _ H) as (u & S & E & K).
  pose proof (kept_len _ _ _ _ _ K) as L.
  exists u,w. split;[exact S|]. split;[exact K|]. split.
  - unfold vlevel. destruct z;cbn [length];lia.
  - rewrite E. replace (h+2*j+c-(2*j+c)) with h by lia.
    apply ps_fold. intro Z0. subst w. cbn in L. lia.
Qed.
Lemma lower_reset x d a v j c h l :
  kept x (S d) (stored j c) a v -> Nat.odd h=true -> length v=l+1 -> 5<=l ->
  exists u w, source x j u /\
    kept (raw j u) 2 (stored l 6) (stored l 4) w /\ length w=l+1 /\
    pulse_step oz (State h true v) (State (raw j u-(2*j+c+1)) false w).
Proof.
  intros H O L J. destruct v as [|r w];[cbn in L;lia|]. cbn [length] in L.
  assert (L0:length w=l) by lia. subst l.
  destruct (kept_pop _ _ _ _ _ _ _ H) as (u & S & E & K).
  pose proof (Nat.odd_spec h) as F. apply F in O as D. destruct D as [t D].
  exists u,(Nat.iter (h+1) (f (length w)) (w++[4])).
  split;[exact S|]. split.
  - apply kept_many with d a unseen;[apply kept_pad,K|exact J|lia].
  - split.
    + rewrite Nat.add_1_r,Nat.iter_succ,f_length. reflexivity.
    + rewrite E. replace (r+2*length w+c-(2*length w+c+1)) with (r-1) by lia.
      replace (r+2*j+c-(2*j+c+1)) with (r-1) by lia. apply ps_zero,O.
Qed.
Print Assumptions regular_script.
Print Assumptions lower_reset.
