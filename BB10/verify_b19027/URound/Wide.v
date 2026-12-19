(** The opening needs more than the 1,051 base-five digits used in
    each individual return. Its wider center is checked independently. *)
From URound Require Export Range.
From UReturn Require Export WordPower.
Set Default Goal Selector "!".
Open Scope Z_scope.
Local Notation I := Z.of_nat.
Definition long_prec := Prec 4096 351 1536.
Definition qw : Z := 0x6085f555ee9ea5ef993cb1527813a51b82c4ac112631c30668d3d335e009a368436017ae3fb8f0976ad6f587227599bbb2d33eabad16bc4f286b539e084f7dbaef8efb7743782070ade85b8b1e0dc31eefab7aa5a92e03b50f2dd960f58f7a4bd3fdbc8cfaac40f75ea01c05fc88aeea0670c633da33408cdd786480fe44fb29269a288d71dca4a72f62d51c1cc502324991226d33672ec161b87743c8542dc162500b5cf3822a3f0001502f1aa208ce1474255d3164eebef948eac7b0c1ce6e74290adfdbc86aeffd7267e57049e4c4beeea50794155f80f8c646176da3410e889703ebf9b25d524e096022edec0b45f675b24453c18790425a3ef6354bfb7dfc54605ce5e9db74afb48acc7985b69a5a4baf0fee18b14f1bb59963a8b11dba530d0cc905078b3921be5b63f1394d0e0debd9ac339e888aa05525c6839a866d025b92ec560a2d58e76d37ef22f6c191796ecf6f3a2e1a0f9ead7347d2247ab125fad582e97a4d08bd846946c68dfbce2246c060be2a159600965314bc0d0f38afe217e4afab57356f21c1b1d2dce980955404fce19c7aea85defe558980d65f3f5ba93c72ae9593081fb7fd0a176f8b61c90803708d71f2e3291af3e15ebf4632e32897bb29a535089439f4786d007a59c2955f6d026ef456d3d29f2ebb2ca00fcd646acbc58323024d53391864af48276f2f81a1eda76acaee07c20560cb083d3492e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000.
Definition xw : Z := 0x150862b8b01c6512bd87a09943c4021b1af7c5d51078294667b5052b0283f7ba37a845ad5b9436c36481a5c9f57e6c163b31734f035650c3e364db5c188b2e039a40b246d1b63765bc3f4be3bd119f97ff8610dbd7726e0e9a1f4c27f221db5ffd6b60600d6d2a4e204e18124d770154dfad439a330f5a30b0dcc594c8ca7aa074ecf69c19d40a10c6462596130b5de28f9097372ea0784609661ae638a5a71174d4e9e78b3e80e819019ddecb64bfcde5c154184d89d851217efdaa2875445f099f0c5b8b1f29bf37ed413301b909b8f51da505c7cbd6a983fe9f5de2e8cfefedce2bd8f88ff8c0ec399b0558f45cd79e65b68f9461009b417b16c83831fee3ef7ad55d1768c974e7253e34eceec9795face8fc400d46595a0c54c3b7af581aa7ffb3f69b85682bc201ec64680a71249015f5f6357348ac1502c9b08d45046db250a9d19fa9cae58be5ab8140d9ddb9c78cc214f5855c5df81a2afe90340f364d31931ec3286318c073702e401ca06be7f81ff649814d6df967eab25d56d2dfdec45e630286b99f407afb28fe3474fe7b9bb720c35e77c1a52bda4a6284218033f652af843457e413e182e5aa59ee3c9b45affe6adc68c3191e77c157f0c.
Definition yw : Z := 0x46f706eb67656ffdc96e89520f58b77ece0b2aebb95d3093072b9b061e1ce12331ee2845ca14ae2674c1f201bdac0c74c8866be7081837a3acb728c1c262a6a57de62b5cc7856d1d189192a6f07c745c66fdf382db37b0c8404ba60bc269529e8750b227519509691733e9ff02bb939eafdaf7a0460df3b77f09ee05a687b0f994d6154e8257b9805f61d6a261621b311c8d4ce696e8aa7df4a369b5a23fb50d095abf3a585208748d26f9a06665673fcac7876f1a6fdbd47193cb287909092dcc6002ec26c05c7364977c419cc971d7857ebee8443ee9bf5356dff02dc0e0907a2a7273b878d4e918642d44ac8ea392d8061af8529b1fb5493d57a28cc75c86c232707065d757add413127f67cfcd0db083d87a5c542bae44ef53cbf79cded206bc1fa9d5f92f2c0992898082739a976385f6589e64bc8b8eade9512a94c19550802616f97455ff717ebc28257ac84ced1c0f940364d9f833b8b9b9b3e8351af7161a1afc670f0a5ac73a1345992b9535bab05b5fd9c300c7cc95a42865b3ae7dbff246b539cb6ba9e00c7ee53ffa20fc4aaa632b83b28ff8e5cd91964af601e3ae116a0bb3734d4bf51b9cc3e13fb3b7590cdd9fc341217d735a855f2e.
Definition long_root := (radix 9 | yw - 2^xw).
Lemma xw_ok : 0<=xw.
Proof. apply Z.le_ngt. intro A. vm_compute in A. discriminate. Qed.
Lemma xw_test : (4*5^1536|40*yw-8-xw).
Proof. exists (0x7). vm_compute. reflexivity. Qed.
Lemma qw2 : (2^4096|qw).
Proof. exists (0x6085f555ee9ea5ef993cb1527813a51b82c4ac112631c30668d3d335e009a368436017ae3fb8f0976ad6f587227599bbb2d33eabad16bc4f286b539e084f7dbaef8efb7743782070ade85b8b1e0dc31eefab7aa5a92e03b50f2dd960f58f7a4bd3fdbc8cfaac40f75ea01c05fc88aeea0670c633da33408cdd786480fe44fb29269a288d71dca4a72f62d51c1cc502324991226d33672ec161b87743c8542dc162500b5cf3822a3f0001502f1aa208ce1474255d3164eebef948eac7b0c1ce6e74290adfdbc86aeffd7267e57049e4c4beeea50794155f80f8c646176da3410e889703ebf9b25d524e096022edec0b45f675b24453c18790425a3ef6354bfb7dfc54605ce5e9db74afb48acc7985b69a5a4baf0fee18b14f1bb59963a8b11dba530d0cc905078b3921be5b63f1394d0e0debd9ac339e888aa05525c6839a866d025b92ec560a2d58e76d37ef22f6c191796ecf6f3a2e1a0f9ead7347d2247ab125fad582e97a4d08bd846946c68dfbce2246c060be2a159600965314bc0d0f38afe217e4afab57356f21c1b1d2dce980955404fce19c7aea85defe558980d65f3f5ba93c72ae9593081fb7fd0a176f8b61c90803708d71f2e3291af3e15ebf4632e32897bb29a535089439f4786d007a59c2955f6d026ef456d3d29f2ebb2ca00fcd646acbc58323024d53391864af48276f2f81a1eda76acaee07c20560cb083d3492e). vm_compute. reflexivity. Qed.
Lemma qw3 : (3^351|qw-Q0).
Proof. exists (0x4d39345fb77dc140c18e3ed742c17195c8026c00febeae87a8097d2018d9cf2ce6f9364ed3bae7927ec56ddc9dbcf875a02ac3432bdad9af59c5986972d26f298969c8b9058cbba9845d4421b960100a9c1ce95fa5339890463cf3ac0614ab292893de1c47ac5f57ffcdfdc23395766cdda75ffded31b49d348ddce11138a94d092c06191749e35d89d29bfc8382b097d37a4cf92329e94d1e4572a55297b0e1f3651f42ba5f25eb14caea62143fc1fcf7802d7b89eb732393331f9a0e560d0bd03140e2eb9328b012e4c85375f9e3aaafa6dc6212606336e8c7b3e9f56a9286ee5d9a5c8ac426864d23c5b51ea39853110f3687fdd2c34a760279e7f9d1a497dea583d6120a5cfaf6fe3c1403ac182379837b3c3b7221ab8ae666217fcc3b10256d812ccbe58f89fbe7227af3059d9233eedc963ec39e1ebd45b4277a4823a1ab6db1a63877dfc6d0032fae5755f4b2de4013dc2fadcd4a91b6ea783ea6d43ce37c128db99f1191129ad708392cd115bdad414a03068bfbe86c26dd176073496cd03ebd375d276cc16650d9037d7087a9b28182a358980a4cd7b90b4713ee9607256d6d48b0510bcb2f6218aaf15591b0dced2e29a549a4f7ec40cf3f60c21eee6dac3f028e43825d4b4560aa77f67d7b2d6a05be65e62c5a5e792d3c25ff2bf15e89e93509159fc18969cc05e71c3a19a32b805404b1c14da09e0d968b513c54f1722542750d87c19e23aaf86e55962464745821701b3fba7b9c0c33ce3823ceb0120d531873c7a28cec692463754dbc2633526be3c49ecba7eb2f409bdd79f524ece779f6e955f87a94d15fde2eb29ee52c8141231e1810e2b7c2b523be764e84b0bfcb47677b9ea5491414dd60b034aaf5b9001f21f4f205bf1ab461c6fad3106dfc28732a751ef8ced6336e918f598458d886e556d453a3d22a5028be9ce211a59d14d5baa8c66c3a9166ffc8f3ff53de1275cc4316ba34a0d79dbe12508bf3a8acc0ee3d2a7c1081b3760109a3d88eda12631d68c86a0256c6e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000). vm_compute. reflexivity. Qed.
Lemma qw5 : (5^1536|xw+8-qw).
Proof. exists (-0x11485ab497fede0b02baef33026195f2a413786e5e8ad9f7f7907ed8fbe25d5272f4aa546124a067829b10dbee9cc1388e28575b2e0607090c928529e1e435d1b521d51ec169d34cbd161947466a73e10318ca381c2975941c8d6a72ba68ead446f6f0a77f9dff5f483b45194e1a8ca564be4359125ec3175bbebb462f032de257d69bbffabe52dfa8dc522e464c34ba7df496653287a67003862d880b29bfd0755f0f13eb0b35b335f176db3fdb474e01915773e7fc2c5fdbb5899106dc647e318aa268db292c2040b3d09d693715a3da9266aec05ffc1cd0d9a08a79b76b0549f3641c5609f172b34682f02cc07802dfec470b731b68071a2879e922f829b7264e61168137a2764e9b175575d65d2f53e34da413b8c389ca05763613cf1d66ee6c8d5138a82968b72d867df761a4e51ad8bff0dc840fea7cdb20d4537c6c8a48742f25a78d6f3789af5beab08e39c4e448cb5dd1deff5e08e5d31a06fdfacfb6952ec35a9d66eeaa8d43e2ff1a46f0ab6c8b66ed2847052d64c500217a912c3665fdee6fac1bcc913ce5d0f31ec97dce90cd3df9509e82d58078063b42eefb8f32a314a4a738cd9edc374ceaeb181d5431fd0b18de29f5a97b24e9019f4e97b232cbfd2446e569e427f7785f7ef390ea4684f108770b952e26155f0d7d120a6d7dde8a447ce445b7bf3023d62ce45be1ee8a84a2c8a3ee082aab0e3f973e99c7acc53bc3deef9489395f10271eeca02737095e4b95feb5f90939b04f6f7bc607f5c3af8fa21bd0657c2b5685c9485b4a2675e944f1235d551ecb08694a6b1e21a1c48ca0ec). vm_compute. reflexivity. Qed.

Local Opaque xw yw qw Nat.iter f big pulse Nat.pow evalR Z.pow Q0 factorM.
Lemma xw_fixed : long_root -> (4*5^1536|pulseZ xw-xw).
Proof.
 unfold long_root. rewrite radix_formula. change (3*2^(I 9)) with 1536.
 intros [r R]. destruct xw_test as [s S0]. exists (s-10*r).
 unfold pulseZ. replace (40*2^xw-8-xw) with
   ((40*yw-8-xw)-40*(yw-2^xw)) by ring. rewrite R,S0. ring.
Qed.
Lemma wide_c5 k : long_root -> (5^1536|hub5 k-qw).
Proof.
 intro G. eapply diff_trans5;[|exact qw5].
 unfold hub5,c5. rewrite Nat2Z.inj_add.
 replace (I (Nat.iter (k+5000+1200) pulse 0%nat)+I 8-(xw+8))
   with (I (Nat.iter (k+5000+1200) pulse 0%nat)-xw)
     by (change (I 8) with 8;ring).
 eapply Z.divide_trans;[exact (Z.divide_factor_r (5^1536) 4)|].
 eapply diff_trans5;[|exact (pulse_fp5 1536 xw 1200 ltac:(lia) xw_ok (xw_fixed G))].
 apply (stable_center5 _ _ _ _ 1199);lia.
Qed.
Lemma wide_near x : long_root -> near O x -> congr long_prec x qw.
Proof.
 intros G A. unfold congr,fits. rewrite Z.mul_1_l.
 change (2^4096*3^351*5^1536 | x-qw).
 apply join_power; [lia|lia|vm_compute;reflexivity| |].
 - apply join_power;[lia|lia|vm_compute;reflexivity| |].
   + apply Z.divide_sub_r; [|exact qw2]. pose proof (at2 A) as H.
     rewrite Z.sub_0_r in H. eapply power_lower;[|exact H]. unfold e2;lia.
   + eapply diff_div with (y:=Q0); [|exact qw3].
     eapply diff_div with (y:=hub3 O).
     * eapply power_lower;[|exact (at3 A)]. unfold e3;lia.
     * apply reverse_div. apply small3;pose proof large_10k;lia.
 - eapply diff_trans5 with (y:=hub5 O).
   + eapply power_lower;[|exact (at5 A)]. unfold e5;lia.
   + apply wide_c5,G.
Qed.
Lemma width_valid : long5 -> long_root -> certifies long_prec qw.
Proof.
 intros M G x j v B S. apply wide_near;[exact G|].
 apply deep_near;[exact M| |exact (src_input S)|].
 - pose proof (src_level S);lia.
 - pose proof (deep _ _ _ B S);pose proof large_100k;pose proof large_10k;lia.
Qed.

Theorem common4096 : (2^4096| I (commonA+10)-qw).
Proof.
  apply Z.divide_sub_r; [|exact qw2].
  destruct common_nest as [x [X0 J]].
  replace (commonA+10)%nat with (commonA+2+8)%nat by lia.
  rewrite J,Nat.sub_add by (apply pulse_many_min,X0).
  rewrite pulse_identity,Nat2Z.inj_mul,Nat2Z.inj_pow.
  change (I 2) with 2. set (e:=I (Nat.iter 142 pulse x)).
  exists (I 40 * 2^(e-4096)). unfold e.
  pose proof (pulse_iters 142 x X0). rewrite <-Z.mul_assoc,<-Z.pow_add_r by lia.
  f_equal. f_equal;lia.
Qed.

Theorem common1536 : long_root -> (5^1536 | I (commonA+10)-qw).
Proof.
 intro G. destruct common_extended as (a & n & A & N0 & H).
 replace (commonA+10)%nat with (commonA+2+8)%nat by lia.
 rewrite H,Nat2Z.inj_add.
 eapply diff_trans5;[|exact qw5].
 replace (I (Nat.iter n pulse a)+I 8-(xw+8))
    with (I (Nat.iter n pulse a)-xw) by (change (I 8) with 8;ring).
 eapply Z.divide_trans;[exact (Z.divide_factor_r (5^1536) 4)|].
 eapply diff_trans5;[|exact (pulse_fp5 1536 xw 1200 ltac:(lia) xw_ok (xw_fixed G))].
 apply (stable_center5 _ _ _ _ 1199);lia.
Qed.

Lemma initial_long : long_root -> congr long_prec (I R0) qw.
Proof.
 intro G. unfold congr,fits. rewrite Z.mul_1_l.
 change (2^4096*3^351*5^1536 | I (commonA+10)-qw).
 apply join_power;[lia|lia|vm_compute;reflexivity| |].
 - apply join_power;[lia|lia|vm_compute;reflexivity|exact common4096|].
   eapply diff_div with (y:=Q0);[exact common23_three|exact qw3].
 - exact (common1536 G).
Qed.

Section LongOpening.
Variables (M:long5) (G:long_root).
Definition wide_style := wide long_prec qw (width_valid M G).
Definition wide_bank :=
 Bank 0 (Store (plusC (fresh wide_style 0) (-10)) false (lit 3) 0 absent absent) [].
Lemma wide_opening : realizes initial_env wide_bank blank_state.
Proof.
 assert (D:congr long_prec (I R0) qw).
 { exact (initial_long G). }
 assert (A:natural initial_env (fresh wide_style 0) R0).
 { split; [exact (direct_box 0 (fun _=>R0) 0 ltac:(lia))|]. split; [exact D|]. apply quiet_affine,D. }
 split;[exact rank0_ok|]. split;[reflexivity|].
 split;[|split;constructor].
 unfold sound,wide_bank,blank_state. cbn [heightC flagC levelC credit front back remH flag vec slots counters].
 split.
 - unfold natural. pose proof (plus_ok initial_env _ _ (-10) rank0_ok A) as G0.
   replace (I R0 + -10) with (I commonA) in G0 by (unfold R0;lia). exact G0.
 - split;[reflexivity|]. split.
   + unfold vlevel. rewrite common_length. reflexivity.
   + exists unseen,unseen. split;[constructor|]. split;[constructor|exact initial_kept].
Qed.
Definition follow_wide u b ps cut k :=
 match replay wide_style u b (firstn cut ps) with
 | Some t=>replay (focus k) u (activate (width k (rank t)) t) (skipn cut ps)
 | None=>None end.
Theorem follow_wide_ok u b ps cut k a E c :
 raw_class -> realizes E b c -> follow_wide u b ps cut k=Some a ->
 exists F d,history u E F /\ executes ps c d /\ realizes F a d /\ focused F k.
Proof.
 intros M0 R. unfold follow_wide.
 destruct (replay _ _ _ _) as [t|] eqn:L;[|discriminate].
 intros T. destruct (replay_ok _ _ _ _ _ L E c M0 R) as (G0 & e & P & X & W).
 destruct (activate_ok _ _ _ (width k (rank t)) W) as [z U].
 destruct (replay_ok _ _ _ _ _ T _ _ M0 U) as (F & d & Y & Z0 & V).
 exists F,d. split.
 - eapply combine_history; [exact (progress_history _ _ _ _ P)|exact (progress_history _ _ _ _ Y)].
 - split;[rewrite <-(firstn_skipn cut ps);eapply executes_cat;eauto|].
   split;[exact V|]. rewrite <-(proj1 (proj2 W)) in Y. eapply focus_ok;eauto.
Qed.
End LongOpening.
Print Assumptions wide_opening.
Print Assumptions follow_wide_ok.
