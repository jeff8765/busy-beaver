(** The first pivot follows a selected chain of 273 links. At later
    pivots and at the peak of every ordinary phase a single leap
    suffices. All indices are zero-based indices into the exposure table. *)
From Round Require Export Shape.
From Four Require Export Growth4.
From GCert Require Import Lower.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque Nat.iter f big pulse Nat.pow evalR factorM Q0 raw.
Local Notation I := Z.of_nat.

Definition jump_route (i:N) : schedule :=
  fun q=>if N.eqb q i then leap 1 else skip.
Definition first_j j := exists x, links 272 x /\ x<=4*(2*j+6).
Definition grows_once a b := exists k y, a+2<=k /\ big k 2<=y /\ y<=4*b.

(* A large coordinate at the next level dominates any previous power
   strictly before its leading slot, even with the factor of four. *)
Lemma before_peak f E k b :
  healthy E -> (k<peak f (upto E))%N ->
  boxed f (upto E) (table E) axB (b axB) -> table E k < size b.
Proof.
  intros A L B.
  pose proof (size_range f _ _ b A B) as [H [_ T]].
  pose proof (ord_strict A k (peak f (upto E)) ltac:(unfold peak in *;lia)).
  pose proof large_rank. pose proof (ord_pos _ _ k A ltac:(unfold peak in *;lia)).
  nia.
Qed.
Lemma recorded_jump E F k :
  history (jump_route k) E F -> upto E=1%N -> (1<k<=upto F)%N ->
  exists j v, source (table F (N.pred k)) j v /\
      table F k=raw j v /\ current E+2<=j.
Proof.
  intros A U L.
  destruct (recorded _ _ _ k A ltac:(lia)) as (j & v & T & W & H).
  unfold jump_route in H. rewrite N.eqb_refl in H. cbn [wanted] in H.
  exists j,v. split;[exact T|]. split;[exact W|]. unfold current.
  rewrite <- (ext_eq (hist_ext A) (upto E) ltac:(lia)),U. exact (proj2 H).
Qed.

Theorem history_next f E F k a b :
  history (jump_route k) E F -> upto E=1%N -> size a<=current E ->
  (1<k<peak f (upto F))%N ->
  boxed f (upto F) (table F) axB (b axB) ->
  exists j v, source (table F (N.pred k)) j v /\
    table F k=raw j v /\ size a+2<=j /\ raw j v<size b.
Proof.
  intros A U C L B.
  destruct (recorded_jump _ _ _ A U ltac:(unfold peak in *;lia)) as (j & v & S & W & H).
  exists j,v. split;[exact S|]. split;[exact W|]. split;[lia|].
  rewrite <- W. exact (before_peak f F k b (hist_order A) (proj2 L) B).
Qed.

Theorem history_step f E F a b :
  history (jump_route (peak f (upto F))) E F -> upto E=1%N ->
  size a<=current E -> (1<peak f (upto F))%N ->
  boxed f (upto F) (table F) axB (b axB) ->
  grows_once (size a) (size b).
Proof.
  intros A U C L B.
  destruct (recorded_jump _ _ _ A U ltac:(unfold peak in *;lia)) as (j & v & S & W & H).
  exists j,(raw j v). split;[lia|]. split;[exact (src_size _ _ _ S)|].
  rewrite <- W. exact (proj2 (proj2 (size_range f _ _ b (hist_order A) B))).
Qed.

Fixpoint seek (p:N) (xs:list N) : schedule :=
  match xs with
  | []=>fun _=>skip
  | q::ys=>fun i=>if N.eqb i q then link p else seek q ys i
  end.

Fixpoint valid_path (s:schedule) (top p:N) (xs:list N) : bool :=
  match xs with
  | []=>true
  | q::ys=>
      match s q with
      | link r=>N.eqb r p && N.ltb p q && N.leb q top && valid_path s top q ys
      | _=>false
      end
  end.

Fixpoint landing (p:N) (xs:list N) : N :=
  match xs with []=>p | q::ys=>landing q ys end.

Lemma along_path xs u F top p i :
  history u initial_env F -> (top<=upto F)%N ->
  valid_path u top p xs=true -> links i (table F p) ->
  links (length xs+i) (table F (landing p xs)).
Proof.
  intros H L. revert p i.
  induction xs as [|q xs IH];intros p i C D.
  - exact D.
  - cbn [valid_path] in C. destruct (u q) as [|r|r] eqn:A;[discriminate| |discriminate].
    apply andb_true_iff in C as [C R]. apply andb_true_iff in C as [C T].
    apply andb_true_iff in C as [M G]. apply N.eqb_eq in M. subst r.
    apply N.ltb_lt in G. apply N.leb_le in T.
    destruct (recorded _ _ _ q H ltac:(unfold initial_env;cbn [upto];lia))
      as (j & v & S0 & W & B).
    rewrite A in B. cbn [wanted] in B.
    cbn [length landing]. rewrite Nat.add_succ_l,<-Nat.add_succ_r.
    eapply IH;[exact R|]. eapply extend_link;[exact D|exact (proj2 B)|].
    rewrite W. exact (src_size _ _ _ S0).
Qed.

Definition path272 : list N := [
  6;10;53;57;60;63;66;69;73;115;121;124;127;130;133;135;
  137;139;144;147;150;152;157;159;163;248;253;255;258;261;266;307;
  309;314;320;324;328;330;370;374;376;380;383;384;386;388;431;435;
  438;440;444;448;452;455;464;471;474;476;479;483;486;493;496;499;
  502;507;511;558;561;564;568;572;575;578;584;586;590;594;603;609;
  612;616;619;621;623;628;632;636;640;644;648;653;657;660;665;668;
  673;675;678;680;685;693;696;701;704;746;751;756;760;767;769;776;
  780;783;786;792;795;798;840;842;845;850;854;858;862;866;868;874;
  877;880;882;885;889;892;934;936;940;980;983;1025;1029;1032;1037;1040;
  1045;1048;1053;1056;1060;1062;1066;1109;1113;1121;1124;1127;1131;1136;1140;1143;
  1146;1149;1151;1154;1156;1160;1164;1168;1173;1176;1178;1183;1186;1193;1196;1200;
  1203;1205;1208;1211;1216;1220;1223;1228;1232;1272;1276;1284;1289;1331;1371;1373;
  1422;1424;1434;1438;1442;1446;1450;1494;1497;1500;1503;1505;1510;1514;1520;1524;
  1567;1570;1573;1614;1616;1622;1626;1629;1633;1636;1638;1641;1644;1646;1651;1655;
  1658;1660;1666;1669;1671;1676;1682;1686;1728;1734;1736;1738;1743;1747;1755;1759;
  1763;1766;1774;1779;1782;1786;1787;1789;1795;1837;1840;1845;1852;1856;1860;1864;
  1868;1874;1880;1888;1893;1899;1902;1912;1916;1918;1921;1926;1930;1935;1939;2000
  ]%N.
Definition first_route : schedule := seek 2%N (path272++[2005%N]).
Lemma path_valid : valid_path first_route 2000 2 path272=true.
Proof. vm_compute. reflexivity. Qed.
Lemma last_link : first_route 2005%N=link 2000.
Proof. vm_compute. reflexivity. Qed.

Lemma complete_chain F : history first_route initial_env F ->
    (2000<=upto F)%N -> links 272 (table F 2000%N).
Proof.
  intros H L.
  destruct (recorded _ _ _ 2%N H ltac:(unfold initial_env;cbn [upto];lia)) as
     (j & v & S0 & W & _).
  assert (D : links 0 (table F 2%N)).
  { apply start_link. rewrite W. eapply Nat.le_trans;[|exact (src_size _ _ _ S0)].
    apply big2_raise;[lia|]. pose proof (src_level S0). lia. }
  exact (along_path path272 first_route F 2000 2 0 H L path_valid D).
Qed.

Theorem history_first F b :
  history first_route initial_env F -> (2005<peak fold55 (upto F))%N ->
  boxed fold55 (upto F) (table F) axB (b axB) ->
  exists j v, source (table F 2004%N) j v /\ table F 2005%N=raw j v /\
      first_j j /\ raw j v<size b.
Proof.
  intros A L B.
  destruct (recorded _ _ _ 2005%N A ltac:(unfold initial_env;unfold peak in *;cbn [upto];lia))
    as (j & v & T & W & H).
  rewrite last_link in H. cbn [wanted] in H.
  exists j,v. split;[exact T|]. split;[exact W|]. split.
  - exists (table F 2000%N). split;[apply complete_chain;[exact A|unfold peak in *;lia]|].
    exact (proj2 H).
  - rewrite <- W. exact (before_peak fold55 F _ b (hist_order A) L B).
Qed.
Print Assumptions history_first.
Print Assumptions history_next.
Print Assumptions history_step.
