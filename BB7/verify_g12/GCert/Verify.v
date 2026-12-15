(** The only finite computation required on the scalar side.
    The result has to include a complete terminal match and bound. *)
From GCert Require Export Ordinary.
From G12 Require Export GRoute.
Open Scope nat_scope.
Set Default Goal Selector "!".

Definition wins (x:table) m :=
 (negb (tailZ x)) && lpos (size x) (regH x) &&
 (length (m:list lin)=?3) && (ticks (purse x)=?29) &&
 less (size x) (best (purse x)) (scale 16 (indexJ x)).
Definition approved :=
 match drive machine plans start_table [] with
 | Some (x,m)=>wins x m
 | None=>false
 end.
Theorem computed : approved=true.
Proof. vm_compute. reflexivity. Qed.
Print Assumptions computed.
