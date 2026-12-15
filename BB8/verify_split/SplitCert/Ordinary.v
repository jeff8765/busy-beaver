(** Partition one unrepeated block at W folds and zero-tail events.
    The checked expansion of each segment must consume the input script. *)
From SplitCert Require Export Accelerate Driver Dip.
Set Default Goal Selector "!".
Open Scope nat_scope.

Inductive part :=
| fold_part | one_part | two_part | straight (p:list op).
Definition instructions a :=
 match a with
 | fold_part=>[ow]
 | one_part=>reset
 | two_part=>double_reset
 | straight p=>p
 end.
Definition do_part a (x:table) (m:list lin) :=
 match a with
 | fold_part=>foldW x m
 | one_part=>reset_any x m
 | two_part=>double_try x m
 | straight p=>option_map (fun y=>(y,m)) (regular p x (lit 1))
 end.
Lemma do_part_ok : forall a x m y n l b, honest x l b -> do_part a x m=Some(y,n) ->
 exists t s, honest y t s /\ vals t n=vals l m /\ follows (instructions a) b s.
Proof.
 intros [| | |p] x m y n l b M R.
 - exact (foldW_ok _ _ _ _ _ _ M R).
 - exact (reset_any_ok _ _ _ _ _ _ M R).
 - exact (double_ok _ _ _ _ _ _ M R).
 - cbn [do_part] in R. destruct (regular p x (lit 1)) as [u|] eqn:E;[|discriminate].
   inversion R;subst.
   destruct (regular_ok _ _ _ _ _ _ 1 M ltac:(lia) (lit_ok l 1) E) as [s [D T]].
   exists l,s. split;[assumption|]. split;[reflexivity|].
   inversion T;subst. match goal with N:times _ 0 _ _ |- _ => inversion N;subst;assumption end.
Qed.

Fixpoint span_regular (p:list op) : list op*list op :=
 match p with
 | (ov _ as a)::t | (op1 _ as a)::t =>
   let '(u,w):=span_regular t in (a::u,w)
 | _=>([],p)
 end.
Definition next_part p x :=
 match p with
 | ow::t=>(fold_part,t)
 | oz::op1 1::op1 0::t =>
   match t with
   | ov 3::oz::op1 1::op1 0::w =>
     if boost x && ready_zero x then (two_part,w) else (one_part,t)
   | _=>(one_part,t)
   end
 | _=>let '(u,w):=span_regular p in (straight u,w)
 end.

Fixpoint replay_parts (fuel:nat) (p:list op) (x:table) (m:list lin) : option (table*list lin) :=
 match p with
 | []=>Some(x,m)
 | _=>
   match fuel with
   | 0=>None
   | S f=>
      let '(a,t):=next_part p x in
      if same_ops p (instructions a++t) then
        match do_part a x m with
        | None=>None
        | Some(y,n)=>replay_parts f t y n
        end
      else None
   end
 end.
Lemma replay_parts_ok : forall fuel p x m y n l b,
 honest x l b -> replay_parts fuel p x m=Some (y,n) ->
 exists t s, honest y t s /\ vals t n=vals l m /\ follows p b s.
Proof.
 induction fuel;intros [|a p] x m y n l b M R;cbn [replay_parts] in R.
 - inversion R;subst. exists l,b;split;[exact M|split;[reflexivity|constructor]].
 - discriminate.
 - inversion R;subst. exists l,b;split;[exact M|split;[reflexivity|constructor]].
 -
 destruct (next_part _ _) as [c t] eqn:G.
 destruct (same_ops _ _) eqn:E;[|discriminate].
 destruct (do_part _ _ _) as [[u v]|] eqn:D;[|discriminate].
 destruct (do_part_ok _ _ _ _ _ _ _ M D) as [l0 [b0 [U [V P]]]].
 destruct (IHfuel t _ _ _ _ _ _ U R) as [f [s [I [J T]]]].
 exists f,s. split;[exact I|]. split;[congruence|].
 rewrite (same_ops_ok _ _ E). exact (follows_cat _ _ _ _ _ P T).
Qed.

Definition ordinary p := replay_parts (length p) p.
Definition machine := Engine table size regH ordinary accelerate.
Theorem sound_machine : sound machine honest.
Proof.
 constructor;[exact honest_info| |exact accelerate_ok].
 intros p x m y n l b M R. exact (replay_parts_ok (length p) p x m y n l b M R).
Qed.
