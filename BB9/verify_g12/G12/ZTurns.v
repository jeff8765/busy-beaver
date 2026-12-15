(** Left-hand word identities for the nine-state countdown. The token
    stands for an arbitrary number of P blocks. No induction on a finite
    sample is used. GSteps.cross and GTurn.cross_ok allow the token to be
    crossed on each leg of one or more complete trips. *)
From G12 Require Export GBlank GPath.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition bank (k:nat) (u:bits) := rep P k ++ u.
Definition tagged (a b:nat) (u:bits) :=
  map bit (rep P a) ++ mark XZ 0 :: map bit (rep P b ++ u).
Definition activeWord : bits := X ++ [true] ++ Zb.
Definition endWord : bits := X ++ [false] ++ Zb.
Definition stopWord : bits := activeWord ++ X ++ [false].

Lemma read_tag : forall k a b u,
    render (fun _=>k) (tagged a b u) = bank (a+b+k) u.
Proof.
  intros. unfold tagged,bank. rewrite render_cat,literal_word.
  cbn [render expand unitBits]. rewrite literal_word.
  rewrite !app_assoc, <- !rep_plus.
  replace (a+k+b) with (a+b+k) by lia. reflexivity.
Qed.
Lemma checked_turn : forall k i a b u v x,
    sweepFuel 512 (tagged 0 i u) = Some (tagged a b (v ++ xr x)) ->
    Turn (bank (i+k) u) (bank (a+b+k) v ++ xr x).
Proof.
  intros k i a b u v x H.
  pose proof (sweep_fuel_ok _ (fun _=>k) _ _ H) as J.
  rewrite !read_tag in J. unfold bank. rewrite <-app_assoc. exact J.
Qed.

Lemma t_k0 : forall k, Turn (bank (2+k) activeWord) (bank (2+k) endWord ++ xr 0).
Proof.
  intro k. apply (checked_turn k 2 0 2 activeWord endWord 0). vm_compute. reflexivity.
Qed.
Lemma t_k1 : forall k, Turn (bank (2+k) endWord) (bank (1+k) stopWord ++ xr 1).
Proof.
  intro k. apply (checked_turn k 2 0 1 endWord stopWord 1). vm_compute. reflexivity.
Qed.
Lemma t_k2 : forall k, Turn (bank (1+k) stopWord) (bank (2+k) (Zb ++ X ++ [false]) ++ xr 4).
Proof.
  intro k. apply (checked_turn k 1 2 0 stopWord (Zb ++ X ++ [false]) 4). vm_compute. reflexivity.
Qed.
Lemma t_k3 : forall k, Turn (bank (2+k) (Zb ++ X ++ [false])) (bank (2+k) (X ++ X ++ X ++ P) ++ xr 0).
Proof.
  intro k. apply (checked_turn k 2 1 1 (Zb ++ X ++ [false]) (X ++ X ++ X ++ P) 0). vm_compute. reflexivity.
Qed.
Lemma t_k4 : forall k, Turn (bank (2+k) (X ++ X ++ X ++ P)) (bank (3+k) (X ++ P) ++ xr 2).
Proof.
  intro k. apply (checked_turn k 2 1 2 (X ++ X ++ X ++ P) (X ++ P) 2). vm_compute. reflexivity.
Qed.
Lemma t_k5 : forall k, Turn (bank (3+k) (X ++ P)) (bank (4+k) (Zb) ++ xr 2).
Proof.
  intro k. apply (checked_turn k 3 1 3 (X ++ P) (Zb) 2). vm_compute. reflexivity.
Qed.
Lemma t_k6 : forall k, Turn (bank (4+k) (Zb)) (bank (4+k) (X ++ X ++ Y) ++ xr 1).
Proof.
  intro k. apply (checked_turn k 4 1 3 (Zb) (X ++ X ++ Y) 1). vm_compute. reflexivity.
Qed.
Lemma t_k7 : forall k, Turn (bank (4+k) (X ++ X ++ Y)) (bank (4+k) (X ++ Y) ++ xr 1).
Proof.
  intro k. apply (checked_turn k 4 0 4 (X ++ X ++ Y) (X ++ Y) 1). vm_compute. reflexivity.
Qed.
Lemma t_k8 : forall k, Turn (bank (4+k) (X ++ Y)) (bank (4+k) (Y) ++ xr 1).
Proof.
  intro k. apply (checked_turn k 4 0 4 (X ++ Y) (Y) 1). vm_compute. reflexivity.
Qed.
Lemma t_k9 : forall k, Turn (bank (4+k) (Y)) (bank (3+k) (X ++ X ++ [false]) ++ xr 1).
Proof.
  intro k. apply (checked_turn k 4 0 3 (Y) (X ++ X ++ [false]) 1). vm_compute. reflexivity.
Qed.
Lemma t_ka : forall k, Turn (bank (3+k) (X ++ X ++ [false])) (bank (2+k) activeWord ++ xr 2).
Proof.
  intro k. apply (checked_turn k 3 0 2 (X ++ X ++ [false]) activeWord 2). vm_compute. reflexivity.
Qed.
Lemma t_fold0 : forall k, Turn (bank (2+k) endWord ++ W) (bank (1+k) (X ++ [true] ++ Zb ++ X ++ P) ++ xr 2).
Proof.
  intro k. unfold bank at 1. rewrite <-app_assoc.
  apply (checked_turn k 2 0 1 (X ++ [false] ++ Zb ++ W) (X ++ [true] ++ Zb ++ X ++ P) 2). vm_compute. reflexivity.
Qed.
Lemma t_fold1 : forall k, Turn (bank (1+k) (X ++ [true] ++ Zb ++ X ++ P)) (bank (1+k) (X ++ [false] ++ [true] ++ P) ++ xr 2).
Proof.
  intro k. apply (checked_turn k 1 0 1 (X ++ [true] ++ Zb ++ X ++ P) (X ++ [false] ++ [true] ++ P) 2). vm_compute. reflexivity.
Qed.
Lemma t_fold2 : forall k, Turn (bank (1+k) (X ++ [false] ++ [true] ++ P)) (bank (0+k) activeWord ++ xr 4).
Proof.
  intro k. apply (checked_turn k 1 0 0 (X ++ [false] ++ [true] ++ P) activeWord 4). vm_compute. reflexivity.
Qed.
Lemma t_many : forall k, Turn (bank (0+k) []) (bank (1+k) [] ++ xr 0).
Proof.
  intro k. apply (checked_turn k 0 1 0 [] [] 0). vm_compute. reflexivity.
Qed.
Lemma t_restart0 : forall k, Turn (bank (1+k) (W)) (bank (1+k) (X ++ X ++ [false]) ++ xr 3).
Proof.
  intro k. apply (checked_turn k 1 1 0 (W) (X ++ X ++ [false]) 3). vm_compute. reflexivity.
Qed.
Lemma t_restart1 : forall k, Turn (bank (1+k) (X ++ X ++ [false])) (bank (0+k) activeWord ++ xr 2).
Proof.
  intro k. apply (checked_turn k 1 0 0 (X ++ X ++ [false]) activeWord 2). vm_compute. reflexivity.
Qed.
Lemma t_last0 : forall k, Turn (bank (1+k) activeWord) (bank (1+k) endWord ++ xr 0).
Proof.
  intro k. apply (checked_turn k 1 0 1 activeWord endWord 0). vm_compute. reflexivity.
Qed.
Lemma t_last1 : forall k, Turn (bank (1+k) endWord) (bank (0+k) stopWord ++ xr 1).
Proof.
  intro k. apply (checked_turn k 1 0 0 endWord stopWord 1). vm_compute. reflexivity.
Qed.
Lemma t_seed0 : Turn activeWord (endWord ++ xr 0).
Proof. apply (literal_turn 512). vm_compute. reflexivity. Qed.
Lemma t_seed1 : Turn endWord ((X ++ X ++ [false]) ++ xr 1).
Proof. apply (literal_turn 512). vm_compute. reflexivity. Qed.
Lemma t_seed2 : Turn (X ++ X ++ [false]) ([] ++ xr 3).
Proof. apply (literal_turn 512). vm_compute. reflexivity. Qed.
Lemma t_seed3 : Turn [] ((P) ++ xr 0).
Proof. apply (literal_turn 512). vm_compute. reflexivity. Qed.

Print Assumptions t_k2.
