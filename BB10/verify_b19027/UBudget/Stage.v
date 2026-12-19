(** The pivot of each round is tied to the actual second live
    entry of the vector. Its size bounds the number of ordinary
    returns before the next exceptional passage. *)
From UBudget Require Export Scale.
From UBudget Require Import Itinerary.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque f evalR fin_fgh Nat.iter omega Nat.pow big raw coins.

Definition affordable q c := forall s, batchBound<=s -> limited both s s c -> q<=s.

Lemma col_bound s t : 4<=s -> below s t -> col2 t<=s.
Proof.
 intros L V. unfold col2. apply below_hd4;[assumption|].
 destruct t;[constructor|inversion V;assumption].
Qed.

Lemma bd_pays f0 w v c : boundary f0 w v c -> affordable (size v) c.
Proof.
 intros H s L (_ & [_ B] & _).
 pose proof batchMin as M. pose proof (col_bound s _ ltac:(lia) B) as C.
 destruct (bd_desc H) as (a & b & A & R & _ & _ & u & y & _ & P & _).
 change (exists t, source u b t /\ raw b t=y /\ col2 (vec (counters c))+2*b+4=y) in P.
 destruct P as (t & J & K0 & D).
 pose proof (raw_small _ _ (src_level J) (src_input J)) as X.
 pose proof (raw_convert b t ltac:(pose proof (src_level J);lia)) as Y.
 unfold size. rewrite R,Nat2Z.id. lia.
Qed.
Lemma pivot_pays loss off q x j t f0 w v c :
 1<=loss -> source x j t -> K j t=loss*q+off -> raw j t<size v ->
 boundary f0 w v c -> affordable q c.
Proof.
 intros L H Y U V s B D. pose proof (bd_pays _ _ _ _ V s B D).
 pose proof (src_bound _ _ _ H). nia.
Qed.

Lemma iter_payment n k x c : 2<=x -> n+k<=x ->
 paid (Nat.iter n omega (Nat.iter k omega x)) c -> paid (diagonal x) c.
Proof.
 intros X L T. rewrite <-itplus in T. eapply paid_up;[|exact T].
 unfold diagonal. eapply Nat.le_trans;[apply Nat.le_add_r|].
 exact (it_mono _ omega_steep (n+k) x x ltac:(lia) L).
Qed.
Local Transparent coins.
Lemma starting_price k ns ps c :
 length ns+k <= 600 -> paid (coins k) blank_state ->
 partition_ok ns ps=true -> executes ps blank_state c ->
 paid (diagonal 600) c.
Proof.
 intros L I P E.
 apply (iter_payment (length ns) k 600 c ltac:(lia) L).
 exact (partition_budget ns ps blank_state c (coins k) P I E).
Qed.
Lemma opening_cost ps c :
 partition_ok groups ps=true -> executes ps blank_state c ->
 paid (diagonal 600) c.
Proof.
 exact (starting_price 7 groups ps c ltac:(rewrite groups_length;lia) initial_pay).
Qed.

Lemma round_budget ps qs q c d e x :
 route_ok ps=true -> route_ok qs=true ->
 affordable q c -> times (executes ps) q c d -> executes qs d e ->
 paid x c -> paid (diagonal x) e.
Proof.
 unfold route_ok. rewrite !andb_true_iff.
 intros [P0 A] [Q0 B] L R E H.
 apply smallN_ok in P0,Q0.
 pose proof (copies_budget _ _ _ _ _ A H R) as K.
 pose proof (list_budget _ _ _ _ B K E) as T.
 destruct H as (s & S0 & X & W). pose proof (L _ S0 W) as U.
 pose proof batchMin as M. pose proof (square_budget s ltac:(lia)) as F.
 pose proof (pad_f 2 4 s ltac:(lia) ltac:(lia)).
 pose proof (Nat.mul_le_mono q s (length ps) s U ltac:(lia)).
 assert (D:length qs + q*length ps<=x) by nia.
 rewrite <-itplus in T. eapply paid_up;[|exact T]. unfold diagonal.
 eapply Nat.le_trans;[apply Nat.le_add_r|].
 exact (it_mono _ omega_steep _ _ x ltac:(nia) D).
Qed.
Print Assumptions opening_cost.
Print Assumptions round_budget.
