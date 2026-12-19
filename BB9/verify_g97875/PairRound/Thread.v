(** Finite induction over an arbitrary return count. Keep a concrete
    register state and an exposure table together at each boundary. *)
From PairRound Require Export Policy.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque Nat.iter f big pulse Nat.pow evalR Z.pow Q0 factorM.

Lemma finite_path {A:Type} (R:A->A->Prop) (n:nat) (P:nat->A->Prop) x :
 (forall i u,i<n -> P i u -> exists v,R u v /\ P (S i) v) ->
 P 0 x ->
 exists a:nat->A,a 0=x /\ P n (a n) /\ forall i,i<n -> R (a i) (a (S i)).
Proof.
 revert P x. induction n as [|n IH];intros P x D H.
 - exists (fun _:nat=>x). split;[reflexivity|]. split;[exact H|lia].
 - destruct (D 0 x ltac:(lia) H) as (y & U & H0).
   destruct (IH (fun i=>P (S i)) y (fun i u L=>D (S i) u ltac:(lia)) H0)
      as (a & E & W & T).
   exists (fun i=>match i with O=>x|S j=>a j end).
   split;[reflexivity|]. split;[exact W|].
   intros [|i] L;[rewrite E;exact U|apply T;lia].
Qed.

Definition point_state := (registers*values)%type.
Definition follows_once ps (x y:point_state) :=
 executes ps (fst x) (fst y) /\ grows_once (size (snd x)) (size (snd y)).
Definition admissible m k (g:nat->values->Prop) i (x:point_state) :=
 g i (snd x) /\
 exists w,boundary (layout m) w (snd x) (fst x) /\ k<=w 1%N.
Lemma ordinary_return m k X n g ps i x :
 regular_contract m ps -> policy m k X n g ->
 i<n -> admissible m k g i x ->
 exists y,follows_once ps x y /\ admissible m k g (S i) y.
Proof.
 intros R P L (I0 & w & B & U).
 destruct (R _ _ _ B (regular_ready P i _ L I0)) as (F & d & z & V & Y & C & T & H).
 destruct (from_regular _ _ _ _ _ _ _ (synchronized P) U H C) as [A K].
 exists (d,z). split;[split;[exact V|exact T]|].
 split;[exact (advance P i _ _ L I0 A)|].
 exists (reline (table F) (layout m) (upto F)). split;[exact Y|].
 rewrite reline_last. exact K.
Qed.

Lemma finish_many m k X n g ps c w v :
 regular_contract m ps -> policy m k X n g ->
 entered m k X v -> boundary (layout m) w v c -> k<=w 1%N ->
 exists a d, a 0=size v /\ grows_by_returns n a /\ 161<a n /\
   times (executes ps) n c d /\ finished m (a n) d.
Proof.
 intros R P I0 B U.
 assert (H:admissible m k g 0 (c,v)).
 { split;[exact (at_entry P _ I0)|]. exists w;split;assumption. }
 destruct (finite_path (follows_once ps) n (admissible m k g) (c,v)
            (fun i x=>ordinary_return _ _ _ _ _ _ _ _ R P) H)
    as (a & E & (G & t & J & _) & T).
 destruct (growth_chain ps n a T) as [Y X0].
 exists (fun i=>size (snd (a i))),(fst (a n)).
 split;[rewrite E;reflexivity|]. split;[exact X0|].
 split;[exact (proj1 (bd_bound _ _ _ _ J))|].
 split;[rewrite E in Y;exact Y|].
 exists t,(snd (a n)). split;[exact J|]. split;[exact (exceptional_ready P _ G)|reflexivity].
Qed.
Print Assumptions finish_many.
