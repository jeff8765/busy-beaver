(** The first pivot follows a selected chain of 362 links. At later
    pivots and at the peak of every ordinary phase a single leap
    suffices. All indices are zero-based indices into the exposure table. *)
From URound Require Export Shape.
From UFour Require Export Growth4.
From GCert Require Import Lower.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque Nat.iter f big pulse Nat.pow evalR factorM Q0 raw.
Local Notation I := Z.of_nat.

Definition jump_route (i:N) : schedule :=
  fun q=>if N.eqb q i then leap 1 else skip.
Definition first_j j := exists x, links 361 x /\ x<=4*(2*j+6).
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

Definition path361 : list N := [
  6;10;53;57;60;63;66;69;73;115;121;124;127;130;133;135;
  137;139;144;147;150;152;157;159;163;248;253;255;258;261;266;272;
  276;281;285;331;336;339;343;350;354;358;361;364;366;372;376;378;
  383;386;389;392;397;401;409;496;500;503;510;515;518;521;524;529;
  532;538;542;544;551;554;564;568;571;574;578;621;625;628;638;643;
  648;653;656;659;665;667;672;676;681;687;689;692;696;701;744;748;
  751;754;761;766;772;774;820;823;829;834;842;884;888;894;902;905;
  909;912;916;919;922;924;927;930;933;938;941;944;947;949;951;958;
  961;963;1006;1012;1018;1021;1086;1090;1095;1103;1107;1110;1113;1116;1119;1122;
  1125;1128;1136;1139;1142;1146;1190;1200;1204;1207;1210;1214;1218;1221;1223;1228;
  1233;1236;1238;1240;1245;1248;1250;1254;1257;1262;1304;1306;1374;1377;1385;1389;
  1394;1399;1402;1407;1415;1418;1463;1469;1474;1478;1481;1553;1556;1560;1562;1564;
  1567;1570;1573;1575;1584;1587;1591;1594;1597;1601;1604;1607;1610;1614;1618;1624;
  1627;1630;1637;1640;1643;1649;1657;1660;1664;1673;1678;1681;1683;1685;1688;1732;
  1735;1739;1741;1744;1747;1750;1753;1758;1767;1771;1777;1782;1786;1788;1793;1799;
  1802;1805;1811;1817;1819;1822;1824;1827;1830;1872;1874;1878;1881;1886;1890;1893;
  1900;1905;1908;1912;1924;1928;1932;1934;1938;1942;1945;1949;1951;1958;2015;2021;
  2028;2031;2035;2038;2041;2048;2050;2054;2057;2064;2067;2070;2072;2076;2078;2081;
  2085;2088;2091;2094;2108;2151;2155;2158;2160;2164;2166;2171;2173;2177;2182;2189;
  2241;2244;2246;2249;2253;2262;2265;2268;2271;2273;2276;2284;2290;2294;2299;2301;
  2304;2306;2309;2353;2357;2360;2363;2368;2371;2376;2387;2392;2433;2437;2441;2444;
  2447;2450;2452;2454;2462;2466;2469;2473;2475;2479;2482;2485;2491;2493;2498;2505;
  2550;2554;2557;2560;2564;2569;2572;2577;2580]%N.
Definition first_route : schedule := seek 2%N (path361++[2583%N]).
Lemma path_valid : valid_path first_route 2580 2 path361=true.
Proof. vm_compute. reflexivity. Qed.
Lemma last_link : first_route 2583%N=link 2580.
Proof. vm_compute. reflexivity. Qed.

Lemma complete_chain F : history first_route initial_env F ->
    (2580<=upto F)%N -> links 361 (table F 2580%N).
Proof.
  intros H L.
  destruct (recorded _ _ _ 2%N H ltac:(unfold initial_env;cbn [upto];lia)) as
     (j & v & S0 & W & _).
  assert (D : links 0 (table F 2%N)).
  { apply start_link. rewrite W. eapply Nat.le_trans;[|exact (src_size _ _ _ S0)].
    apply big2_raise;[lia|]. pose proof (src_level S0). lia. }
  exact (along_path path361 first_route F 2580 2 0 H L path_valid D).
Qed.

Theorem history_first F b :
  history first_route initial_env F -> (2583<peak fold140 (upto F))%N ->
  boxed fold140 (upto F) (table F) axB (b axB) ->
  exists j v, source (table F 2582%N) j v /\ table F 2583%N=raw j v /\
      first_j j /\ raw j v<size b.
Proof.
  intros A L B.
  destruct (recorded _ _ _ 2583%N A ltac:(unfold initial_env;unfold peak in *;cbn [upto];lia))
    as (j & v & T & W & H).
  rewrite last_link in H. cbn [wanted] in H.
  exists j,v. split;[exact T|]. split;[exact W|]. split.
  - exists (table F 2580%N). split;[apply complete_chain;[exact A|unfold peak in *;lia]|].
    exact (proj2 H).
  - rewrite <- W. exact (before_peak fold140 F _ b (hist_order A) L B).
Qed.
Print Assumptions history_first.
Print Assumptions history_next.
Print Assumptions history_step.
