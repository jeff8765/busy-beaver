(** All tape endpoints and passage counts are from the certified itinerary. *)
From UBudget Require Export Account.
From UTape Require Prefix Base1 Bridge1 Bridge2 Bridge3 Bridge4 Bridge5 Bridge6.
From UReturn Require Import Growth.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque Nat.iter f big pulse Nat.pow evalR Z.pow Q0 factorM diagonal.

Definition prefix_end := prior.
Definition valAt (ns:list Z) i := Z.to_nat (nth i ns 0%Z).
Definition endpowers ns := render (valAt ns) prefix_end.
Definition tailcount ns := 6+(2*valAt ns 1+23).
Theorem endview ns :
 view word_end ns = last_word (endpowers ns) (tailcount ns).
Proof.
  set (v:=valAt ns).
  change (render v (prior ++ map bit ending ++
    map bit (xr 6) ++ mark XX 1 :: map bit (xr 23 ++ P)) =
    last_word (render v prior) (6+(2*v 1+23))).
  rewrite !w_render_cat,!w_render_literal.
  cbn [render expand unitBits]. rewrite w_render_literal,after_mark.
  reflexivity.
Qed.
Definition shaped ps :=
 exists p q t,
    view p []=commonLeft /\
    (forall ns, view t ns = last_word (endpowers ns) (tailcount ns)) /\
    checked mode140 36 p (entry_ops ps) q /\
    checked mode140 6 q (run140 ps) q /\
    checked mode140 24 q (pass1 ps) q /\
    checked mode140 28 q (pass2 ps) q /\
    checked mode140 25 q (pass3 ps) q /\
    checked mode140 23 q (pass4 ps) q /\
    checked mode140 27 q (pass5 ps) q /\
    checked mode140 30 q (pass6 ps) t.

Theorem shaped_run : shaped programs140.
Proof.
 exists word_entry,word140,word_end.
 split;[exact start_word|]. split;[exact endview|].
 split;[exact Prefix.all_checked|].
 split;[exact Base1.all_checked|].
 split;[exact Bridge1.all_checked|].
 split;[exact Bridge2.all_checked|].
 split;[exact Bridge3.all_checked|].
 split;[exact Bridge4.all_checked|].
 split;[exact Bridge5.all_checked|].
 exact Bridge6.all_checked.
Qed.
Definition last_state c :=
 DD (pl blank (last_word (endpowers (amounts c)) (tailcount (amounts c))))
 (remH (counters c)) (flag (counters c)) (vec (counters c)).
Print Assumptions shaped_run.
