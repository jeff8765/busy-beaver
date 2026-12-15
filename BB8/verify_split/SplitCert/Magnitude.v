(** Powers in the affine environment are spaced far enough to justify signs.
    A stamp is assigned only by a transfer theorem or a checked initial entry. *)
From Split Require GResidue.
From Split Require Export GMod.
From SplitCert Require Export Origin Dominance.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition form (a j d:nat) (u:Z) :=
 (Z.of_nat a=40*(Qz+Mz*u)-2*Z.of_nat j-Z.of_nat d)%Z.
Definition coded (a j d:nat) := exists u:Z, form a j d u.
Definition large (a j:nat) := 4*j+10<=a /\ (4<=j -> big j 2<=a).
Record raised (H:history) (i j d a:nat) : Prop := {
  member : H i a;
  offset_ok10 : d<=10;
  major : large a j;
  digits : coded a j d
}.
Arguments member {H i j d a} _.
Arguments major {H i j d a} _.
Arguments digits {H i j d a} _.
Lemma raised_sub : forall H K i j d a, sub H K -> raised H i j d a -> raised K i j d a.
Proof. intros H K i j d a T [X Y U V]. constructor;auto. Qed.

Lemma mod_small : (40*Mz+40*Qz+1<=separation /\ 1<=Mz /\ 1<=Qz)%Z.
Proof. vm_compute. repeat split;discriminate. Qed.
Lemma initial_gap : (separation*separation<=Z.of_nat commonA)%Z.
Proof.
 eapply Z.le_trans;[|apply Z.lt_le_incl,GResidue.common_large].
 vm_compute. discriminate.
Qed.
Local Opaque Mz Qz separation.
Lemma form_up : forall a j d u, large a j -> d<=10 -> form a j d u ->
 (u<=Z.of_nat a)%Z.
Proof.
 intros a j d u [L _] D F. unfold form in F. destruct mod_small as [_ [P Q]].
 destruct (Z_le_dec u 0);[lia|].
 assert ((1*u<=Mz*u)%Z) by (apply Z.mul_le_mono_nonneg_r;lia). lia.
Qed.
Lemma form_down : forall a j d u v, form a j d u ->
 (0<=v -> separation*separation*(v+1)<=Z.of_nat a -> separation*(v+1)<=u)%Z.
Proof.
 intros a j d u v E Q G. unfold form in E.
 destruct mod_small as [I [P R]]. pose proof sep_small.
 assert (0<=separation*(v+1))%Z by nia.
 assert ((40*Mz+40*Qz+1)*(separation*(v+1))<=separation*(separation*(v+1)))%Z
   by (apply Z.mul_le_mono_nonneg_r;lia).

 assert ((40*Qz+1)<= (40*Qz+1)*(separation*(v+1)))%Z by nia.
 apply Z.mul_le_mono_pos_l with (p:=(40*Mz)%Z);[lia|]. nia.
Qed.

Local Transparent gap separation.
Lemma gap_z : forall x,
 (Z.of_nat (gap x)=separation*separation*(Z.of_nat x+1))%Z.
Proof.
 intro x. unfold gap,separation. rewrite Nat2Z.inj_mul,Nat2Z.inj_pow,Nat2Z.inj_add.
 rewrite depth_value. replace (Z.of_nat 2560) with (1280+1280)%Z by (vm_compute;reflexivity).
 rewrite Z.pow_add_r by lia. reflexivity.
Qed.
Local Opaque gap separation.
Lemma fresh_spaced : forall H e0 x0 i j d a u l,
 ordered H -> H e0 x0 -> raised H i j d a -> form a j d u -> e0<i ->
 spaced l -> (hd 0%Z l<=Z.of_nat x0)%Z -> spaced (u::l).
Proof.
 intros H e0 x0 i j d a u l O P R F D B C. constructor;[exact B|].
 apply (form_down _ _ _ _ _ F (sp_pos _ B)).
 pose proof (O _ _ _ _ P (member R) D) as Y. apply Nat2Z.inj_le in Y. rewrite gap_z in Y.
 eapply Z.le_trans;[|exact Y]. apply Z.mul_le_mono_nonneg_l;[pose proof sep_small;nia|lia].
Qed.
Lemma origin_code : coded commonA 0 10.
Proof.
 destruct GResidue.common_residue as [u U]. exists u. unfold form.
 change (Z.of_nat 0) with 0%Z. change (Z.of_nat 10) with 10%Z. lia.
Qed.
Local Transparent separation.
Lemma initial_major : large commonA 0.
Proof.
 assert (D:(1280<=Z.of_nat commonA)%Z).
 { eapply Z.le_trans;[|apply initial_gap]. unfold separation. vm_compute. discriminate. }
 split;lia.
Qed.
Lemma origin_spaced : forall u, form commonA 0 10 u -> spaced [u].
Proof.
 intros u F. constructor;[constructor|].
 apply (form_down _ _ _ _ _ F); [reflexivity|].
 change (separation*separation*(0+1)<=Z.of_nat commonA)%Z. rewrite Z.mul_1_r. exact initial_gap.
Qed.
Lemma f_coded : forall k v, 4<=k -> valid v -> length v=k+1 ->
 coded (second (f k v)) k 4.
Proof. intros. apply GResidue.second_residue;auto;lia. Qed.
Lemma dec_coded : forall a j d, coded a j d -> 2<=a -> coded (a-2) j (d+2).
Proof.
 intros a j d [u C] A. exists u. unfold form in *. rewrite Nat2Z.inj_sub,Nat2Z.inj_add by lia. lia.
Qed.
Lemma new_heads : forall H k r e d v,
 frame H k r e d v -> 1<=d -> length v=k+1 ->
 let b:=second (f k v) in
 raised (record_tail H e b) e k 4 b /\ raised (record_tail H e b) e k 6 (b-2).
Proof.
 intros H k r e d v T D L b. pose proof (blevel (fbudget T)) as J.
 pose proof (f_second _ _ _ v J D (fvalid T) (flower T)) as B. fold b in B.
 pose proof (big_inc k ltac:(lia) 2 (margin r) ltac:(lia) ltac:(pose proof (margin_lb r);lia)).
 pose proof (big_head k ltac:(lia)).
 assert (C:coded b k 4) by (apply f_coded;[lia|exact (fvalid T)|assumption]).
 split;constructor.
 - right;auto.
 - lia.
 - split;lia.
 - exact C.
 - right;auto.
 - lia.
 - split;lia.
 - apply (dec_coded b k 4);[exact C|lia].
Qed.
