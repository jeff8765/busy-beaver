(** An interval in units of one exposed power. Coefficients fit in
    modest signed integers. No floating point or log estimates are
    used by the checker. *)
From PairRound Require Export Book.
Set Default Goal Selector "!".
Open Scope Z_scope.

Definition unitB := 2^56.
Lemma unit_pos : 1<=unitB.
Proof. vm_compute;discriminate. Qed.
Local Transparent scaleB.
Lemma unit_large : unitB<=scaleB.
Proof. vm_compute. discriminate. Qed.
Local Opaque scaleB unitB.
Record box := Box { point:N; lo:Z; hi:Z }.
Definition weight (w:line) i := Z.of_nat (w i).
Definition covers n w s x :=
  (point s<=n)%N /\
   lo s*weight w (point s)<=unitB*x<=hi s*weight w (point s).
Definition center i := Box i unitB unitB.
Lemma direct_box n w i : (i<=n)%N -> covers n w (center i) (weight w i).
Proof. intro H. split;[exact H|]. split;apply Z.le_refl. Qed.
Lemma cover_later n w m t s x :
  extension n w m t -> covers n w s x -> covers m t s x.
Proof.
  intros [G E _] [I A]. split;[lia|]. unfold weight in *. rewrite E by lia. exact A.
Qed.
Lemma weight_large n w i : ordered n w -> (i<=n)%N -> scaleB<=weight w i.
Proof. intros U I. exact (ord_large U i I). Qed.
Lemma weight_pos w i : 0<=weight w i.
Proof. unfold weight;lia. Qed.

Definition grow_box s d := Box (point s) (lo s-d) (hi s+d).
Definition compact z := if Z.abs z<=?scaleB then 1 else Z.abs z.
Lemma compress_bound x y z : 0<=x -> scaleB*x<=y -> Z.abs z*x<=compact z*y.
Proof.
  intros X H. pose proof Bpos. pose proof (Z.abs_nonneg z).
  unfold compact. destruct (Z.abs z <=?scaleB) eqn:E.
  - apply Z.leb_le in E. nia.
  - nia.
Qed.
Lemma bump_ok n w s x y : ordered n w -> covers n w s x ->
  covers n w (grow_box s (Z.abs y)) (x+y).
Proof.
  intros O [H [A B]]. split;[exact H|]. cbn [grow_box point lo hi].
  pose proof (weight_large n w _ O H). pose proof unit_large. pose proof unit_pos.
  destruct (Z.abs_spec y);nia.
Qed.
Definition append_box s t :=
  Box (point s) (lo s-compact (lo t)) (hi s+compact (hi t)).
Lemma append_ok n w s t x y : ordered n w -> covers n w s x -> covers n w t y ->
  (point t<point s)%N -> covers n w (append_box s t) (x+y).
Proof.
  intros U [I [A B]] [J [D E]] T. split;[exact I|]. cbn [grow_box append_box point lo hi].
  assert (M:scaleB*weight w (point t)<=weight w (point s)) by
    exact (ord_strict U _ _ (conj T I)).
  pose proof (weight_pos w (point t)).
  pose proof (compress_bound _ _ (lo t) H M).
  pose proof (compress_bound _ _ (hi t) H M).
  pose proof (proj1 (Z.abs_le _ _) (Z.le_refl (Z.abs (lo t)))).
  pose proof (proj1 (Z.abs_le _ _) (Z.le_refl (Z.abs (hi t)))). nia.
Qed.
Definition combine_box s t :=
  match N.compare (point s) (point t) with
  | Eq=>Box (point s) (lo s+lo t) (hi s+hi t)
  | Gt=>append_box s t
  | Lt=>append_box t s
  end.
Lemma combine_ok n w s t x y :
  ordered n w -> covers n w s x -> covers n w t y -> covers n w (combine_box s t) (x+y).
Proof.
  intros U H J. unfold combine_box.
  destruct (N.compare_spec (point s) (point t)) as [E|E|E].
  - destruct H as [I [A B]]. destruct J as [T [G D]]. split;[exact I|].
    cbn [grow_box append_box point lo hi]. rewrite E in *. nia.
  - rewrite Z.add_comm. exact (append_ok _ _ _ _ _ _ U J H E).
  - exact (append_ok _ _ _ _ _ _ U H J E).
Qed.
Definition scale_box k s :=
 if 0<=?k then Box (point s) (k*lo s) (k*hi s)
 else Box (point s) (k*hi s) (k*lo s).
Lemma scale_ok n w s x k : covers n w s x -> covers n w (scale_box k s) (k*x).
Proof.
  intros [I [A B]]. unfold scale_box. destruct (0<=?k) eqn:E.
  - apply Z.leb_le in E. split;[exact I|]. cbn [grow_box append_box point lo hi]. nia.
  - apply Z.leb_gt in E. split;[exact I|]. cbn [grow_box append_box point lo hi]. nia.
Qed.
Definition div_box k s := Box (point s) (lo s/k) (-((-hi s)/k)).
Lemma div_ok n w s k x : 0<k -> covers n w s (k*x) -> covers n w (div_box k s) x.
Proof.
  intros K [I [A B]]. split;[exact I|]. cbn [div_box point lo hi].
  pose proof (weight_pos w (point s)).
  pose proof (Z.mul_div_le (lo s) k K). pose proof (Z.mul_div_le (-hi s) k K).
  split;apply (Z.mul_le_mono_pos_l _ _ k K);nia.
Qed.

Definition reaches s k := (1<=?lo s) && (unitB*k<=?scaleB).
Lemma reaches_ok n w s x k :
 ordered n w -> covers n w s x -> reaches s k=true -> k<=x.
Proof.
  intros O [I [A B]] T. unfold reaches in T.
  apply andb_true_iff in T as [X Y]. apply Z.leb_le in X,Y.
  pose proof (weight_large _ _ _ O I). pose proof Bpos. pose proof unit_pos. nia.
Qed.
Print Assumptions combine_ok.
Print Assumptions div_ok.
