(** What the interpreter records about the sequence of exposures.
    The same interpreter handles an initial stretch without derivatives,
    the short suffix which remembers a specific pivotal exposure, and
    an ordinary return with a derivative for each incoming coordinate. *)
From URound Require Export Calc.
From UReturn Require Export PulseConstants.
Set Default Goal Selector "!".
Open Scope Z_scope.
Local Opaque Nat.iter f big pulse Nat.pow evalR factorM Q0.

(** A wide entry uses its own common residue. Its congruence is
    proved for every permitted exposure, including those hidden by a loop. *)
Definition certifies (p:prec) (c:Z) := forall x j v,
 (base<=x)%nat -> source x j v -> congr p (Z.of_nat (raw j v)) c.
Inductive style := dormant | moving | focus (k:N)
 | wide (p:prec) (c:Z) (w:certifies p c).
Definition precision_of m := match m with wide p _ _=>p | _=>prim end.
Definition residue_of m := match m with wide _ c _=>c | _=>Q0 end.
Definition raw_row m i :=
 match m with
 | dormant | wide _ _ _ => []
 | moving => [factorM]
 | focus k=>
   match N.compare i k with
   | Eq=>[factorM;factorM]
   | Gt=>[factorM]
   | Lt=>basis_row (2+N.to_nat (k-i))%nat
   end
 end.
Inductive request := skip | link (i:N) | leap (i:N).
Definition schedule := N->request.
Definition wanted d (w:line) n (j:nat) :=
 match d with
 | skip=>True
 | link i=>(i<=n)%N /\ (w i<=4*(2*j+6))%nat
 | leap i=>(i<=n)%N /\ (w i+2<=j)%nat
 end.
Definition asks d t :=
 match d,t with
 | skip,_=>true
 | link i,high _ s _ _=>
   ((i<?point s)%N && (1<=?lo s)) ||
   ((i<=?point s)%N && (unitB<=?8*lo s))
 | leap i,high _ s _ _=>(i<?point s)%N && (1<=?lo s)
 | _,_=>false
 end.

Local Transparent scaleB.
Lemma separation : 4*unitB<=scaleB.
Proof. unfold unitB,scaleB. vm_compute. discriminate. Qed.
Local Opaque scaleB unitB.
Lemma higher n w s x i :
 ordered n w -> covers n w s x -> (i<point s)%N -> 1<=lo s ->
 (i<=n)%N /\ weight w i+2<=x.
Proof.
 intros A [B [C D]] G J.
 split;[lia|]. pose proof (ord_strict A i (point s) ltac:(lia)).
 pose proof (weight_large n w i A ltac:(lia)).
 pose proof (weight_pos w (point s)).
 pose proof unit_pos. pose proof separation. unfold weight in *. nia.
Qed.
Lemma at_eighth n w s x i :
 ordered n w -> covers n w s x -> (i<=point s)%N -> unitB<=8*lo s ->
 (i<=n)%N /\ weight w i<=8*x.
Proof.
 intros A [B [C D]] G J. split;[lia|].
 pose proof (ord_le n w i (point s) A ltac:(lia)).
 pose proof (weight_pos w (point s)). pose proof unit_pos. unfold weight in *. nia.
Qed.
Lemma asks_ok E d t j :
 healthy E -> natural E t j -> asks d t=true -> wanted d (table E) (upto E) j.
Proof.
 intros A B U. destruct d as [|i|i]; [exact I| |];
 destruct t as [c|c s p r]; try discriminate; destruct B as [D _];
 cbn [asks] in U; cbn [wanted].
 - rewrite orb_true_iff,!andb_true_iff,N.ltb_lt,N.leb_le,!Z.leb_le in U.
   destruct U as [[G J]|[G J]].
   + destruct (higher _ _ _ _ _ A D G J) as [L H]. unfold weight in H;lia.
   + destruct (at_eighth _ _ _ _ _ A D G J) as [L H]. unfold weight in H;lia.
 - rewrite andb_true_iff,N.ltb_lt,Z.leb_le in U. destruct U as [G J].
   destruct (higher _ _ _ _ _ A D G J) as [L H]. unfold weight in H;lia.
Qed.
Lemma wanted_same d n w t i j :
 same n w t -> (i<=n)%N -> wanted d w i j -> wanted d t i j.
Proof.
 intros A B D. destruct d as [|k|k];[exact I| |];
 destruct D as [L H]; cbn [wanted]; rewrite A by lia; auto.
Qed.

Definition expressed m i x H y :=
 fits H (precision_of m) (factorM*(x-residue_of m)-dot (raw_row m i) y).
Definition supplied m (w:line) i := expressed m i (weight w i).
Definition stamped (u:schedule) (w:line) i :=
 exists j v, source (w i) j v /\ w (N.succ i)=raw j v /\ wanted (u (N.succ i)) w i j.

Record progress (m:style) (u:schedule) E F : Prop := Progress {
  prog_later:later E F;
  prog_health:healthy F;
  prog_stamps:forall i, (upto E<=i<upto F)%N -> stamped u (table F) i;
  prog_inputs:forall H y, cond E H y ->
    (forall i, (upto E<i<=upto F)%N -> supplied m (table F) i H y) ->
     cond F H y
}.
Arguments prog_later {_ _ _ _} _.
Arguments prog_health {_ _ _ _} _.
Arguments prog_stamps {_ _ _ _} _ _ _.
Arguments prog_inputs {_ _ _ _} _ _ _ _ _.
Lemma prog_refl m u E : healthy E -> progress m u E E.
Proof. intro A. constructor; [apply later_refl|exact A|intros;lia|auto]. Qed.
Lemma prog_trans m u E F G : progress m u E F -> progress m u F G -> progress m u E G.
Proof.
 intros U V. pose proof (ex_table (prog_later U)) as X.
 pose proof (ex_table (prog_later V)) as Y.
 pose proof (ext_ge X) as EX. pose proof (ext_ge Y) as EY. constructor.
 - eapply later_trans; [exact (prog_later U)|exact (prog_later V)].
 - exact (prog_health V).
 - intros i D. destruct (N.lt_ge_cases i (upto F)) as [L|L].
   + destruct (prog_stamps U i ltac:(lia)) as (j & v & A & B & C).
     exists j,v. rewrite (ext_eq Y i ltac:(lia)),(ext_eq Y (N.succ i) ltac:(lia)).
     split;[exact A|]. split;[exact B|]. eapply wanted_same; [exact (ext_eq Y)|lia|exact C].
   + apply (prog_stamps V);lia.
 - intros H y D A. apply (prog_inputs V).
   + apply (prog_inputs U); [exact D|]. intros i L. specialize (A i ltac:(lia)).
     unfold supplied,weight in *. rewrite (ext_eq Y i ltac:(lia)) in A. exact A.
   + intros i L. apply A;lia.
Qed.

Definition raw_class := forall x j v, (base<=x)%nat -> source x j v ->
 congr prim (Z.of_nat (raw j v)) Q0.
Definition fresh m i := high (residue_of m) (center i) (precision_of m) (raw_row m i).
Definition insert E m r :=
 Env (N.succ (upto E)) (add_power (upto E) (table E) r)
   (fun H y=>cond E H y /\ expressed m (N.succ (upto E)) (Z.of_nat r) H y).

Lemma insert_ok m u E t j v :
 raw_class -> healthy E -> (base<=table E (upto E))%nat ->
 natural E t j -> asks (u (N.succ (upto E))) t=true -> source (table E (upto E)) j v ->
 let F:=insert E m (raw j v) in
 progress m u E F /\ table F (upto F)=raw j v /\ natural F (fresh m (upto F)) (raw j v).
Proof.
 intros M A B D G J F.
 assert (X:extension (upto E) (table E) (upto F) (table F)) by exact (extend_one _ _ _ _ J).
 assert (H:upto F=N.succ (upto E)) by reflexivity.
 assert (L:table F (upto F)=raw j v).
 { unfold F,insert. cbn [upto table]. unfold add_power. rewrite N.eqb_refl. reflexivity. }
 split; [|split;[assumption|]].
 - constructor.
   + constructor;[assumption|]. intros h y [C _]. exact C.
   + eapply ord_step; [exact A|exact X].
   + intros i I0. replace i with (upto E) by lia.
     exists j,v. rewrite <-H,L,(ext_eq X (upto E) ltac:(lia)).
     split;[exact J|]. split;[reflexivity|].
     eapply wanted_same;[exact (ext_eq X)|lia|]. eapply asks_ok; eauto.
   + intros h y C W. split;[assumption|].
     specialize (W (upto F) ltac:(lia)). unfold supplied,weight in W. rewrite L in W. exact W.
 - split.
   + rewrite <-L. apply direct_box;lia.
   + split.
     * destruct m as [| |k|p c W]; [exact (M _ _ _ B J)|exact (M _ _ _ B J)|
         exact (M _ _ _ B J)|exact (W _ _ _ B J)].
     * intros h y [_ R]. exact R.
Qed.

Print Assumptions insert_ok.
