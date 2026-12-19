(** The first pivot follows a selected chain of 538 links. At later
    pivots and at the peak of every ordinary phase a single leap
    suffices. All indices are zero-based indices into the exposure table. *)
From PairRound Require Export Shape.
From PairFour Require Export Growth4.
From GCert Require Import Lower.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque Nat.iter f big pulse Nat.pow evalR factorM Q0 raw.
Local Notation I := Z.of_nat.

Definition jump_route (i:N) : schedule :=
  fun q=>if N.eqb q i then leap 1 else skip.
Definition first_j j := exists x, links 537 x /\ x<=4*(2*j+6).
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

Definition path537 : list N := [
  6;10;53;57;60;63;66;69;73;115;121;124;127;130;133;135;
  137;139;144;147;150;152;157;159;163;248;251;254;257;260;263;267;
  271;312;317;323;326;329;331;334;337;345;347;353;357;363;368;371;
  374;376;383;386;390;394;400;402;408;412;415;420;429;433;442;446;
  450;458;462;465;577;581;588;591;596;600;643;648;657;661;667;671;
  677;682;688;695;698;702;706;710;713;715;719;722;727;731;733;742;
  748;750;755;760;764;772;779;782;788;793;797;800;805;811;814;818;
  821;864;871;874;916;957;962;964;970;975;979;982;985;991;995;998;
  1003;1006;1045;1047;1050;1053;1056;1060;1064;1068;1071;1074;1078;1081;1083;1087;
  1093;1108;1115;1121;1126;1129;1171;1177;1181;1184;1188;1190;1233;1238;1241;1243;
  1249;1252;1258;1261;1266;1269;1274;1277;1282;1285;1290;1296;1300;1305;1310;1313;
  1353;1357;1400;1441;1482;1486;1488;1491;1494;1565;1568;1572;1574;1578;1585;1588;
  1594;1597;1600;1603;1606;1611;1615;1618;1622;1626;1629;1634;1640;1646;1649;1654;
  1658;1663;1667;1669;1673;1676;1680;1683;1685;1690;1693;1696;1700;1702;1710;1713;
  1716;1721;1725;1732;1735;1737;1741;1744;1748;1753;1756;1760;1763;1768;1772;1774;
  1779;1781;1784;1786;1790;1794;1801;1804;1807;1809;1811;1851;1856;1859;1862;1865;
  1868;1871;1878;1881;1921;1923;1926;1928;1934;1938;1941;1946;1949;1952;1958;1961;
  1964;1970;1972;1982;1985;1988;2052;2055;2067;2072;2076;2079;2085;2090;2093;2095;
  2101;2104;2107;2149;2156;2161;2163;2166;2169;2172;2175;2182;2186;2191;2194;2197;
  2200;2277;2318;2322;2326;2330;2332;2338;2343;2349;2354;2359;2364;2406;2408;2411;
  2413;2457;2500;2503;2545;2549;2554;2561;2564;2566;2571;2576;2581;2584;2590;2595;
  2600;2607;2611;2655;2657;2663;2665;2671;2674;2684;2688;2691;2695;2697;2736;2738;
  2783;2787;2789;2792;2795;2798;2800;2803;2805;2816;2825;2830;2834;2838;2841;2843;
  2848;2852;2861;2866;2871;2874;2877;2880;2882;2886;2891;2896;2901;2905;2908;2911;
  2913;2916;2919;2922;2964;2970;2974;3022;3026;3033;3036;3041;3045;3051;3055;3058;
  3063;3068;3074;3077;3081;3085;3087;3090;3094;3098;3101;3145;3147;3151;3153;3159;
  3166;3174;3179;3185;3187;3192;3195;3197;3202;3205;3207;3213;3217;3222;3226;3230;
  3234;3236;3240;3243;3245;3287;3290;3293;3296;3301;3305;3308;3311;3314;3320;3323;
  3329;3332;3372;3375;3378;3418;3420;3422;3428;3431;3434;3476;3479;3482;3486;3487;
  3489;3492;3494;3498;3502;3505;3508;3511;3514;3517;3519;3523;3525;3528;3531;3537;
  3540;3543;3545;3548;3556;3558;3560;3564;3567;3572;3617;3619;3623;3626;3631;3639;
  3643;3647;3652;3655;3657;3662;3668;3673;3675;3678;3681;3684;3690;3692;3698;3702;
  3744;3747;3752;3756;3760;3765;3770;3774;3779;3783;3786;3789;3799;3804;3808;3815;
  3819;3825;3830;3833;3838;3841;3851;3855;3895
  ]%N.
Definition first_route : schedule := seek 2%N (path537++[3898%N]).
Lemma path_valid : valid_path first_route 3895 2 path537=true.
Proof. vm_compute. reflexivity. Qed.
Lemma last_link : first_route 3898%N=link 3895.
Proof. vm_compute. reflexivity. Qed.

Lemma complete_chain F : history first_route initial_env F ->
    (3895<=upto F)%N -> links 537 (table F 3895%N).
Proof.
  intros H L.
  destruct (recorded _ _ _ 2%N H ltac:(unfold initial_env;cbn [upto];lia)) as
     (j & v & S0 & W & _).
  assert (D : links 0 (table F 2%N)).
  { apply start_link. rewrite W. eapply Nat.le_trans;[|exact (src_size _ _ _ S0)].
    apply big2_raise;[lia|]. pose proof (src_level S0). lia. }
  exact (along_path path537 first_route F 3895 2 0 H L path_valid D).
Qed.

Theorem history_first F b :
  history first_route initial_env F -> (3898<peak fold64 (upto F))%N ->
  boxed fold64 (upto F) (table F) axB (b axB) ->
  exists j v, source (table F 3897%N) j v /\ table F 3898%N=raw j v /\
      first_j j /\ raw j v<size b.
Proof.
  intros A L B.
  destruct (recorded _ _ _ 3898%N A ltac:(unfold initial_env;unfold peak in *;cbn [upto];lia))
    as (j & v & T & W & H).
  rewrite last_link in H. cbn [wanted] in H.
  exists j,v. split;[exact T|]. split;[exact W|]. split.
  - exists (table F 3895%N). split;[apply complete_chain;[exact A|unfold peak in *;lia]|].
    exact (proj2 H).
  - rewrite <- W. exact (before_peak fold64 F _ b (hist_order A) L B).
Qed.
Print Assumptions history_first.
Print Assumptions history_next.
Print Assumptions history_step.
