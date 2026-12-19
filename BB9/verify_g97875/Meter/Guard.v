(** Width accounting for the W208-I core. A hop is either one
    ordinary step or one successful probe. A left move preserves
    the right extent. A right move with a witnessed one behind
    the head preserves the left extent. Other moves pay a toll.
    Adapted from Bank/BGuard.v for a different machine. *)
From Five Require Export Tables.
From Coq Require Export List ArithRing.
Import ListNotations.
Set Default Goal Selector "!".
Local Open Scope nat_scope.

Definition covered (w:nat) (c:config) : Prop :=
  match c with (q,(l,s,r)) =>
    exists L R:list Sym, l=L *> blank /\ r=R *> blank /\
      length L+length R<=w
  end.

Definition guard (c:config) : Prop :=
  match c with (q,(l,s,r)) =>
    match q with
    | A => r<>blank
    | B => s=S1 \/ r<>blank
    | _ => True
    end
  end.
Lemma nonblank : forall a (s:side), a=S1 \/ s<>blank -> (a >> s)<>blank.
Proof.
  intros a s [E1|E2] K.
  - pose proof (f_equal (@Streams.hd Sym) K) as H1. cbn in H1. congruence.
  - apply E2. exact (f_equal (@Streams.tl Sym) K).
Qed.
Lemma guard_step : forall c d, guard c -> c -[gm]-> d -> guard d.
Proof.
  intros c d G0 H. destruct H as [q q' s b l r T|q q' s b l r T];
    destruct q,s; cbn [gm] in T; inversion T; subst; clear T;
    cbn [guard move_left move_right] in *; cbn [Streams.tl] in *; try exact I;
    try (right; apply nonblank;intuition congruence);
    try (apply nonblank;intuition congruence); intuition congruence.
Qed.
Lemma covered_up : forall u w c, u<=w -> covered u c -> covered w c.
Proof.
  intros u w [q [[l s] r]] E [a [b [K [J T]]]].
  exists a,b. split;[exact K|]. split;[exact J|lia].
Qed.
Lemma shift_left : forall q q' (l r:side) b s w,
    gm (q,s) = Some (b,L,q') -> guard (q,(l,s,r)) ->
    covered w (q',move_left (l,b,r)) -> covered w (q,(l,s,r)).
Proof.
  intros q q' l r b s w T G [U [V [K [J N]]]].
  assert (H:(b >> r)<>blank).
  { apply nonblank. destruct q,s;cbn [gm] in T;inversion T;subst;
    cbn [guard] in *;intuition congruence. }
  destruct V as [|a V]; [exact (False_rect _ (H J))|].
  change (b >> r = a >> (V *> blank)) in J.
  exists (Streams.hd l::U), V. split; [|split].
  - cbn [Str_app]. rewrite <-K. destruct l. reflexivity.
  - exact (f_equal (@Streams.tl Sym) J).
  - cbn [length] in *. lia.
Qed.
Lemma shift_right : forall q q' (l r:side) b s w,
    (b >> l)<>blank ->
    covered w (q',move_right (l,b,r)) -> covered w (q,(l,s,r)).
Proof.
  intros q q' l r b s w H [U [V [K [J N]]]].
  destruct U as [|a U]; [exact (False_rect _ (H K))|].
  change (b >> l = a >> (U *> blank)) in K.
  exists U, (Streams.hd r::V). split; [|split].
  - exact (f_equal (@Streams.tl Sym) K).
  - cbn [Str_app]. rewrite <-J. destruct r. reflexivity.
  - cbn [length] in *. lia.
Qed.
Lemma cost_one : forall c d, c -[gm]-> d -> forall w, guard c ->
    covered w d -> covered (w+1) c.
Proof.
  intros c d H w G W. destruct H as [q q' s b l r T|q q' s b l r T].
  - apply (covered_up w);[lia|eapply shift_left;eassumption].
  - destruct W as [U [V [K [J N]]]].
    exists (List.tl U),(Streams.hd r::V). split;[|split].
    + destruct U;exact (f_equal (@Streams.tl Sym) K).
    + cbn [Str_app]. rewrite <-J. destruct r. reflexivity.
    + destruct U;cbn [length tl] in *;lia.
Qed.

Inductive hop (c d:config) : Prop :=
 | hop_step : c -[gm]-> d -> hop c d
 | hop_gate : procedure mode208 c d -> hop c d.
Lemma hop_guard : forall c d, guard c -> hop c d -> guard d.
Proof.
 intros c d G0 [T|T];[eapply guard_step;eassumption|].
 inversion T;subst;exact I.
Qed.
Lemma strip3 (l:side) (U:list Sym) :
 (S0 >> S1 >> S0 >> l) = U *> blank -> l = skipn 3 U *> blank.
Proof.
 intro E0. pose proof (f_equal (@Streams.tl Sym) E0) as H.
 apply (f_equal (@Streams.tl Sym)) in H.
 apply (f_equal (@Streams.tl Sym)) in H.
 destruct U as [|a [|b [|c t]]];exact H.
Qed.
Lemma cost_gate : forall c d, procedure mode208 c d -> forall w,
 guard c -> covered w d -> covered (w+3) c.
Proof.
 intros c d T w _ H. inversion T;subst.
 destruct H as (U & V & K & J & L).
 exists (S0::S0::skipn 3 U),(Streams.hd r::V). split;[|split].
 - cbn [Str_app]. rewrite <-(strip3 _ _ K). reflexivity.
 - cbn [Str_app]. rewrite <-J. destruct r. reflexivity.
 - cbn [length]. rewrite skipn_length. lia.
Qed.

Inductive way : nat -> config -> config -> Prop :=
| way_refl : forall k c, way k c c
| way_step : forall i j c d e,
    hop c d ->
    (forall w, guard c -> covered w d -> covered (w+i) c) ->
    way j d e -> way (i+j) c e.

Lemma way_more : forall i c d, way i c d -> forall j, i<=j -> way j c d.
Proof.
  intros i c d H. induction H as [i c|i k c d e T M H IH];intros j J.
  - constructor.
  - replace j with (i+(j-i)) by lia. eapply way_step;[exact T|exact M|apply IH;lia].
Qed.
Lemma join : forall i c d, way i c d -> forall j e, way j d e -> way (i+j) c e.
Proof.
  intros i c d H. induction H as [i c|i k c d e T M H IH];intros j x R0.
  - eapply way_more;[exact R0|lia].
  - rewrite <-Nat.add_assoc. eapply way_step;[exact T|exact M|apply IH,R0].
Qed.
Lemma pay : forall c d e k, c -[gm]-> d -> way k d e -> way (S k) c e.
Proof. intros. eapply (way_step 1);[apply hop_step;eassumption|apply cost_one;assumption|assumption]. Qed.
Lemma uncharged_left : forall q q' (l r:side) b s k e,
    gm (q,s)=Some (b,L,q') -> way k (q',move_left (l,b,r)) e ->
    way k (q,(l,s,r)) e.
Proof.
  intros q q' l r b s k e H T.
  eapply (way_step 0 k);[apply hop_step;eapply @step_left;exact H| |exact T].
  intro w. rewrite Nat.add_0_r. apply shift_left,H.
Qed.
Lemma uncharged_right : forall q q' (l r:side) b s k e,
    gm (q,s)=Some (b,R,q') -> (b >> l)<>blank ->
    way k (q',move_right (l,b,r)) e -> way k (q,(l,s,r)) e.
Proof.
  intros q q' l r b s k e H J T.
  eapply (way_step 0 k);[apply hop_step;eapply @step_right;exact H| |exact T].
  intro w. rewrite Nat.add_0_r. intro. apply shift_right,J.
Qed.
Lemma prepend : forall c d e k, way 0 c d -> way k d e -> way k c e.
Proof. intros. eapply (join 0);eassumption. Qed.
Lemma append_free : forall c d e k, way k c d -> way 0 d e -> way k c e.
Proof. intros. rewrite <-(Nat.add_0_r k). eapply join;eassumption. Qed.
Local Notation "c ==! d" := (way 0 c d) (at level 40).


Lemma single_hop c d : hop c d -> way 3 c d.
Proof.
 intros T. eapply (way_step 3 0);[exact T| |constructor].
 destruct T as [T|T];[|apply cost_gate,T].
 intros w J K. eapply covered_up;[|exact (cost_one _ _ T w J K)]. lia.
Qed.
