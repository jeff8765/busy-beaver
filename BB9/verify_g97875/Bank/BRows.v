(** A row records both the whole vector and a few of its projections.
    The leading two entries survive the sweep that pads the vector. *)
From Bank Require Export BSweep BBatch.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque f big Nat.iter batch.

Lemma finish_heads : forall v h, 2<=length v ->
    first (finish v h)=first v /\ secondV (finish v h)=secondV v.
Proof. intros [|a [|b t]] h L;cbn [length] in L;try lia;split;reflexivity. Qed.
Lemma batch_level : forall d n t h, 1<=n ->
    level (finish (batch d n t) h)=d+h/4.
Proof.
  intros. unfold level,finish. rewrite length_app,repeat_length,batch_length by lia. lia.
Qed.
Lemma result_length : forall z e v, length (result z e v)=depth z v+1.
Proof.
  intros. unfold result. apply batch_length. pose proof (n_calls z e v). lia.
Qed.
Lemma stage_level : forall z e v,
    level (stage z e v)=depth z v+height z v/4.
Proof.
  intros. unfold stage,result. apply batch_level. pose proof (n_calls z e v). lia.
Qed.
Lemma stage_high : forall z e v, 1<=depth z v -> valid v ->
    high (depth z v) (first (stage z e v)) (secondV (stage z e v)).
Proof.
  intros z e v D V. unfold stage.
  destruct (finish_heads (result z e v) (height z v) ltac:(rewrite result_length;lia))
    as [A B0]. rewrite A,B0. apply batch_high.
  - exact D.
  - apply n_calls.
  - apply base_ok,V.
Qed.
Record checkpoint l z v j d : Prop := {
  reached : path l 0 z v;
  level_eq : level v=j;
  large : high d (first v) (secondV v)
}.
Arguments reached {l z v j d} _.
Arguments level_eq {l z v j d} _.
Arguments large {l z v j d} _.

Lemma fold_checkpoint : forall l z v e m z' d j,
    2<=level v -> path l 0 z v -> row z e l m -> same m ->
    phase (height z v) z' -> depth z v=d -> 3<=d -> j=d+height z v/4 ->
    checkpoint m z' (stage z e v) j d.
Proof.
  intros l z v e m z' d j D R T U H <- A ->.
  constructor.
  - exact (advance _ _ _ _ _ _ D R T U H).
  - apply stage_level.
  - apply stage_high;[lia|exact (proj1 R)].

Qed.
