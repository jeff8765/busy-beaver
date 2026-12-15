(** The two smallness flags refer only to h and the full vector.
    All word markers and the vector length are always small. *)
From Split Require Export UTrace.
From GCert Require Export Range.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Local Opaque Nat.iter f.

Record flags := Flags { lh:bool; lv:bool }.
Definition tight := Flags true true.

Definition change_flag (b:flags) (i:op) :=
  match i with
  | ov _ => b
  | op1 _ => Flags (lh b) false
  | ow => Flags (lv b) (lv b)
  | oz => Flags (lv b) false
  end.
Definition scan_flags b ops := fold_left change_flag ops b.
Definition keep_h i := match i with ov _ | op1 _ => true | _ => false end.
Definition keep_v i := match i with ov _ => true | _ => false end.
Definition repeat_flags b ops :=
  Flags (lh b && forallb keep_h ops) (lv b && forallb keep_v ops).

Definition inc_rank (b:flags) (p:plan) :=
   match recur p with
   | Some d => (which d =? 0) && negb (lh b)
   | None => false
   end.
Definition after b p :=
  match recur p with
  | None => scan_flags b (script p)
  | Some _ => repeat_flags (if inc_rank b p then tight else b) (script p)
  end.

Definition small b m r :=
   length (vec r)<=m /\
   (lh b=true -> remH r<=m) /\
   (lv b=true -> below m (vec r)).
Definition fit_op i :=
   match i with ov x | op1 x => x<=?3 | _ => true end.

Lemma weak_flags : forall b c m r, small b m r ->
   (lh c=true -> lh b=true) -> (lv c=true -> lv b=true) -> small c m r.
Proof. unfold small. intuition. Qed.

Lemma weaken_small : forall b m n r, m<=n -> small b m r -> small b n r.
Proof. unfold small. intros b m n r H [K [U V]]. split;[lia|]. split;[intuition lia|]. intro C. apply (below_cut m);[lia|auto]. Qed.

Lemma fixed_width : forall j n v, length v=j+1 ->
    length (Nat.iter n (f j) v)=j+1.
Proof.
  intros j n v L. induction n;[rewrite it0;exact L|rewrite its,f_length;reflexivity].
Qed.

Lemma small_pulse : forall i r s b m, pulse_step i r s ->
   fit_op i = true -> small b m r -> small (change_flag b i) (m+4) s.
Proof.
  intros i r s b m T. destruct T;unfold small;cbn [vec remH change_flag lh lv fit_op hd];
    intros O [L [Hh Hv]].
  - cbn [length] in *. split;[lia|]. split;intro J;specialize (Hv J);inversion Hv;subst.
    + lia.
    + eapply below_cut;[|eassumption]. lia.
  - apply Nat.leb_le in O. split;[destruct z;[rewrite length_app;cbn [length]|];lia|].
    split;intros J.
    + specialize (Hh J);lia.
    + specialize (Hv J). destruct z.
      * apply Forall_app. split;[apply (below_cut m);[lia|assumption]|constructor;[lia|constructor]].
      * apply (below_cut m);[lia|assumption].
  - apply Nat.leb_le in O. rewrite f_length. unfold vlevel.
    repeat split;try discriminate;intuition lia.
  - rewrite fixed_width by (rewrite length_app;reflexivity).
    cbn [length] in *. split;[lia|]. split;[|discriminate]. intro J.
    specialize (Hv J);inversion Hv;subst;lia.
Qed.

Lemma small_run : forall p r s, follows p r s ->
   forall b m, forallb fit_op p=true -> small b m r ->
    small (scan_flags b p) (m+4*length p) s.
Proof.
  intros p r s T. induction T as [s|i p r u s P T I];intros b m O J.
  - replace (m+4*length []) with m by (cbn;lia). exact J.
  - cbn [forallb] in O. apply andb_true_iff in O as [L R].
    unfold scan_flags. cbn [fold_left length].
    replace (m+4*S (length p)) with (m+4+4*length p) by lia.
    exact (I _ _ R (small_pulse _ _ _ _ _ P L J)).
Qed.

Lemma steady_h : forall p b, forallb keep_h p=true ->
   lh (scan_flags b p)=lh b.
Proof.
  induction p as [|i p I];intros b T;[reflexivity|].
  cbn [forallb] in T. apply andb_true_iff in T as [L R].
  change (lh (scan_flags (change_flag b i) p)=lh b).
  rewrite I by exact R. destruct i;try discriminate;reflexivity.
Qed.
Lemma steady_v : forall p b, forallb keep_v p=true ->
   lv (scan_flags b p)=lv b.
Proof.
  induction p as [|i p I];intros b T;[reflexivity|].
  cbn [forallb] in T. apply andb_true_iff in T as [L R].
  change (lv (scan_flags (change_flag b i) p)=lv b).
  rewrite I by exact R. destruct i;try discriminate;reflexivity.
Qed.

Lemma small_reps : forall q p r s, times (follows p) q r s ->
   forall b m, forallb fit_op p=true -> small b m r ->
    small (repeat_flags b p) (m+4*(q*length p)) s.
Proof.
  intros q p r s T b m O J.
  assert (K:small (repeat_flags b p) m r).
  { eapply weak_flags;[exact J| |];cbn [repeat_flags lh lv];intro V;
      apply andb_true_iff in V;tauto. }
  clear J. revert m K. induction T as [r|q r u s P T I];intros m K.
  - replace (m+4*(0*length p)) with m by lia. exact K.
  - replace (m+4*(S q*length p)) with (m+4*length p+4*(q*length p)) by lia.
    apply I. eapply weak_flags;[exact (small_run _ _ _ P _ _ O K)| |].
    + intro H. rewrite steady_h;[assumption|]. cbn [repeat_flags lh lv] in H. apply andb_true_iff in H. tauto.
    + intro H. rewrite steady_v;[assumption|]. cbn [repeat_flags lh lv] in H. apply andb_true_iff in H. tauto.
Qed.
