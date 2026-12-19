(** Check the model constants against the factored scalar data.
    No divisibility assumption on an input vector is used here. *)
From PairRound Require Export Interface.
Set Default Goal Selector "!".
Open Scope Z_scope.
Local Opaque Nat.iter f big pulse Nat.pow evalR Z.pow Q0 factorM.
Local Notation I := Z.of_nat.

Definition each_axis (P:axis->bool) := P axX && P axJ && P axB && P axA.
Lemma each_ok P : each_axis P=true -> forall i,P i=true.
Proof.
 unfold each_axis. rewrite !andb_true_iff.
 intros [[[X J] B] A] [];assumption.
Qed.
Definition multiple_of p e x := x mod (p^e)=?0.
Lemma multiple_ok p e x :
 0<p -> 0<=e -> multiple_of p e x=true -> (p^e|x).
Proof.
 intros P E. unfold multiple_of. rewrite Z.eqb_eq,Z.mod_divide by
   (apply Z.pow_nonzero;lia). auto.
Qed.

Definition numeric_test m (loss eta:nat) b a u :=
 (40<=?loss)%nat && (in5 m<=?1051) && (out5 m<=?1051) &&
 (eigenvalue m=?a) && (seed m=?u) &&
 each_axis (fun i=> 2*entries (common m) i+
  entries (column m) i*(dj (project m)+da (project m))=?factorM*indicator i) &&
 multiple_of 2 (1803-128) a && multiple_of 3 (351-8) a &&
 each_axis (fun i=>multiple_of 2 1802 (entries (shift_out m) i)) &&
 each_axis (fun i=>multiple_of 3 351 (entries (shift_out m) i)) &&
 each_axis (fun i=>multiple_of 5 (in5 m+1051)
  (entries (column m) i * 5^(I eta+2*I loss))) &&
 each_axis (fun i=>multiple_of 5 (out5 m+1051)
  (entries (column m) i * 5^(I eta+I loss+960))) &&
 each_axis (fun i=>multiple_of 5 (out5 m+1051)
  (entries (column m) i*b-factorM*entries (shift_out m) i)).

Lemma numeric_ok m loss off eta b a u :
 Swing.swing loss off eta a u b ->
 numeric_test m loss eta b a u=true ->
 correct m loss off.
Proof.
 intros S. unfold numeric_test. rewrite !andb_true_iff,Nat.leb_le,!Z.leb_le,!Z.eqb_eq.
 intros [[[[[[[[[[[[L I0] I1] A] B] C] D] E] F] G] J] K] Z0].
 subst a u. exists eta,b. split;[|exact S]. constructor.
 - exact L.
 - auto.
 - intros i. apply Z.eqb_eq. exact (each_ok _ C i).
 - apply multiple_ok;[lia|lia|exact D].
 - apply multiple_ok;[lia|lia|exact E].
 - intro i. apply multiple_ok;[lia|lia|exact (each_ok _ F i)].
 - intro i. apply multiple_ok;[lia|lia|exact (each_ok _ G i)].
 - intro i. apply multiple_ok;[lia|unfold in5;lia|exact (each_ok _ J i)].
 - intro i. apply multiple_ok;[lia|unfold out5;lia|exact (each_ok _ K i)].
 - intro i. apply multiple_ok;[lia|unfold out5;lia|exact (each_ok _ Z0 i)].
Qed.
Print Assumptions numeric_ok.
