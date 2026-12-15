(** Lifting a regular script to the bounds on its two leading entries.
    No order between siblings at the same epoch is needed. *)
From Split Require Export GCounter.
From SplitCert Require Export Magnitude.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition two (H:history) (e m k:nat) (w:list nat) :=
 raised H e m 6 (hd 0 w) /\ raised H e k 4 (second w).
Definition signed_trail (H:history) (e:nat) (p w:list nat) :=
 match p with
 | [] => True
 | k::t =>
   raised H e k 4 (second w) /\ raised H e k 6 (second w-2) /\
   match t with [] => True | m::_ => raised H e m 6 (hd 0 w) end
 end.
Definition kept (d:nat) (p:list nat) := match p with [] => d | _ => 3 end.
Lemma kept_pos : forall d p, 1<=d -> 1<=kept d p.
Proof. intros d [|a p] D;[exact D|unfold kept;lia]. Qed.
Lemma bumped : forall w, 2<=length w -> hd 0 (w++[4])=hd 0 w /\ second (w++[4])=second w.
Proof. intros [|a [|b w]] D;try (cbn in D;lia). split;reflexivity. Qed.
Lemma carries : forall w j, 2<=length w -> 1<=j -> hd 0 (f j w)=second w-2.
Proof.
 intros w j L J. rewrite first_f by lia. destruct w as [|a [|b t]];try (cbn in L;lia). reflexivity.
Qed.
Lemma trail_range : forall p k, StronglySorted ge p -> k<=last p k -> Forall (le k) p.
Proof.
 intros p k S. induction S as [|h t S IH G];intro E;[constructor|].
 destruct t as [|a t].
 - constructor;[exact E|constructor].
 - specialize (IH E). constructor;[|exact IH]. inversion IH. inversion G. lia.
Qed.
Lemma trail_induct : forall v p w, trail v p w -> StronglySorted ge p ->
 forall H k r e d, frame H k r e d v -> 1<=d -> Forall (le k) p ->
 exists K s, sub H K /\ frame K (hd k p) s e (kept d p) w /\ signed_trail K e p w.
Proof.
 intros v p w T. induction T as [|p w T IH|p w j T IH L];intros S H k r e d B D E.
 - exists H,r. split;[apply sub_refl|]. split;[exact B|exact I].
 - destruct (IH S H k r e d B D E) as [K [s [U [F X]]]].
   exists K,s. split;[assumption|]. split;[apply frame_push;assumption|].
   destruct (flower F) as [M _]. pose proof (kept_pos d p D).
   destruct (bumped w ltac:(lia)) as [A C].
   destruct p;[exact I|]. cbn [signed_trail] in *. rewrite C,A. exact X.
 - inversion S as [|? ? W R];subst. inversion E as [|? ? J P0];subst.
   destruct (IH W H k r e d B D P0) as [K [s [U [F X]]]].
   assert (Y:hd k p<=j).
   { destruct p;[exact J|]. inversion R. assumption. }
   pose proof (kept_pos d p D) as M.
   pose proof (frame_lift _ _ _ _ _ _ j e F Y
            (budget_enlarge _ _ _ _ j s (fbudget F) Y ltac:(lia))) as A.
   exists (record_tail K e (second (f j w))),(s+2).
   split;[eapply sub_trans;[apply U|apply sub_record]|].
   split;[exact (frame_f _ _ _ _ _ _ A M)|].
   destruct (new_heads _ _ _ _ _ _ A M L) as [B1 B2].
   split;[exact B1|]. split;[exact B2|].
   destruct p as [|m t];[exact I|]. pose proof (blevel (fbudget A)).
   rewrite carries by lia. eapply raised_sub;[apply sub_record|]. exact (proj1 (proj2 X)).
Qed.

Lemma trail_none : forall H k r e d v w, frame H k r e d v -> 1<=d ->
 trail v [] w -> frame H k r e d w /\ hd 0 w=hd 0 v /\ second w=second v.
Proof.
 intros H k r e d v w F D T.
 remember (@nil nat) as p eqn:E in T.
 induction T;[auto| |discriminate]. specialize (IHT E).
 destruct IHT as [A [B C]]. split;[apply frame_push;assumption|].
 destruct (flower A) as [L _]. destruct (bumped w ltac:(lia)) as [U V].
 split;congruence.
Qed.
Lemma last_cons_default : forall (t:list nat) j a b, last (j::t) a=last (j::t) b.
Proof. induction t;intros;[reflexivity|apply IHt]. Qed.
Lemma trail_two : forall H k r e d v w j m t,
 frame H k r e d v -> 1<=d -> trail v (j::m::t) w ->
 StronglySorted ge (j::m::t) -> k<=last (j::m::t) 0 ->
 exists K s, sub H K /\ frame K j s e 3 w /\ two K e m j w.
Proof.
 intros H k r e d v w j m t B D T S L.
 assert (M:k<=last (j::m::t) k).
 { replace (last (j::m::t) k) with (last (j::m::t) 0);[assumption|]. apply last_cons_default. }
 destruct (trail_induct _ _ _ T S H k r e d B D (trail_range _ _ S M))
    as [K [s [U [F [Y [_ A]]]]]].
 exists K,s. split;[exact U|]. split;[exact F|]. split;assumption.
Qed.
