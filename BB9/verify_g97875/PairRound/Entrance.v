(** Initialize a recurring shape with four separate coordinate
    differences. The first marker carries only a lower bound. *)
From PairRound Require Export Shape Refresh.
Set Default Goal Selector "!".
Open Scope Z_scope.
Local Opaque Nat.iter f big pulse Nat.pow evalR Z.pow Q0 factorM.

Definition entry_registers f (p:prec) (b:values) :=
 let z:=fun i=>high (b i) (shape_box f 1 i) p (basis_row (measured_axis i)) in
 Bank 1 (Store (lit 0) false (z axJ) 2 (live (z axA) 6) (live (z axB) 4))
   (least_count (lit 105)::
     if markerX f then [exact_count (plusC (z axX) (-15))] else []).
Definition position (v b:values) (y:args) :=
 forall i,y (measured_axis i)=v i-b i.
Definition boundary_env w v b := Env 1 w (fun _ y=>position v b y).
Definition matches p (v b:values) := forall i, congr p (v i) (b i).
Definition initial_values (v b:values) q :=
 prepend (q-Q0) (prepend (v axX-b axX)
  (prepend (v axJ-b axJ) (prepend (v axB-b axB)
    (prepend (v axA-b axA) (fun _=>0))))).
Lemma initial_position v b q : position v b (initial_values v b q).
Proof. intros []; reflexivity. Qed.
Lemma initial_integral v b q p :
 matches p v b -> contains prim p=true -> congr prim q Q0 ->
 integral p (initial_values v b q).
Proof.
 intros X C D. assert (B:forall i,(amount p | v i-b i)).
 { intro i. specialize (X i). unfold congr,fits in X. rewrite Z.mul_1_l in X. exact X. }
 intros [|[|[|[|[|i]]]]].
 - pose proof (fits_lose 1 _ _ _ D C) as T. unfold fits in T. rewrite Z.mul_1_l in T. exact T.
 - exact (B axX).
 - exact (B axJ).
 - exact (B axB).
 - exact (B axA).
 - apply Z.divide_0_r.
Qed.
Lemma ready_boundary p v b w :
 matches p v b -> contains prim p=true -> ready_for (boundary_env w v b) p.
Proof.
 intros X C q D. exists (initial_values v b q).
 split;[exact (initial_position _ _ _)|]. split;[reflexivity|].
 exact (initial_integral v b q p X C D).
Qed.

Definition entry_value f p (b:values) i :=
 high (b i) (shape_box f 1 i) p (basis_row (measured_axis i)).
Lemma entry_value_ok f p b i w v c :
 boundary f w v c -> matches p v b -> (i=axX -> markerX f=true) ->
 represents (boundary_env w v b) (entry_value f p b i) (v i).
Proof.
 intros B D L. split.
 - pose proof (bd_size B i) as G. unfold boxed in G. destruct i;
      try rewrite L in G by reflexivity; exact G.
 - split;[exact (D i)|]. intros H y P.
   rewrite basis_dot,(P i),Z.sub_diag. apply fits_zero.
Qed.
Lemma entry_ok f w v c p b :
 boundary f w v c -> matches p v b ->
 realizes (boundary_env w v b) (entry_registers f p b) c.
Proof.
 intros B D. pose proof (bd_order B) as A.
 assert (Y:healthy (boundary_env w v b)) by exact A.
 split;[exact Y|]. split;[reflexivity|]. split.
 - split;[rewrite (bd_zero B);reflexivity|]. split;[symmetry;apply (bd_flag B)|].
   split.
   + unfold natural. rewrite (bd_flag B),<-(bd_level B).
     exact (entry_value_ok f p b axJ _ _ _ B D ltac:(discriminate)).
   + destruct (bd_desc B) as (a & z & J & K & R).
     exists (stored a 6),(stored z 4). split.
     * split;[|reflexivity]. unfold natural; rewrite <-J.
       exact (entry_value_ok f p b axA _ _ _ B D ltac:(discriminate)).
     * split;[|exact R]. split;[|reflexivity]. unfold natural;rewrite <-K.
       exact (entry_value_ok f p b axB _ _ _ B D ltac:(discriminate)).
 - split;[|exact (bd_safe B)].
   destruct (bd_mark B) as (z & G & M). rewrite M.
   unfold entry_registers;cbn [fields]. destruct (markerX f) eqn:X;
   (constructor;[exists 105;split;[reflexivity|assumption]|]); [|constructor].
     constructor;[|constructor].
     replace (v axX-15) with (v axX+ -15) by ring.
     exact (plus_ok _ _ _ (-15) Y (entry_value_ok f p b axX _ _ _ B D ltac:(auto))).
Qed.
Lemma moving_values u w v b F H q :
 progress moving u (boundary_env w v b) F ->
 centered F 1 H q -> cond F H (initial_values v b q).
Proof.
 intros P C. eapply moving_input;[exact P|exact (initial_position v b q)|reflexivity|exact C].
Qed.
Print Assumptions entry_ok.
