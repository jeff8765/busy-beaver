(** A certificate for the frequency of the extra two-step detour.
    The credit at a cut is the local value minus four times the
    number of ones on the left and once the number on the right. *)
From Detour Require Export DTable.
Set Default Goal Selector "!".
Local Open Scope nat_scope.

Definition tag q (l s r:Sym) : nat :=
  match q with
  | A => match r,s with S0,_ => 0 | S1,S0 => 5 | S1,S1 => 4 end
  | B => match s,r with S0,S0=>5 | S0,S1=>4 | S1,S0=>1 | S1,S1=>0 end
  | C => match s with S0=>6 | S1=>2 end
  | D => match s with S0=>6 | S1=>19 end
  | E => match r,s with S0,_ => 0 | S1,S0=>8 | S1,S1=>4 end
  | F => match r,s,l with
         | S1,S0,_=>15 | S1,S1,_=>8 | S0,_,S1=>0 | S0,S0,S0=>1 | S0,S1,S0=>5 end
  | G => match s,l with S0,S0=>13 | S0,S1=>10 | S1,_=>12 end
  | stH => match s with S0=>3 | S1=>0 end
  end.
Definition value (c:config) :=
  match c with (q,(l,s,r)) => tag q (Streams.hd l) s (Streams.hd r) end.

(** D is entered from F0, and H from B1. Both transitions write 1. *)
Definition marked_side (c:config) :=
    invariant c /\ match c with (stH,(_,_,r))=>Streams.hd r=S1 | _=>True end.
Lemma mark_step : forall c d, c -[gm]-> d -> marked_side d.
Proof.
  intros c d H. split;[apply (preserve _ _ H)|].
  destruct H as [q q' s b l r T|q q' s b l r T];
    destruct q,s;cbn [gm] in T;inversion T;subst;try exact I;reflexivity.
Qed.
Lemma left_rate : forall q s q' w l r,
    gm (q,s)=Some (w,L,q') -> marked_side (q,(l,s,r)) ->
    value (q,(l,s,r))+1+sym_val w <=
      value (q',move_left (l,w,r))+4*sym_val (Streams.hd l)+19*extra (q,(l,s,r)).
Proof.
  intros q s q' w [x [y l]] [z r] T [U V].
  destruct q,s; cbn [gm] in T;inversion T;subst;
    destruct x,y,z;try discriminate;apply Nat.leb_le;reflexivity.
Qed.
Lemma right_rate : forall q s q' w l r,
    gm (q,s)=Some (w,R,q') -> marked_side (q,(l,s,r)) ->
    value (q,(l,s,r))+1+4*sym_val w <=
      value (q',move_right (l,w,r))+sym_val (Streams.hd r)+19*extra (q,(l,s,r)).
Proof.
  intros q s q' w [x l] [y [z r]] T [U V].
  destruct q,s; cbn [gm] in T;inversion T;subst;
    destruct x,y,z;try discriminate;apply Nat.leb_le;reflexivity.
Qed.

Definition tally (l:side) n := exists a:list Sym, l=a *> blank /\ count1 a=n.
Definition sides (c:config) a b :=
  match c with (_, (l,_,r)) => tally l a /\ tally r b end.
Lemma count_push : forall s l a, tally l a -> tally (s >> l) (sym_val s+a).
Proof. intros s l a [v [-> <-]]. exists (s::v). split;reflexivity. Qed.
Lemma count_pop : forall l a, tally l a ->
   exists k, tally (Streams.tl l) k /\ a=sym_val (Streams.hd l)+k.
Proof.
  intros l a [[|s v] [-> <-]].
  - exists 0. split;[exists ([]:list Sym);split;reflexivity|reflexivity].
  - exists (count1 v). split;[exists v;split;reflexivity|reflexivity].
Qed.
Lemma rate : forall c d a b, c -[gm]-> d -> marked_side c -> sides c a b ->
  exists i j, sides d i j /\ value c+1+4*i+j<=value d+4*a+b+19*extra c.
Proof.
  intros c d a b H M N. destruct H as [q q' s w l r T|q q' s w l r T];
    destruct N as [U V].
  - destruct (count_pop _ _ U) as [k [K E]].
    exists k,(sym_val w+b). split; [split;[exact K|apply count_push,V]|].
    pose proof (left_rate q s q' w l r T M). lia.
  - destruct (count_pop _ _ V) as [k [K E]].
    exists (sym_val w+a),k. split; [split;[apply count_push,U|exact K]|].
    pose proof (right_rate q s q' w l r T M). lia.
Qed.

Lemma counted_simulation : forall n c d, c -[gm]->> n / d ->
    forall a b, marked_side c -> sides c a b ->
    exists i j k, sides d i j /\ k<=n /\
      value c+n+4*i+j<=value d+4*a+b+19*k /\
      embed c -[dm]->> (n+2*k) / embed d.
Proof.
  intros n c d H. induction H as [c|n c p d J R IH];intros a b M T.
  - exists a,b,0. split;[exact T|]. split;[lia|]. split;[lia|constructor].
  - destruct (rate _ _ _ _ J M T) as [u [v [W L0]]].
    destruct (IH _ _ (mark_step _ _ J) W) as (i & j & k & Z0 & K & V & P0).
    assert (E:extra c<=1) by (destruct c as [[] [[l []] r]];cbn [extra];lia).
    exists i,j,(extra c+k). split;[exact Z0|]. split;[lia|]. split;[lia|].
    replace (S n+2*(extra c+k)) with (1+2*extra c+(n+2*k)) by lia.
    eapply multistep_trans; [exact (simulate_step _ _ (proj1 M) J)|exact P0].
Qed.
