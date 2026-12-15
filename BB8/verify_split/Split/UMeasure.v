(** Width of the two finite stacks operated on by the left-word
    scanner. Only an ordinary transition on the exterior blank can
    make the sum of their widths increase. *)
From Split Require Export UShort UFast.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Local Opaque Nat.iter.

Fixpoint right_size (v:nat->nat) r :=
  match r with
  | [] => 0
  | rbit _::w => S (right_size v w)
  | mid k i::w => length (rep (midBits k) (v i)) + right_size v w
  end.
Definition span (v:nat->nat) (c:cursor) :=
  length (render v (lst c)) + right_size v (rst c).

Lemma rep_size : forall w n, length (rep w n)=n*length w.
Proof.
  intros w n. induction n;[reflexivity|]. cbn [rep Nat.mul]. rewrite length_app,IHn. reflexivity.
Qed.
Lemma render_size : forall v a t, length (render v (a::t)) =
   length (expand v a) + length (render v t).
Proof. intros. cbn [render]. rewrite length_app. reflexivity. Qed.
Lemma left_size : forall v src, length (render v (rev' src))=length (render v src).
Proof.
   intros v src. unfold rev'. rewrite <-rev_alt.
   induction src;[reflexivity|]. cbn [rev]. rewrite render_cat,length_app,IHsrc.
   rewrite !render_size. cbn [render length]. lia.
Qed.
Lemma skip_size : forall v l,
    length (render v (strip l))<=length (render v l).
Proof.
  intros v l. induction l as [|[[]|k i] w I];try apply Nat.le_refl.
  cbn [strip]. rewrite (render_size v (bit false)). lia.
Qed.
Lemma quit_size : forall v c dst, exitWord c=Some dst ->
   length (render v dst)<=span v c.
Proof.
  intros v [l [|x r] [] []] dst H;try discriminate.
  injection H as <-. unfold span. cbn [lst rst right_size].
  eapply Nat.le_trans;[apply skip_size|]. rewrite left_size;lia.
Qed.
Lemma ordinary_size : forall v l r q b c, ordinary l r q b=Some c ->
    span v c=1+length (render v l)+right_size v r.
Proof.
  intros v l r [] [] c H;try discriminate;injection H as <-;
    unfold span;cbn [lst rst right_size render expand app length];lia.
Qed.
Lemma growth_cross : forall v c d, cross c=Some d ->
   span v d<=S (span v c).
Proof.
  intros v [l r [] q] d H.
  - destruct r as [|[b|k i] r]; [discriminate| |].
    + rewrite (ordinary_size v _ _ _ _ _ H). unfold span. cbn [lst rst right_size];lia.
    + destruct q,k;try discriminate;injection H as <-;
       unfold span;cbn [lst rst right_size];rewrite render_size;
       cbn [expand];rewrite !rep_size;cbn [midBits unitBits length X Y P Zb app];lia.
  - destruct l as [|[b|k i] l].
    + rewrite (ordinary_size v _ _ _ _ _ H). unfold span. cbn [lst rst];lia.
    + rewrite (ordinary_size v _ _ _ _ _ H). unfold span. cbn [lst rst]. rewrite render_size;lia.
    + destruct q,k;try discriminate;injection H as <-;
       unfold span;cbn [lst rst right_size];rewrite render_size;
       cbn [expand];rewrite !rep_size;cbn [midBits unitBits length X Y P Zb app];lia.
Qed.
Lemma seek_size : forall fuel v c dst, seek fuel c=Some dst ->
    length (render v dst)<=span v c+fuel.
Proof.
  induction fuel as [|n IH];intros v c dst H;[discriminate|].
  cbn [seek] in H. destruct (exitWord c) as [w|] eqn:E.
  - injection H as <-. pose proof (quit_size v _ _ E);lia.
  - destruct (cross c) as [d|] eqn:T;[|discriminate].
    pose proof (growth_cross v _ _ T). specialize (IH v _ _ H);lia.
Qed.
Lemma start_size : forall v src, span v (Cursor (rev' src) [] false gB)=length (render v src).
Proof. intros. unfold span. cbn [lst rst right_size]. rewrite left_size;lia. Qed.
Lemma short_size : forall l m, short_turn l m -> length m<=length l+sweepBound.
Proof.
  intros l m [v src dst H].
  pose proof (seek_size sweepBound v (Cursor (rev' src) [] false gB) dst H) as J.
  rewrite start_size in J. exact J.
Qed.
