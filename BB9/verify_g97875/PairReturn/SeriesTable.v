(** There are at most 240 binomial terms. A small witness for each
    denominator specifies an integer reciprocal after scaling by 125. *)
From Coq Require Import ZArith Lia List Ring.
From PairReturn Require Export SeriesWord.
Import ListNotations.
Set Default Goal Selector "!".
Local Open Scope Z_scope.
Local Notation I := Z.of_nat.
Definition adjustments : list Z := [1;2;3;0;5;6;7;8;1;10;11;12;13;2;15;16;17;8;3;20;21;7;23;0;25;17;27;6;5;30;31;32;33;6;35;27;27;38;7;40;41;27;43;8;7;26;47;6;1;50;51;25;17;10;55;8;35;42;11;60;61;62;63;12;65;52;67;53;13;70;71;9;27;2;27;76;77;57;15;17;81;71;83;16;27;35;87;85;17;90;7;92;73;8;95;96;55;98;3;14;101;39;103;20;25;71;71;82;21;101;111;7;65;7;35;116;101;118;23;10;121;122;123;0;125;123;127;113;25;47;131;27;119;17;135;18;53;82;27;26;141;142;143;6;9;104;27;124;5;92;103;152;153;30;155;143;57;131;31;76;17;123;163;32;71;35;167;25;33;8;27;137;35;6;175;101;85;72;35;180;181;182;7;27;185;186;167;125;27;41;191;192;193;38;55;65;197;78;7;119;115;6;203;40;39;53;207;65;41;63;131;212;71;27;71;216;191;155;43;220;101;108;223;8;7;201;179;213;7;230;151;217;233;26;219;215;237;70;47].
Definition numer5 k := 125*(1+precision5*k).
Definition recip5 j k := numer5 k / I (S (S j)).
Fixpoint tableTest5 j (ks:list Z) :=
 match ks with
 | []=>true
 | k::tail=> (Z.eqb (I (S (S j))*recip5 j k) (numer5 k) && tableTest5 (S j) tail)%bool
 end.
Fixpoint table5 j (ks:list Z) :=
 match ks with
 | [] => []
 | k::tail => word5 (recip5 j k) :: table5 (S j) tail
 end.
Lemma table5_length j ks : length (table5 j ks) = length ks.
Proof.
  revert j. induction ks as [|k tail IH];intros j;[reflexivity|].
  cbn [table5 length]. rewrite IH. reflexivity.
Qed.
Lemma table5_good j ks : tableTest5 j ks=true -> coeffsGood j (table5 j ks).
Proof.
  revert j. induction ks as [|k tail IH];intros j E;[constructor|].
  cbn [tableTest5] in E.
  apply Bool.andb_true_iff in E. destruct E as [H T].
  apply Z.eqb_eq in H. split;[|exact (IH _ T)].
  exists (recip5 j k). split;[apply word5_ok|].
  rewrite H. unfold numer5. exists k. ring.
Qed.
Definition coeffTable := table5 0 adjustments.
Lemma coeff_length : length coeffTable=239%nat.
Proof. unfold coeffTable. rewrite table5_length. reflexivity. Qed.
Lemma coeff_ok : coeffsGood 0 coeffTable.
Proof. apply table5_good. vm_compute. reflexivity. Qed.
Print Assumptions coeff_ok.
