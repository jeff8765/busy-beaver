(** The finite checks supply these three kinds of transition. For a
    new opening we retain the two derivatives at the designated pivot.
    A regular passage retains the four columns from the common center
    and the input coordinates. The exit only needs a height bound. *)
From PairRepair Require Export Out.
From PairRound Require Export Revisit Model.
From PairReturn Require Pulse5.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque Nat.iter f big pulse Nat.pow evalR Z.pow Q0 factorM.
Theorem certified_five : long5.
Proof.
 intros j v A B. destruct (Pulse5.defect5 j v A B) as [m D].
 fold (raw j v) in D. rewrite D.
 assert (L:forall a b c:Z,(b | a+b*c-a)%Z) by (intros a b c;exists c;ring).
 apply L.
Qed.
Theorem certified_class : raw_class.
Proof. exact (class_from_depth certified_five). Qed.

Definition first_contract m ps :=
 exists F d,history first_route initial_env F /\
 executes ps blank_state d /\ focused F 3898 /\
 (3898<peak (layout m) (upto F))%N /\
 exists z, ready F (layout m) z d /\ coincides F (layout m) z (arrival m).
Definition bridge_contract m m' k ps :=
 forall w v c, boundary (layout m) w v c ->
 matches (outgoing m) v (state1 m) ->
 exists F d,history (jump_route k) (boundary_env w v (state1 m)) F /\
 executes ps c d /\ focused F k /\ (1<k<peak (layout m') (upto F))%N /\
 exists z,ready F (layout m') z d /\ coincides F (layout m') z (arrival m').
Definition regular_contract m ps :=
 forall w v c, boundary (layout m) w v c ->
 matches (required m) v (state0 m) ->
 exists F d z, executes ps c d /\
 ready F (layout m) z d /\ coincides F (layout m) z (cycle m) /\
 grows_once (size v) (size z) /\
 progress moving (jump_route (peak (layout m) (upto F))) (boundary_env w v (state0 m)) F.
Definition exit_contract m ps :=
 forall w v c, boundary (layout m) w v c ->
 matches (outgoing m) v (state1 m) ->
 exists d, executes ps c d /\ size v<remH (counters d) /\ flag (counters d)=true.

Definition good_arrival m k t :=
 match t with
 | Some b=>(k<?peak (layout m) (rank b))%N && match_bank (layout m) (arrival m) b
 | None=>false end.
Definition good_regular m k t :=
 match t with
 | Some b=>(1<?k)%N && (k=?peak (layout m) (rank b))%N && match_bank (layout m) (cycle m) b
 | None=>false end.
Definition good_exit t :=
 match t with Some b=>exit_bank b | None=>false end.
Print Assumptions certified_class.
