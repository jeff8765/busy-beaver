(** Bound the numerical entries of the right-hand vector. At level j
    a single pass, even one with a zero tail, costs at most F_(j+4). *)
From G12 Require Export UFunctions.
From Split Require Export UFlags.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Local Opaque Nat.iter fin_fgh f.

Definition full t r := remH r<=t /\ below t (vec r).
Lemma full_raise : forall t u r, t<=u -> full t r -> full u r.
Proof.
  intros t u r U [H V]. split;[lia|eapply below_cut;eassumption].
Qed.
Lemma full_small : forall t r, length (vec r)<=t -> 100<=t ->
  full t r -> small tight t r.
Proof.
  intros t r L N [H V]. unfold small. split;[exact L|]. split;[auto|].
  intro. exact V.
Qed.

Lemma iter_vector : forall j n v t, 100<=t -> below t v ->
    below (Nat.iter n (fin_fgh (S (S j))) t) (Nat.iter n (f j) v).
Proof.
  intros j n v t N V. induction n;[rewrite !it0;exact V|].
  rewrite !its. apply same_bounds;[|exact IHn].
  pose proof (it_up _ (steep_f (S (S j))) n t ltac:(lia)). lia.
Qed.

Lemma zero_cost : forall j n v t, 100<=t -> n<=t+1 -> below t v ->
    below (fin_fgh (S (S (S (S j)))) t) (Nat.iter n (f j) v).
Proof.
  intros j n v t N K V. eapply below_cut;[|exact (iter_vector j n v t N V)].
  eapply Nat.le_trans;[|apply two_iterations;lia].
  eapply Nat.le_trans;[|apply finite_two;lia].
  apply many_steps;lia.
Qed.

Definition calls i := match i with op1 _ | oz => true | _ => false end.
Lemma high_pulse : forall i r s, pulse_step i r s ->
  forall t d, 100<=t -> 4<=d -> fit_op i=true ->
    (calls i=true -> length (vec r)+4<=d) -> full t r -> full (fin_fgh d t) s.
Proof.
  intros i r s J t d N D L K R. pose proof (many_times d t ltac:(lia) ltac:(lia)) as T.
  destruct J;unfold full in *;cbn [remH vec fit_op calls] in *;destruct R as [B V].
  - inversion V;subst. split;[lia|]. eapply below_cut;[|eassumption]. lia.
  - apply Nat.leb_le in L. split;[lia|]. destruct z.
    + apply Forall_app. split;[eapply below_cut;[|exact V];lia|constructor;[lia|constructor]].
    + eapply below_cut;[|exact V];lia.
  - apply Nat.leb_le in L. specialize (K eq_refl). split;[lia|].
    eapply below_cut;[|apply same_bounds;[exact N|exact V]].
    unfold vlevel. apply f_index;lia.
  - specialize (K eq_refl). cbn [length] in K. inversion V;subst. split;[lia|].
    assert (U:below t (v++[4])).
    { apply Forall_app. split;[assumption|]. constructor;[lia|constructor]. }
    eapply below_cut;[|exact (zero_cost (length v) (h+1) _ t N ltac:(lia) U)].
    apply f_index;lia.
Qed.

Lemma grow_len : forall i r s, pulse_step i r s ->
   length (vec s)<=S (length (vec r)).
Proof.
  intros i r s H. destruct H;cbn [vec length].
  - lia.
  - destruct z;[rewrite length_app;cbn [length]|];lia.
  - rewrite f_length. unfold vlevel. lia.
  - rewrite fixed_width by (rewrite length_app;reflexivity). lia.
Qed.

(** A local check makes the initial string of padding operations cheap:
    only a call to f needs the limit on the incoming vector length. *)
Definition next_width (w:nat) i :=
   match i with
   | ov _ => S w
   | op1 _ => Nat.max 1 w
   | _ => w
   end.
Fixpoint fits (w d:nat) p :=
   match p with
   | [] => true
   | i::a => (negb (calls i) || (w+4<=?d)) && fits (next_width w i) d a
   end.
Lemma width_ok : forall i r s, pulse_step i r s -> forall w, length (vec r)<=w ->
   length (vec s)<=next_width w i.
Proof.
  intros i r s H w B. destruct H;cbn [vec length next_width] in *.
  - lia.
  - destruct z;[rewrite length_app;cbn [length]|];lia.
  - rewrite f_length. unfold vlevel. lia.
  - rewrite fixed_width by (rewrite length_app;reflexivity). lia.
Qed.

Lemma high_run : forall p r s, follows p r s ->
  forall t w d, 100<=t -> 4<=d -> forallb fit_op p=true ->
    length (vec r)<=w -> fits w d p=true -> full t r ->
    full (Nat.iter (length p) (fin_fgh d) t) s.
Proof.
  intros p r s H. induction H as [r|i p r u s J H I];intros t w d N D L M K R.
  - cbn [length]. rewrite it0. exact R.
  - cbn [forallb fits] in L,K. apply andb_true_iff in L as [L A].
    apply andb_true_iff in K as [K B]. apply orb_true_iff in K.
    assert (Y:calls i=true -> length (vec r)+4<=d).
    { intro C. destruct K as [E|E];[rewrite C in E;discriminate|apply Nat.leb_le in E;lia]. }
    cbn [length]. rewrite itr. pose proof (steep_f d t ltac:(lia)).
    exact (I (fin_fgh d t) _ _ ltac:(lia) D A (width_ok _ _ _ J _ M) B
       (high_pulse _ _ _ J _ _ N D L Y R)).
Qed.

Lemma all_fit : forall p w d, w+length p+4<=d -> fits w d p=true.
Proof.
  induction p as [|i p I];intros w d K;[reflexivity|].
  cbn [length] in K. cbn [fits]. apply andb_true_iff. split.
  - apply orb_true_iff. right. apply Nat.leb_le;lia.
  - apply I. destruct i;cbn [next_width];lia.
Qed.
