(** Transport the reference center through arbitrary stretches of a
    checked program. Once the pivot has been passed every subsequent
    power is already beyond the precision horizon. *)
From PairRound Require Export Centres.
Set Default Goal Selector "!".
Open Scope Z_scope.
Local Notation I := Z.of_nat.
Local Opaque Nat.iter f big pulse Nat.pow evalR Z.pow Q0 factorM.

Lemma recorded u E F i :
 history u E F -> (upto E<i<=upto F)%N ->
 exists j v, source (table F (N.pred i)) j v /\
 table F i=raw j v /\ wanted (u i) (table F) (N.pred i) j.
Proof.
 intros X L. pose proof (hist_stamp X (N.pred i) ltac:(lia)) as D.
 unfold stamped in D. replace (N.succ (N.pred i)) with i in D by lia;exact D.
Qed.
Local Transparent scaleB.
Lemma coarse_age E i : healthy E -> (i<=upto E)%N -> (10000<=table E i)%nat.
Proof.
 intros A B. pose proof (ord_large A _ B).
 assert (D:10000<=scaleB) by (unfold scaleB;vm_compute;discriminate).
 pose proof large_10k;lia.
Qed.
Definition horizon E q k :=
 forall i,(q<i<=upto E)%N -> near k (weight (table E) i).
Lemma beyond u E F k q :
 long5 -> history u E F -> (upto E<=q<=upto F)%N ->
 (k<=table F q)%nat -> horizon F q k.
Proof.
 intros M P X D i L. destruct (recorded _ _ _ i P ltac:(lia)) as (j & v & S0 & G & _).
 unfold weight. rewrite G.
 eapply deep_near;[exact M|pose proof (src_level S0);lia|exact (src_input S0)|].
 pose proof (src_space S0). pose proof (space_lb (table F (N.pred i))).
 pose proof (coarse_age F (N.pred i) (hist_order P) ltac:(lia)).
 pose proof (ord_le _ _ q (N.pred i) (hist_order P) ltac:(lia)).
 lia.
Qed.
Lemma beyond_entry u E F k :
 long5 -> history u E F -> (k<=current E)%nat -> horizon F (upto E) k.
Proof.
 intros M P X. pose proof (hist_ext P) as D. pose proof (ext_ge D).
 eapply beyond;[exact M|exact P|lia|]. rewrite (ext_eq D (upto E) ltac:(lia)). exact X.
Qed.
Lemma horizon2 E q k : horizon E q k -> centered E q (2^e2 k) 0.
Proof. intros X i L. exact (at2 (X i L)). Qed.
Lemma horizon3 E q k : horizon E q k -> centered E q (3^e3 k) (hub3 k).
Proof. intros X i L. exact (at3 (X i L)). Qed.
Lemma horizon5 E q k : horizon E q k -> centered E q (5^e5 k) (hub5 k).
Proof. intros X i L. exact (at5 (X i L)). Qed.

Lemma common_horizon E q : horizon E q O ->
 exists c, congr prim c Q0 /\ centered E q (factorM*factorM) c.
Proof.
 intros X. destruct (N.lt_ge_cases q (upto E)) as [D|D].
 - pose proof (X (N.succ q) ltac:(lia)) as F.
   exists (weight (table E) (N.succ q)). split;[apply near_mod,F|].
   intros i L. exact (together _ _ (X i L) F).
 - exists Q0. split.
   + unfold congr;rewrite Z.sub_diag. apply fits_zero.
   + intros i L. exfalso;lia.
Qed.
Lemma moving_input u E F H y c :
 progress moving u E F -> cond E H y -> y O=c-Q0 ->
 centered F (upto E) H c -> cond F H y.
Proof.
 intros P A B C. apply (prog_inputs P);[exact A|].
 intros i L. apply (supplied_center _ _ _ _ _ c);[reflexivity|exact B|apply C,L].
Qed.

Definition quiet : assumptions := fun H _=>H=1.
Lemma quiet_affine p x c : congr p x c -> affine quiet p [] (x-c).
Proof.
 intros D H y ->. change (fits 1 p (factorM*(x-c)-0)). rewrite Z.sub_0_r.
 apply Z.divide_mul_r,D.
Qed.
Definition opening :=
 Bank 0 (Store (plusC (fresh dormant 0) (-10)) false (lit 3) 0 absent absent) [].
Definition blank_state := Reg (State commonA false commonV) [].
Definition initial_env := Env 0 (fun _=>R0) quiet.
Lemma opening_ok : realizes initial_env opening blank_state.
Proof.
 assert (D:congr prim (I R0) Q0).
 { unfold congr,fits. rewrite Z.mul_1_l. exact common_mod. }
 assert (A:natural initial_env (fresh dormant 0) R0).
 { split; [exact (direct_box 0 (fun _=>R0) 0 ltac:(lia))|]. split; [exact D|]. apply quiet_affine,D. }
 split;[exact rank0_ok|]. split;[reflexivity|].
 split;[|split;constructor].
 unfold sound,opening,blank_state. cbn [heightC flagC levelC credit front back remH flag vec slots counters].
 split.
 - unfold natural. pose proof (plus_ok initial_env _ _ (-10) rank0_ok A) as G.
   replace (I R0 + -10) with (I commonA) in G by (unfold R0;lia). exact G.
 - split;[reflexivity|]. split.
   + unfold vlevel. rewrite common_length. reflexivity.
   + exists unseen,unseen. split;[constructor|]. split;[constructor|exact initial_kept].
Qed.
Print Assumptions opening_ok.
