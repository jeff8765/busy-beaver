(** Solve the affine recurrence without enumerating the iterations. *)
From G12 Require Export ZColumn.
Set Default Goal Selector "!".
Open Scope Z_scope.
Local Opaque rounds Qz b0 offset.

Lemma level_law : forall n, 3*levels n-offset =
    (-2)^Z.of_nat n * (3*levels 0-offset).
Proof.
  induction n as [|n IH].
  - change (Z.of_nat 0) with 0. rewrite Z.pow_0_r,Z.mul_1_l. reflexivity.
  - rewrite Nat2Z.inj_succ,Z.pow_succ_r by lia.
    change (3*(offset-2*levels n)-offset =
            -2*(-2)^Z.of_nat n*(3*levels 0-offset)).
    rewrite <-Z.mul_assoc,<-IH. lia.
Qed.

Definition decimal := 1000000000000.
Definition jlast := 599315188392.
Definition cpos := 57023306720320552953%positive.
Definition c0z := Z.pos cpos.
Definition pp := 2175501874272468992.
Definition countZ := Z.of_nat (rounds-1).
Lemma c_repr : c0z=b0-1. Proof. reflexivity. Qed.
Lemma c_big : 16<=c0z. Proof. discriminate. Qed.
Lemma pfact : Mz=245760*(4*level15 11). Proof. reflexivity. Qed.
Lemma pdiv : Mz=3*decimal*2834352. Proof. reflexivity. Qed.
Lemma Mpos : Mz<>0. Proof. discriminate. Qed.
Lemma pow_fixed : pow2mod Mz cpos=pp. Proof. vm_compute. reflexivity. Qed.
Lemma pow_res : (Mz|2^c0z-pp).
Proof.
  apply mod_sub_divides;[exact Mpos|]. unfold c0z.
  rewrite <-pow2mod_ok by exact Mpos. exact pow_fixed.
Qed.
Lemma constants : offset-pp*(3*levels 0-offset) =
    3*jlast + 3*decimal*(-620271553236356198554556230).
Proof. reflexivity. Qed.

Local Opaque Qz Mz c0z b0 pp offset levels.
Lemma c_res : exists u, countZ=c0z+Mz*u.
Proof.
  destruct round_res as [u V]. exists u. rewrite c_repr. unfold countZ.
  pose proof stake_lb. pose proof (proj2 source_split).
  rewrite Nat2Z.inj_sub by lia. lia.
Qed.
Lemma count_large : 16<=countZ.
Proof.
  unfold countZ. pose proof stake_lb. pose proof (proj2 source_split). lia.
Qed.
Local Opaque countZ.
Lemma diff_plus : forall x y a k:Z, x-y=k*a -> x=y+a*k.
Proof. intros. rewrite Z.mul_comm. lia. Qed.
Lemma pos_res : exists u, 2^countZ=pp+Mz*u.
Proof.
  destruct c_res as [u U].
  assert (D:(4*level15 11|countZ-c0z)).
  { exists (u*245760). rewrite U,pfact. ring. }
  pose proof (power_lift 11 countZ c0z count_large c_big D) as G.
  change (Mz|2^countZ-2^c0z) in G.
  destruct (divide_chain _ _ _ _ (Z.divide_add_r _ _ _ G pow_res)) as [w W].
  exists w. exact (diff_plus _ _ _ _ W).
Qed.
Lemma odd_twos : forall k:Z, 0<=k -> (-2)^(2*k+1)= -(2^(2*k+1)).
Proof.
  intros k K. rewrite !Z.pow_add_r,!Z.pow_mul_r by lia.
  change ((-2)^2) with 4. change (2^2) with 4. rewrite !Z.pow_1_r. ring.
Qed.
Lemma half_pos : forall n k:Z, 16<=n -> n=2*k+1 -> 0<=k.
Proof. intros. lia. Qed.
Lemma odd_exp : (-2)^countZ = -(2^countZ).
Proof.
  destruct c_res as [u U]. pose proof count_large.
  assert (F:c0z=2*28511653360160276476+1) by reflexivity.
  assert (G:Mz=2*4251528000000000000) by reflexivity.
  set (k:=28511653360160276476+4251528000000000000*u).
  assert (E:countZ=2*k+1) by (rewrite U,F,G;unfold k;ring).
  pose proof (half_pos countZ k count_large E) as K.
  rewrite E. exact (odd_twos k K).
Qed.
Lemma collect_terms : forall j u v h,
   j=h+Mz*u -> 3*h-offset= -(pp+Mz*v)*(3*levels 0-offset) ->
   3*j=offset-pp*(3*levels 0-offset)+Mz*(3*u-v*(3*levels 0-offset)).
Proof.
  intros j u v h J E. set (s:=3*levels 0-offset) in *.
  rewrite J. replace (3*(h+Mz*u)) with ((3*h-offset)+offset+3*Mz*u) by ring.
  rewrite E. ring.
Qed.
Lemma digit_index : forall j c, matched j c ->
    (-2)^Z.of_nat c= -(2^Z.of_nat c) -> (exists v, 2^Z.of_nat c=pp+Mz*v) ->
    exists u, Z.of_nat j=jlast+decimal*u.
Proof.
  intros j c [u J] D [v V]. pose proof (level_law c) as E.
  rewrite D,V in E.
  pose proof (collect_terms _ _ _ _ J E) as R. rewrite constants,pdiv in R.
  set (s:=3*levels 0-offset) in R. clear J E V.
  exists (-620271553236356198554556230+2834352*(3*u-v*s)).
  unfold decimal in *. lia.
Qed.
Local Transparent countZ.
Theorem last_index : forall j, matched j (rounds-1) ->
    exists u, Z.of_nat j=jlast+decimal*u.
Proof. intros j J. exact (digit_index j _ J odd_exp pos_res). Qed.
Print Assumptions last_index.
