(** Carry the actual terminal registers into the tape proof. *)
From Budget Require Export Account.
From Tape Require Prefix Base1 Bridge1 Base2 Bridge2 Bridge3 Bridge4 Base5 Bridge5.
From Return Require Import Growth.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque Nat.iter f big pulse Nat.pow evalR Z.pow Q0 factorM diagonal.

Definition endpowers (ns:list Z) i := 9+Z.to_nat (nth i ns 0%Z).
Theorem endview ns :
 view word_end ns = last_word (endpowers ns).
Proof.
 assert (H:sameWord (packWord word_end) (packWord (add_nine final_tokens))=true)
 by (vm_compute;reflexivity).
 apply sameWord_ok in H.
 unfold view,last_word,endpowers. rewrite <-add_nine_ok.
 rewrite <- (packWord_ok _ word_end),H,packWord_ok. reflexivity.
Qed.
Definition shaped ps :=
 exists p q r s t,
    view p []=commonLeft /\
    (forall ns, view t ns = last_word (endpowers ns)) /\
    checked mode208 36 p (entry_ops ps) q /\
    checked mode208 4 q (fold55 ps) q /\
    checked mode208 39 q (pass1 ps) r /\
    checked mode208 2 r (fold46 ps) r /\
    checked mode208 5 r (pass2 ps) r /\
    checked mode208 34 r (pass3 ps) r /\
    checked mode208 11 r (pass4 ps) s /\
    checked mode208 1 s (fold95 ps) s /\
    checked mode208 23 s (pass5 ps) t.

Theorem shaped_w208 : shaped w208_programs.
Proof.
  exists word_entry,word_three,word_two,word_three,word_end.
  split; [exact start_word|]. split; [exact endview|].
  split; [exact Prefix.all_checked|]. split; [exact Base1.all_checked|].
  split; [exact Bridge1.all_checked|]. split; [exact Base2.all_checked|].
  split; [exact Bridge2.all_checked|]. split; [exact Bridge3.all_checked|].
  split; [exact Bridge4.all_checked|]. split; [exact Base5.all_checked|].
  exact Bridge5.all_checked.
Qed.
Definition last_state c :=
 DD (pl blank (last_word (endpowers (amounts c))))
 (remH (counters c)) (flag (counters c)) (vec (counters c)).
Definition budget_path :=
 exists c k, paid (sixfold 450) c /\
    0<remH (counters c) /\ valid (vec (counters c)) /\
    route mode208 k Eblank (last_state c).
Theorem reach_end ps :
 shaped ps -> prices ps -> charged ps -> budget_path.
Proof.
  intros (p & q & r & s & t & IN & OUT & H0 & H1 & H2 & H3 & H4 & H6 & H8 & H9 & H10)
    (P & A & B & C & D & F & G & Q & R)
    (n & m & j & l & u & r0 & r1 & r2 & r3 & r4 & r5 & r6 & r7 & r8 & r9 & r10 &
     W0 & W1 & W2 & W3 & W4 & Low &
     E0 & E1 & E2 & E3 & E4 & E5 & E6 & E7 & E8 & E9 & E10).
  pose proof (opening_cost _ _ P E0) as K0.
  pose proof (round_budget _ _ _ _ _ _ _ A D W0 E1 E2 K0) as K1.
  pose proof (round_budget _ _ _ _ _ _ _ B F W1 E3 E4 K1) as K2.
  pose proof (round_budget _ _ _ _ _ _ _ B G W2 E5 E6 K2) as K3.
  pose proof (round_budget _ _ _ _ _ _ _ B Q W3 E7 E8 K3) as K4.
  pose proof (round_budget _ _ _ _ _ _ _ C R W4 E9 E10 K4) as K5.
  destruct (checked_run _ _ _ _ _ _ _ H0 E0 initial_ok) as [V0 T0].
  destruct (checked_many _ _ _ _ _ _ _ H1 E1 V0) as [V1 T1].
  destruct (checked_run _ _ _ _ _ _ _ H2 E2 V1) as [V2 T2].
  destruct (checked_many _ _ _ _ _ _ _ H3 E3 V2) as [V3 T3].
  destruct (checked_run _ _ _ _ _ _ _ H4 E4 V3) as [V4 T4].
  destruct (checked_many _ _ _ _ _ _ _ H3 E5 V4) as [V5 T5].
  destruct (checked_run _ _ _ _ _ _ _ H6 E6 V5) as [V6 T6].
  destruct (checked_many _ _ _ _ _ _ _ H3 E7 V6) as [V7 T7].
  destruct (checked_run _ _ _ _ _ _ _ H8 E8 V7) as [V8 T8].
  destruct (checked_many _ _ _ _ _ _ _ H9 E9 V8) as [V9 T9].
  destruct (checked_run _ _ _ _ _ _ _ H10 E10 V9) as [V10 T10].
  exists r10,(tests n m j l u). split;[exact K5|].
  split;[exact Low|]. split;[exact V10|].
  eapply rt_pre;[exact from_blank|].
  unfold last_state. pose proof (OUT (amounts r10)) as LAST.
  assert (S0' : instantiate p initial = checkpoint).
  { unfold instantiate,initial. cbn [amounts counters]. rewrite IN. reflexivity. }
  rewrite <- S0',<-LAST.
  replace (tests n m j l u) with
    (36+(n*4+(39+(m*2+(5+(j*2+(34+(l*2+(11+(u*1+23)))))))))) by (unfold tests;lia).
  do 10 (eapply rt_cat; [eassumption|]). exact T10.
Qed.
Theorem budget_w208 : budget_path.
Proof. exact (reach_end _ shaped_w208 prices_w208 charged_w208). Qed.
Print Assumptions budget_w208.
