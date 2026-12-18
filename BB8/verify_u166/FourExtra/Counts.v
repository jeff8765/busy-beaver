(** Exact overhead of the two slower starts. The seven-state core never
    enters H. Each successful probe uses H0 once. The failed probe uses H1. *)
From FourExtra Require Export Passage.
From Four Require Import More.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque Nat.iter diagonal.
Local Notation tick := G12.GEndpoint.tick.
Local Notation active := G12.GEndpoint.active.

Lemma count_cat i j c :
 countH (i+j) c = countH i c + countH j (Nat.iter i (tick table211) c).
Proof.
 revert c. induction i as [|i I]; intro c.
 - reflexivity.
 - rewrite Nat.iter_succ_r. cbn [Nat.add countH]. rewrite I. lia.
Qed.

Lemma no_core c d : c -[Seven.GMachine.gm]-> d -> Four.Finish.visits (active (named c))=0.
Proof.
 intros H. destruct H as [q p x w l r J|q p x w l r J];
   destruct q,x;try discriminate;reflexivity.
Qed.
Lemma one_gate c d : procedure mode211 c d -> countH 2 (active (named c))=1.
Proof. intros H;inversion H;reflexivity. Qed.

Theorem counted_path k c d : route mode211 k c d ->
 exists n, named c -[parse table211]->> n / named d /\
   countH n (active (named c))=k.
Proof.
 intros H. induction H as [a|a b e m J _ [n [IH V]]|a b e m J _ [n [IH V]]].
 - exists 0. split;[constructor|reflexivity].
 - assert (L:named a -[parse table211]->> 1 / named b).
   { apply transferR. eapply multistep_S; [exact (core_step _ _ J)|constructor]. }
   exists (1+n). split;[exact (multistep_trans _ _ _ _ _ _ L IH)|].
   rewrite count_cat,(G12.GEndpoint.steps_tick _ _ _ _ L),V.
   cbn [countH]. rewrite (no_core _ _ J). reflexivity.
 - pose proof (transferR _ _ _ (gate_step _ _ J)) as L.
   exists (2+n). split;[exact (multistep_trans _ _ _ _ _ _ L IH)|].
   rewrite count_cat,(G12.GEndpoint.steps_tick _ _ _ _ L),V,(one_gate _ _ J).
   reflexivity.
Qed.

Lemma duration_unique t n x y :
 Nat.iter t (tick table211) (active c0)=Some (None,x) ->
 Nat.iter n (tick table211) (active c0)=Some (None,y) -> t=n.
Proof.
 intros X Y.
 assert (B:forall j, Nat.iter (S j) (tick table211) None=None).
 { induction j as [|j I];[reflexivity|]. rewrite Nat.iter_succ,I. reflexivity. }
 assert (C:forall j z, Nat.iter (S j) (tick table211) (Some (None,z))=None).
 { intros [|j] z; [reflexivity|]. rewrite Nat.iter_succ_r. apply B. }
 destruct (Nat.lt_trichotomy t n) as [L|[E|G]];[|exact E|].
 - replace n with (S (n-t-1)+t) in Y by lia. rewrite Nat.iter_add,X,C in Y. discriminate.
 - replace t with (S (t-n-1)+n) in X by lia. rewrite Nat.iter_add,Y,C in X. discriminate.
Qed.

Lemma after_last k x h v :
 0<h -> valid v ->
 route mode211 k Seven.GPath.Eblank (DD (pl blank (exit211 x)) h true v) ->
 exists t s, run_Z table211 t s /\ h<s<t /\ countH t (active c0)=k.
Proof.
 intros H V P.
 destruct (run211 _ _ _ P) as [n Path].
 destruct (terminal211 n x h v H V Path) as (t & s & R & L).
 exists t,s. split;[exact R|]. split;[exact L|].
 set (u := (xr (h-1) ++ Vb) ++ swept true v).
 assert (T:route mode211 k Seven.GPath.Eblank
      (pl blank (exit211 x) <{{B}} pr u (pr Jb blank))).
 { eapply rt_post;[exact P|].
   unfold DD,dword,u. rewrite app_assoc,pl_cat,pr_cat.
   eapply evstep_trans; [apply bounce|].
   eapply evstep_trans; [apply back_body,(valid_ready true _ V)|].
   apply back_block,H. }
 destruct (counted_path _ _ _ T) as (m & Back & J).
 change (c0 -[parse table211]->> m / lastR x u) in Back.
 pose proof (G12.GEndpoint.steps_tick _ _ _ _ Back) as Tick.
 destruct R as (y & Y & _).
 assert (E:t=14+m).
 { eapply duration_unique;[exact Y|]. rewrite Nat.iter_add,Tick. apply stopR. }
 rewrite E,Nat.add_comm,count_cat,Tick.
 change (countH m (active c0)=k) in J.
 assert (Z:countH 14 (active (lastR x u))=0).
 { unfold lastR. rewrite pl_cat. reflexivity. }
 rewrite J,Z. lia.
Qed.

Definition clocks : Prop :=
  exists t s n m j l (a b c d:nat->nat),
    witness 272 41 117 n a /\
    restart 40 70 (a n) m b /\
    restart 40 110 (b m) j c /\
    restart 82 322 (c j) l d /\
    countH t (active c0) = 4*n+2*m+2*j+l+175 /\
    run_Z table211 t s /\
    run_Z table205 (t+2*(4*n+2*m+2*j+l+175)) s /\
    run_Z u166 (t+2*(4*n+2*m+2*j+l+176)) s /\
    D5<s<t.

Theorem visit_formula : counted -> clocks.
Proof.
 intros (n & m & j & l & a & b & c & d & x & h & v &
         W & A0 & R1 & B0 & R2 & C0 & R3 & L & V & H).
 assert (P:route mode211 (4*n+2*m+2*j+l+175) Seven.GPath.Eblank
              (DD (pl blank (exit211 x)) h true v)).
 { eapply rt_pre; [exact (proj2 Seven.GEntry.common_path)|exact H]. }
 destruct (after_last _ x h v ltac:(lia) V P) as (t & s & T & B1 & E).
 pose proof (detour_score _ _ T) as F. rewrite E in F.
 pose proof (extra_two _ _ F) as U.
 pose proof (four_stages n a m b j c l d W A0 R1 B0 R2 C0 R3).
 exists t,s,n,m,j,l. exists a,b,c,d.
 do 7 (split; [assumption|]). split.
 - replace (t+2*(4*n+2*m+2*j+l+176)) with (t+2*(4*n+2*m+2*j+l+175)+2) by lia.
   exact U.
 - lia.
Qed.

Print Assumptions visit_formula.
