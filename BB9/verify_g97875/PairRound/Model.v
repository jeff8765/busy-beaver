(** A model for the opening at one pivotal power and the recurring
    return. The return matrix has rank one. Only its scalar projection
    has to be followed across arbitrarily many executions. *)
From PairRound Require Export Matching Offsets.
Set Default Goal Selector "!".
Open Scope Z_scope.
Local Opaque Nat.iter f big pulse Nat.pow evalR Z.pow Q0 factorM.

Record model := Model {
 layout:form;
 inject:triple;
 project:triple;
 column:triple;
 common:triple;
 shift_out:triple;
 digits_in:N;
 digits_out:N
}.
Definition state0 m := basis (layout m).
Definition state1 m : values := fun i=>state0 m i+entries (shift_out m) i.
Definition required m := Prec 1802 351 (digits_in m).
Definition outgoing m := Prec 1802 351 (digits_out m).
Definition input_bank m := entry_registers (layout m) (required m) (state0 m).
Definition output_bank m := entry_registers (layout m) (outgoing m) (state1 m).
Definition indicator i := match i with axX=>0|_=>1 end.
Definition halfM := 2^1802*3^351*5^1051.
Lemma factor_double : 2*halfM=factorM.
Proof.
 rewrite norm_factor. unfold halfM.
 replace (2^1803) with (2*2^1802)
   by (change 1803 with (Z.succ 1802);rewrite Z.pow_succ_r by lia;reflexivity).
 ring.
Qed.
Local Opaque halfM.
Definition arrival m : matrix :=
 fun i=>push (halfM*indicator i) (push (entries (inject m) i) []).
(** The 64-fold itinerary uses the front level and the 75-fold
    itinerary uses the back level. They agree on the centered row,
    but are independent coordinates at the start of a replay. *)
Definition pick_level f :=
 match f with fold64=>axA | _=>axB end.
Definition linear_at f t (v:values) :=
 dx t*v axX + dj t*v axJ + da t*v (pick_level f).
Lemma fixed_level f t : entries t (pick_level f)=entries t axB.
Proof. destruct f;reflexivity. Qed.
Lemma indicated_level f : indicator (pick_level f)=1.
Proof. destruct f;reflexivity. Qed.
Definition cycle m : matrix :=
 let s:=project m in fun i=>let c:=entries (column m) i in
 push (entries (common m) i)
  (push (c*dx s) (push (c*dj s) (match layout m with
    | fold64=>push 0 (push (c*da s) [])
    | _=>push (c*da s) []
    end))).
Definition eigenvalue m := linear (project m) (entries (column m)).
Definition seed m := linear (project m) (entries (inject m)).
Definition deviation m (v:values) q : values :=
 fun i=>v i-state0 m i-indicator i*offset q.
Definition decisive m v q := linear_at (layout m) (project m) (deviation m v q).
Definition balanced m :=
 forall i,2*entries (common m) i+entries (column m) i*(dj (project m)+da (project m))
            =factorM*indicator i.
Definition transfer H (v:values) (a:triple) t :=
 forall i, (H|factorM*v i-entries a i*t).

Lemma projected H v a t s f :
 transfer H v a t -> (H | factorM*linear_at f s v-linear s (entries a)*t).
Proof.
 intros P. unfold linear_at,linear. rewrite <- (fixed_level f a).
 replace (factorM*(dx s*v axX+dj s*v axJ+da s*v (pick_level f))-
           (dx s*entries a axX+dj s*entries a axJ+da s*entries a (pick_level f))*t)
  with (dx s*(factorM*v axX-entries a axX*t)+
        dj s*(factorM*v axJ-entries a axJ*t)+
        da s*(factorM*v (pick_level f)-entries a (pick_level f)*t)) by ring.
 repeat apply Z.divide_add_r;apply Z.divide_mul_r,P.
Qed.

Lemma arrival_dot m i y :
 dot (arrival m i) y =
 halfM*indicator i*y O + entries (inject m) i*y (S O).
Proof.
 unfold arrival. rewrite !push_dot. cbv beta iota zeta delta [dot Rows.tail]. ring.
Qed.
Lemma cycle_dot m i (v:values) q :
 dot (cycle m i) (initial_values v (state0 m) q) =
 entries (common m) i*(q-Q0)+entries (column m) i*
 linear_at (layout m) (project m) (fun j=>v j-state0 m j).
Proof.
 unfold cycle,linear_at. destruct (layout m); rewrite !push_dot;
 cbv beta iota zeta delta [dot Rows.tail initial_values prepend pick_level]; ring.
Qed.
Lemma arrival_ok m E v k H q :
 focused E k -> coincides E (layout m) v (arrival m) ->
 centered E k H q -> q-Q0=2*offset q ->
 transfer H (deviation m v q) (inject m) (weight (table E) k-q).
Proof.
 intros F C Z0 D i. destruct (F H q Z0) as (y & P & A & B).
 pose proof (proj2 (C i) H y P) as U. rewrite arrival_dot,A,B,D in U.
 unfold deviation,state0.
 replace (factorM*(v i-basis (layout m) i-indicator i*offset q)-
              entries (inject m) i*(weight (table E) k-q))
   with (factorM*(v i-basis (layout m) i)-
      (halfM*indicator i*(2*offset q)+entries (inject m) i*(weight (table E) k-q)))
   by (rewrite <-factor_double;ring). exact U.
Qed.

Lemma cycle_ok m E v r k H q w :
 balanced m ->
 progress moving k (boundary_env w v (state0 m)) E ->
 coincides E (layout m) r (cycle m) ->
 centered E 1 H q -> q-Q0=2*offset q ->
 transfer H (deviation m r q) (column m) (decisive m v q).
Proof.
 intros B P C Z0 D i.
 pose proof (proj2 (C i) _ _ (moving_values _ _ _ _ _ _ _ P Z0)) as U.
 rewrite cycle_dot,D in U.
 unfold decisive,deviation. rewrite Z.mul_sub_distr_l,(Z.mul_assoc factorM),
   <- (B i).
 unfold linear_at,state0 in U|-*. rewrite indicated_level. cbn [indicator].
 replace (factorM*(r i-basis (layout m) i)-
         (2*entries (common m) i+entries (column m) i*(dj (project m)+da (project m)))*
              offset q-entries (column m) i*
         (dx (project m)*(v axX-basis (layout m) axX-0*offset q)+
          dj (project m)*(v axJ-basis (layout m) axJ-1*offset q)+
          da (project m)*(v (pick_level (layout m))-basis (layout m) (pick_level (layout m))-1*offset q)))
   with (factorM*(r i-basis (layout m) i)-
         (entries (common m) i*(2*offset q)+entries (column m) i*
          (dx (project m)*(v axX-basis (layout m) axX)+
           dj (project m)*(v axJ-basis (layout m) axJ)+
           da (project m)*(v (pick_level (layout m))-basis (layout m) (pick_level (layout m)))))) by ring.
 exact U.
Qed.
Print Assumptions cycle_ok.
