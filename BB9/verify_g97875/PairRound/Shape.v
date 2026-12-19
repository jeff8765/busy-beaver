(** The three recurring shapes. The two live levels are kept
    separate. Only the second one enters the return matrix. *)
From PairRound Require Export Range.
Set Default Goal Selector "!".
Open Scope Z_scope.
Local Opaque Nat.iter f big pulse Nat.pow evalR Z.pow Q0 factorM.

Inductive form := fold64 | fold46 | fold75.
Inductive axis := axX | axJ | axB | axA.
Definition values := axis->Z.
Record triple := Triple { dx:Z; dj:Z; da:Z }.
Definition entries t : values :=
 fun i=>match i with axX=>dx t | axJ=>dj t | _=>da t end.
Definition linear t (v:values) := dx t*v axX + dj t*v axJ + da t*v axB.
Definition measured_axis i := match i with axX=>1%nat | axJ=>2%nat | axB=>3%nat | axA=>4%nat end.
Definition markerX f := match f with fold46=>false | _=>true end.
Definition lag f : N := match f with fold64=>7 | fold46=>0 | fold75=>90 end.
Definition jref f := match f with fold64=>-2 | _=>-1 end.
Definition aref f := match f with fold64=>1 | fold46=>-3 | fold75=>-1 end.
Definition basis f : values :=
 entries (Triple (match f with fold64=>-1 | fold75=>1 | fold46=>0 end) (Q0/2+jref f) (Q0/2+aref f)).
Definition rateA f :=
 match f with fold64=>7*unitB/20 | fold46=>unitB/2 | fold75=>53*unitB/100 end.
Definition rateJ f := if markerX f then 5*unitB/16 else unitB/2.
Definition slot f n i :=
 match i with axX|axJ=>n | _=>(n-lag f)%N end.
Definition shape_box f n i :=
 let d:=match i with axX=>3*unitB/16 | axJ=>rateJ f | _=>rateA f end in
 Box (slot f n i) (d-2^26) (d+2^26).
Definition boxed f n w i x :=
 if match i with axX=>negb (markerX f) | _=>false end
 then x=0 else covers n w (shape_box f n i) x.
Definition prior_slot f n := (n-N.max 1 (lag f))%N.
Definition reline w f n := last_pair w (prior_slot f n) n.
Definition peak f n := (n-lag f)%N.
Definition size (v:values) := Z.to_nat (v axB).

Local Transparent unitB scaleB.
Lemma shape_limits f n :
 unitB<=4*lo (shape_box f n axB) /\ hi (shape_box f n axB)<=unitB.
Proof. destruct f;split;vm_compute;discriminate. Qed.
Lemma large_rank : 4*161 < scaleB.
Proof. vm_compute;reflexivity. Qed.
Local Opaque unitB scaleB.

Lemma prior_slot_ok f n : (1<=n)%N -> (prior_slot f n<n)%N.
Proof. unfold prior_slot. lia. Qed.
Lemma reline_ok w f n : ordered n w -> (1<=n)%N -> ordered 1 (reline w f n).
Proof.
 intros A B. eapply pair_ordered; [exact A|]. split;[apply prior_slot_ok,B|lia].
Qed.
Lemma reline_slot w f n i :
 (reline w f n) (slot f 1 i)=w (slot f n i).
Proof.
 destruct f,i;unfold reline,slot,last_pair,prior_slot,lag;
  repeat rewrite N.sub_0_r;reflexivity.
Qed.
Lemma reline_last w f n : reline w f n 1%N=w n.
Proof. reflexivity. Qed.
Lemma boxed_reline f n w i x :
 boxed f n w i x -> boxed f 1 (reline w f n) i x.
Proof.
 unfold boxed. destruct (match i with axX=>negb (markerX f) | _=>false end);[auto|].
 unfold covers. intro A. split.
 - cbn [shape_box point]. unfold slot. destruct i;lia.
 - destruct A as [_ D]. unfold weight. cbn [shape_box point] in *.
   rewrite reline_slot. exact D.
Qed.
Lemma size_range f n w (v:values) :
 ordered n w -> boxed f n w axB (v axB) ->
 (161<size v /\ size v<=w (peak f n) /\ w (peak f n)<=4*size v)%nat.
Proof.
 intros A D. change (covers n w (shape_box f n axB) (v axB)) in D.
 destruct D as [L [B C]]. pose proof (weight_large n w _ A L).
 destruct (shape_limits f n) as [R S]. pose proof large_rank. pose proof unit_pos.
 change (point (shape_box f n axB)) with (peak f n) in *.
 assert (X:weight w (peak f n)<=4*v axB) by nia.
 assert (Y:v axB<=weight w (peak f n)) by nia.
 unfold weight in *. unfold size. lia.
Qed.

Definition free_marker f (v:values) xs :=
 exists p,105<=p /\ xs=if markerX f then [p;v axX-15] else [p].
Record boundary f w (v:values) (c:registers) : Prop := Boundary {
 bd_order : ordered 1 w;
 bd_zero : remH (counters c)=O;
 bd_flag : flag (counters c)=false;
 bd_level : v axJ=Z.of_nat (vlevel false (vec (counters c)));
 bd_desc : exists a b, v axA=Z.of_nat a /\ v axB=Z.of_nat b /\
               kept (w 1%N) 2 (stored a 6) (stored b 4) (vec (counters c));
 bd_mark : free_marker f v (amounts c);
 bd_safe : safe (amounts c);
 bd_size : forall i,boxed f 1 w i (v i)
}.
Arguments bd_order {_ _ _ _} _.
Arguments bd_zero {_ _ _ _} _.
Arguments bd_flag {_ _ _ _} _.
Arguments bd_level {_ _ _ _} _.
Arguments bd_desc {_ _ _ _} _.
Arguments bd_mark {_ _ _ _} _.
Arguments bd_safe {_ _ _ _} _.
Arguments bd_size {_ _ _ _} _ _.
Lemma bd_bound f w v c : boundary f w v c -> (161<size v /\ size v<=w 1%N)%nat.
Proof.
 intro D. pose proof (bd_order D).
 destruct (size_range f 1 w v H (bd_size D axB)) as [A [B C]].
 split;[exact A|]. eapply Nat.le_trans;[exact B|]. eapply ord_le;[exact H|unfold peak;lia].
Qed.
Print Assumptions bd_bound.
