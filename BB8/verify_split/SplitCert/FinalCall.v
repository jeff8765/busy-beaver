(** One additional diagonal is still encoded in the first vector entry. *)
From SplitCert Require Export Ordinary.
From Split Require Export GRouteWords.
From G12 Require GSeed.
Set Default Goal Selector "!".
Open Scope nat_scope.
Local Opaque GSeed.seed GSeed.tower omega Nat.iter drive commonA commonV first_word final_word plans start_table.
Local Opaque strong_target.

Definition wins (x:table) m :=
 negb (tailZ x) && lpos (size x) (regH x) &&
 (length (m:list lin)=?4) && (ticks (purse x)=?172).

Definition deep x :=
 match front_code (high x) (peeks x) with
 | None => false
 | Some (p,_) => less (size x) (best (purse x)) (scale 16 (offset p (-2)))
 end.
(** The same run of the arithmetic checker supplies both the order
    tests and all eight residues used by the digit theorem. *)
Local Open Scope Z_scope.
Definition dec12 := 1000000000000.
Definition stamp x z :=
  Z.eqb (free x mod dec12) z &&
    forallb (fun a=>Z.eqb (a mod dec12) 0) (coef x).
Definition marked x (m:list lin) :=
  match peeks x,m with
  | twin p,[a;b;c;d] =>
    (lpos (size x) a && lpos (size x) b && lpos (size x) c && lpos (size x) d) &&
    (stamp (regH x) 436648820926 && stamp (indexJ x) 388719146945 &&
     stamp (high x) 591796667366 && stamp p 591796667366) &&
    (stamp a 429558074084 && stamp b 47849697292 &&
     stamp c 25519838551 && stamp d 786815643178)
  | _,_ => false
  end.
Local Close Scope Z_scope.
Definition last_success :=
 match drive machine plans start_table [] with
 | Some (x,m) => wins x m && deep x && marked x m
 | None => false
 end.
Theorem last_checked : last_success=true.
Proof. vm_compute. reflexivity. Qed.

Lemma deep_ok : forall x l h z v H k r,
 models x l h z v H k r -> ticks (purse x)=172 -> deep x=true ->
 64 * strong_target 173 + 64 <= hd 0 v.
Proof.
 intros x l h z v H k r M N D. unfold deep in D.
 destruct (front_code (high x) (peeks x)) as [[p d]|] eqn:E;[|discriminate].
 destruct (depicts_open _ _ _ _ _ _ _ _ _ (entries M) (latest_level M) E) as [j [J R]].
 pose proof (wallet_ok M) as W.
 pose proof (record_best W) as B. rewrite N in B.
 pose proof (less_ok _ _ _ D l (funds W) (count_vars W)) as L.
 rewrite scale_ok,offset_ok,J in L. pose proof (strong_pos 172).
 assert (A:strong_target 172+2<=j) by lia.
 eapply Nat.le_trans;[exact (strong_step j 172 ltac:(lia) A)|]. apply (proj2 (major R));lia.
Qed.


Print Assumptions last_checked.
