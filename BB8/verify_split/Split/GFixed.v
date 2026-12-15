(** A single fixed point suffices: each application of E lifts the
    congruence by one power of 15, after an initial size threshold. *)
From Split Require Export GPower.
Set Default Goal Selector "!".
Open Scope Z_scope.

Definition wideMod := 2^560 * level15 272.
Definition qWide := 203991576571417808721884320971740610979314892788707107329886660620617121126748984758405651698393724498741610041389041282859323616203977563040595716786970672754266264334486467546485193342522334088184285862804653033136078607074843717508605822205825767641455564957364178249755932002653213150204126423959769152829212696168618887479696232132852737901128100805395483003450885266966358515751138946083813708796668955860475431973355150296672275523043458107996263450984689542615857093418672032055296.
Definition fixedPos := 8159663062856712348875372838869624439172595711548284293195466424824684845069959390336226067935748979949664401655561651314372944648159102521623828671478826910170650573379458701859407733700893363527371434512186121325443144282993748700344232888233030705658222598294567129990237280106128526008165056958390766113168507846744755499187849285314109516045124032215819320138035410678654340630045557843352548351866758234419017278934206011866891020921738324319850538039387581704634283736746881282211832%positive.
Definition fixedArg := Z.pos fixedPos.
Lemma fixed_repr : fixedArg = 40*qWide-8.
Proof. reflexivity. Qed.
Lemma fixed_large : 560<=fixedArg.
Proof. discriminate. Qed.
Lemma wide_factor : wideMod = Mz*3^240.
Proof. reflexivity. Qed.
Lemma wide_gap : qWide = Qz+Mz*2213570366614195036231257325855804960608139553888216580686630535023415121679595723443095149417496024340993252822670.
Proof. reflexivity. Qed.
Lemma wide_nonzero : wideMod<>0.
Proof. discriminate. Qed.
(** A shorter verification of the fixed point. Reduce the exponent
    independently for the two odd factors. The period proof uses only
    the binomial identity in GPower. Bézout witnesses reassemble the
    three congruences. All numerical equalities are checked in Coq. *)
Definition levelP (p:Z) (n:nat) := p^Z.of_nat n.
Lemma levelP_S : forall p n, levelP p (S n)=p*levelP p n.
Proof. intros. unfold levelP. rewrite Nat2Z.inj_succ,Z.pow_succ_r by lia. reflexivity. Qed.
Lemma lift_p : forall p d a, 0<=p -> (p|d) -> (d|a-1) -> (p*d | a^p-1).
Proof.
  intros p d a P [u H] [k K].
  destruct (power_linear (k*d) (Z.to_nat p)) as [t T].
  rewrite Z2Nat.id in T by lia. replace a with (1+k*d) by lia.
  rewrite T. exists (k+k*k*u*t). rewrite H. ring.
Qed.
Lemma period_p : forall p, 0<p -> (p|15) -> forall n,
    (levelP p (S n) | 2^(4*levelP p n)-1).
Proof.
  intros p P D n. induction n as [|n IH].
  - rewrite levelP_S. change (p*1|15). rewrite Z.mul_1_r. exact D.
  - assert (L:0<levelP p n) by (unfold levelP;apply Z.pow_pos_nonneg;lia).
    replace (4*levelP p (S n)) with (4*levelP p n*p) by (rewrite levelP_S;ring).
    rewrite Z.pow_mul_r by lia. rewrite levelP_S.
    apply lift_p;[lia|rewrite levelP_S;exists (levelP p n);ring|exact IH].
Qed.
Lemma reduce_exponent : forall p n x q u t r,
    0<p -> (p|15) -> 0<=q -> x=Z.pos u+4*levelP p n*q ->
    pow2mod (levelP p (S n)) u=r -> (levelP p (S n)|t-r) ->
    (levelP p (S n)|2^x-t).
Proof.
  intros p n x q u t r P D H E W [k K].
  assert (L:0<levelP p n) by (unfold levelP;apply Z.pow_pos_nonneg;lia).
  assert (N:levelP p (S n)<>0) by (rewrite levelP_S;nia).
  destruct (power_mod_one _ q _ H (period_p _ P D n)) as [v V].
  rewrite pow2mod_ok,Z.mod_eq in W by exact N.
  exists (2^(Z.pos u)*v + 2^(Z.pos u)/levelP p (S n)-k).
  rewrite E,Z.pow_add_r,Z.pow_mul_r by nia.
  replace ((2^(4*levelP p n))^q) with (1+v*levelP p (S n)) by lia.
  replace t with (k*levelP p (S n)+r) by lia. rewrite <- W. ring.
Qed.
Lemma combine : forall a b x u v,
    u*a+v*b=1 -> (a|x) -> (b|x) -> (a*b|x).
Proof.
  intros a b x u v E [m M] [n N]. exists (u*n+v*m).
  replace x with ((u*a+v*b)*x) by (rewrite E;ring).
  rewrite Z.mul_add_distr_r.
  replace (u*a*x) with (u*a*(n*b)) by now rewrite <-N.
  replace (v*b*x) with (v*b*(m*a)) by now rewrite <-M. ring.
Qed.

Lemma pow_check_3 : pow2mod (levelP 3 272) 1416507927016394535332097916322551916596770762947974920787212122949019420394833315081733582083836502305874060358021228884794478316%positive=3426265602310493646556058012024017417718971604501080366333577794120182027286469668643159522679334585776789954114900038541613515388.
Proof. vm_compute. reflexivity. Qed.
Lemma fixed_3 : (levelP 3 272 | 2^fixedArg-qWide).
Proof.
  apply (reduce_exponent 3 271 fixedArg 1022709300508174242781434064603585605055034768291867292474163976457000580175658451850738262612004949083570893787890829393274862627143071540175964173913939501402159837132853348856740706985849296578993226497705205806698799594287138353021739586755486736114366674865458138093579250411194938297648359993879451274282570712089785911850623836069802316293452821288267657 1416507927016394535332097916322551916596770762947974920787212122949019420394833315081733582083836502305874060358021228884794478316%positive qWide 3426265602310493646556058012024017417718971604501080366333577794120182027286469668643159522679334585776789954114900038541613515388).
  - lia.
  - exists 5. reflexivity.
  - discriminate.
  - reflexivity.
  - exact pow_check_3.
  - exists 34090310016939141426047802153452853501834492276395576415805465881900019339188615061691275420400164969452363126263027646442495420904769051339198805797131316713405327904428444961891356899528309885966440883256840193556626653142904611767391319558516224537145555828848604603119308347039831276588278666462648375809419023736326197061687461202326743876448427376275588. reflexivity.
Qed.
Lemma pow_check_5 : pow2mod (levelP 5 272) 946721559492175235894224451411457662438167383724720096920301996998530015005283085651414309521922845044138927943579786680255346483695695378897553455894547717517932653411333516638849055649332%positive=12937860519444695330724358824091059726005656877994539751268267255682440006813087577647995186538772042728484375400778627853430939582342800953472597072354567793268334925465356676662995762524046.
Proof. vm_compute. reflexivity. Qed.
Lemma fixed_5 : (levelP 5 272 | 2^fixedArg-qWide).
Proof.
  apply (reduce_exponent 5 271 fixedArg 774000175940187934362643290017312922061021860095296465352412375273789002845994945856115088972529357529929679160307711271985441576551576093601517433920030331735048342561262497798360145832294383541024317699419081444630452606883838981895268833014940348470284048066858621399599449999894442706955902834549 946721559492175235894224451411457662438167383724720096920301996998530015005283085651414309521922845044138927943579786680255346483695695378897553455894547717517932653411333516638849055649332%positive qWide 12937860519444695330724358824091059726005656877994539751268267255682440006813087577647995186538772042728484375400778627853430939582342800953472597072354567793268334925465356676662995762524046).
  - lia.
  - exists 3. reflexivity.
  - discriminate.
  - reflexivity.
  - exact pow_check_5.
  - exists 15480003518803758687252865800346258441220437201905929307048247505475780056919898917122301779450587150598593583206154225439708831531031521872030348678400606634700966851225249955967202916645887670820486353988381628892609052137676779637905376660298806969405680961337172427991988999997888854139118056690. reflexivity.
Qed.
Lemma fixed_2 : (2^560|2^fixedArg-qWide).
Proof.
  assert (R:(2^560|2^fixedArg)).
  { exists (2^(fixedArg-560)). pose proof fixed_large.
    rewrite <-Z.pow_add_r by lia. replace (fixedArg-560+560) with fixedArg by lia. reflexivity. }
  apply Z.divide_sub_r; [exact R|exists 54052360253974685463637329333831607329032367117710817083243376962904524273613016000666353930985813277399029633646331758602623843517663279520227154443773493742752999381307485520431551066936266037035679888749122399239191451036884089023824161854752807536573643879626454063770642806954106678807658355630785120359086691949446;reflexivity].
Qed.
Lemma fixed_residue : (wideMod | 2^fixedArg-qWide).
Proof.
  change (2^560*(levelP 3 272*levelP 5 272) | 2^fixedArg-qWide).
  eapply (combine _ _ _ 76717183229091455060773020565621228608787399915919408973239405790973554766510494912477793344406019380749784248429723704177849768081455768687433830843987340582334553039828530230617277809358038824863023265889483242348402991180643291959978257966219246457226187435730422151361531358528788006492442392853127702786817835464276 (-3671704801678793900522808340046145823410345778814134389283358345113013661614593182425878995901650269478094717777136604039562706219247166106182095357494661149416602724095));[reflexivity|exact fixed_2|].
  eapply (combine _ _ _ 10336303213167077150752750006737811154209184024809197855893291506129198540620977579520995491019387344336742876363315252190763991184962096413809598576016310581822390405712283584092073496685211 (-4693592109656483944424075036473503312399846516163658376905658410284305581272358569468005399571315513775975790329697605763105355994));[reflexivity|exact fixed_3|exact fixed_5].
Qed.
Local Opaque fixedArg qWide.

Definition stepZ (x:Z) := 40*2^x-8.
Lemma stepZ_base : forall x, 0<=x -> 32<=stepZ x.
Proof.
  intros x H. unfold stepZ. pose proof (Z.pow_pos_nonneg 2 x ltac:(lia) H). lia.
Qed.
Lemma stepZ_large : forall x, 6<=x -> 560<=stepZ x.
Proof.
  intros x H. unfold stepZ. pose proof (Z.pow_le_mono_r 2 6 x ltac:(lia) H). lia.
Qed.
Lemma stepZ_four : forall x, (4 | stepZ x - fixedArg).
Proof. intros x. exists (10*(2^x-qWide)). unfold stepZ. rewrite fixed_repr. ring. Qed.

Lemma stepZ_lift : forall i x, (S i<=272)%nat -> 560<=x ->
   (4*level15 i | x-fixedArg) ->
   (4*level15 (S i) | stepZ x-fixedArg).
Proof.
  intros i x L H K.
  pose proof (power_lift i x fixedArg H fixed_large K) as J.
  assert (A : (level15 (S i) | 2^x-2^fixedArg)).
  { eapply Z.divide_trans; [|exact J]. apply Z.divide_mul_r,Z.divide_refl. }
  assert (B : (level15 (S i) | 2^fixedArg-qWide)).
  { eapply Z.divide_trans; [|exact fixed_residue].
    unfold wideMod. apply Z.divide_mul_r,level15_div,L. }
  pose proof (Z.divide_add_r _ _ _ A B) as [k T].
  replace (2^x-2^fixedArg+(2^fixedArg-qWide)) with (2^x-qWide) in T by ring.
  exists (10*k). unfold stepZ. rewrite fixed_repr.
  replace (40*2^x-8-(40*qWide-8)) with (40*(2^x-qWide)) by ring. rewrite T. ring.
Qed.

Lemma stepZ_tower : forall i x, (i<=272)%nat -> 560<=x -> (4 | x-fixedArg) ->
    560<=Nat.iter i stepZ x /\ (4*level15 i | Nat.iter i stepZ x-fixedArg).
Proof.
  induction i as [|i I]; intros x L H K.
  - split; assumption.
  - destruct (I x ltac:(lia) H K) as [T U]. rewrite Nat.iter_succ. split.
    + apply stepZ_large. lia.
    + apply stepZ_lift; [exact L|exact T|exact U].
Qed.
Lemma divide_chain : forall d a b c, (d|a-b+(b-c)) -> (d|a-c).
Proof. intros d a b c H. replace (a-c) with (a-b+(b-c)) by ring. exact H. Qed.
Lemma stabilize : forall x, 0<=x ->
    (wideMod | 2^(Nat.iter 274 stepZ x)-qWide).
Proof.
  intros x H.
  pose proof (stepZ_base x H) as H1.
  pose proof (stepZ_large (stepZ x) ltac:(lia)) as H2.
  pose proof (stepZ_large (stepZ (stepZ x)) ltac:(lia)) as H3.
  pose proof (stepZ_tower 271 _ ltac:(lia) H3 (stepZ_four _)) as [J K].
  pose proof (power_lift 271 _ _ J fixed_large K) as D.
  pose proof (Z.divide_add_r wideMod _ _ D fixed_residue) as T.
  replace (274%nat) with (271+3)%nat by reflexivity. rewrite Nat.iter_add.
  exact (divide_chain _ _ _ _ T).
Qed.

Lemma shrink_modulus : forall y, (wideMod | y-qWide) ->
    exists t, y=Qz+Mz*t.
Proof.
  intros y [k K]. exists (k*3^240+2213570366614195036231257325855804960608139553888216580686630535023415121679595723443095149417496024340993252822670).
  replace y with (y-qWide+qWide) by ring. rewrite K,wide_factor,wide_gap. ring.
Qed.
Theorem fixed_iterates : forall x, 0<=x ->
    exists t, 2^(Nat.iter 274 stepZ x)=Qz+Mz*t.
Proof.
  intros x H. exact (shrink_modulus _ (stabilize _ H)).
Qed.
