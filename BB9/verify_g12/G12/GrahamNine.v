(** A lower comparison with Graham's sequence at the exact counter b. *)
From G12 Require Export ZResult.
From GCert Require Export Graham.
Set Default Goal Selector "!".
Local Open Scope nat_scope.
Local Opaque g A omega Nat.iter fin_fgh rounds stake.
Lemma above_one : g 1+2<=stake.
Proof.
  pose proof (arrows_upper 4 3 ltac:(lia)) as B.
  change (A 4 3<=fin_fgh 5 6) in B.
  pose proof (strict_f 5 6 100 ltac:(lia) ltac:(lia)).
  pose proof (f_index 5 8 100 ltac:(lia) ltac:(lia)).
  pose proof (steep_f 5 6 ltac:(lia)).
  pose proof (steep_f 8 (fin_fgh 8 100) ltac:(lia)).
  assert (D:A 4 3+2<=fin_fgh 8 (fin_fgh 8 100)) by lia.
  exact D.
Qed.
Theorem countdown_graham :
   exists time score, run_Z champion time score /\
    g (rounds+1)<diagonal rounds /\ diagonal rounds<score /\ score<time.
Proof.
  destruct exact_rounds_Z as (t&s&R&L&G&_).
  pose proof above_one as A0. pose proof (proj2 source_split).
  pose proof stake_lb.
  pose proof (graham_iterations rounds 1 rounds ltac:(lia) ltac:(lia)) as D.
  assert (T: g (rounds+1)<diagonal rounds).
  { change (g (rounds+1)<Nat.iter rounds omega rounds).
    replace (rounds+1) with (1+rounds) by lia. lia. }
  exists t,s. split;[exact R|]. lia.
Qed.
Theorem countdown_ceiling : Nat.iter rounds omega (fin_fgh 20 100)<g (rounds+2).
Proof. pose proof (ceilings rounds) as L. replace (rounds+2) with (2+rounds) by lia. exact L. Qed.
Check countdown_graham.
Check countdown_ceiling.
Print Assumptions countdown_graham.
Print Assumptions countdown_ceiling.
