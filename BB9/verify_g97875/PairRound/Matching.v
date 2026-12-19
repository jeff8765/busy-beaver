(** Detect a recurring boundary and read its coefficients. *)
From PairRound Require Export Readout.
Set Default Goal Selector "!".
Open Scope Z_scope.
Local Opaque Nat.iter f big pulse Nat.pow evalR Z.pow Q0 factorM.

Definition assemble x j b a : values :=
 fun i=>match i with axX=>x|axJ=>j|axB=>b|axA=>a end.
Definition coincides E f (v:values) (R:matrix) :=
 forall i,response E f i (R i) (v i).
Definition ready E f v c :=
 boundary f (reline (table E) f (upto E)) v c.
Definition match_bank f (R:matrix) b :=
 let s:=slots b in let n:=rank b in
 match front s,back s with
 | live t i,live u j=>
   (1<=?n)%N && equalC (heightC s) 0 && negb (flagC s) &&
   Nat.eqb (credit s) 2 && Nat.eqb i 6 && Nat.eqb j 4 &&
   cell f n axA t (R axA) && cell f n axB u (R axB) &&
   cell f n axJ (levelC s) (R axJ) &&
   check_fields f n (fields b) (R axX)
 | _,_=>false end.

Lemma match_bank_ok E f R b c :
 realizes E b c -> match_bank f R b=true ->
 exists v,ready E f v c /\ coincides E f v R.
Proof.
 destruct b as [n [h z j d [|t i] [|u k]] ts];
  intros (A & B & (H & U & V & r & s & L & P & K) & T & G) D;try discriminate.
 cbn [slots rank fields heightC flagC levelC credit front back] in *.
 unfold match_bank in D. cbn [slots rank fields heightC flagC levelC credit front back] in D.
 rewrite !andb_true_iff,negb_true_iff,!Nat.eqb_eq,N.leb_le in D.
 destruct D as [[[[[[[[[D Y] Z0] D0] I] I0] F] W] J] X].
 subst n d i k z.
 assert (H0:remH (counters c)=O).
 { pose proof (equal_ok _ _ _ _ H Y). lia. }
 rewrite Z0 in V.
 destruct (unlive _ _ _ _ L) as (a & -> & R1).
 destruct (unlive _ _ _ _ P) as (b & -> & R2).
 pose proof (cell_ok E f axA _ _ _ ltac:(discriminate) R1 F) as Xa.
 pose proof (cell_ok E f axB _ _ _ ltac:(discriminate) R2 W) as Xb.
 pose proof (cell_ok E f axJ _ _ _ ltac:(discriminate) V J) as Xj.
 destruct (fields_ok _ _ _ _ _ A T X) as (x & M & Xx).
 set (v:=assemble x (Z.of_nat (vlevel false (vec (counters c)))) (Z.of_nat b) (Z.of_nat a)).
 assert (C:coincides E f v R).
 { intros [];[exact Xx|exact Xj|exact Xb|exact Xa]. }
 exists v. split;[|exact C]. constructor.
 - apply reline_ok;assumption.
 - exact H0.
 - exact Z0.
 - reflexivity.
 - exists a,b. split;[reflexivity|]. split;[reflexivity|].
   rewrite reline_last. exact K.
 - exact M.
 - exact G.
 - intro i. apply boxed_reline. exact (proj1 (C i)).
Qed.
Lemma coincide_size E f v R : coincides E f v R ->
 boxed f (upto E) (table E) axB (v axB).
Proof. intros C. exact (proj1 (C axB)). Qed.
Print Assumptions match_bank_ok.
