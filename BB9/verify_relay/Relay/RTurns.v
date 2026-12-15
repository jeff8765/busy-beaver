(** Left turns for the two countdowns. The token in a tagged word
    is interpreted at an arbitrary natural number k of five-bit blocks. *)
From Relay Require Export GBlank GPath.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition bank (k:nat) (u:bits) := rep P k ++ u.
Definition tagged (a b:nat) (u:bits) :=
  map bit (rep P a) ++ mark XZ 0 :: map bit (rep P b ++ u).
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

Definition lip : bits := [false; true; true; false].
Definition cap k := match k with 0 => Zb | S _ => bank k lip end.
Definition top : bits := [false;true;false;false].
Definition midword : bits := [true;false;true;false;false].
Definition joint : bits := [true;false;false].
Definition dot : bits := [false].
Definition notch : bits := [false;true;false;false;false].
Definition hollow : bits := [false;false;false].

Ltac literal := apply (literal_turn 128); vm_compute; reflexivity.
Lemma trim3 : Turn startBits ((xr 2++Y)++xr 1).
Proof. literal. Qed.
Lemma trim2 : Turn (xr 2++Y) ((X++Y)++xr 1).
Proof. literal. Qed.
Lemma trim1 : Turn (X++Y) ([]++xr 1).
Proof. literal. Qed.

Lemma increment : forall k, Turn (bank k []) (bank (S k) []++xr 0).
Proof. intro k. apply (checked_turn k 0 1 0 [] [] 0). vm_compute. reflexivity. Qed.
Lemma stationary : forall k, Turn (cap (S k)) (cap (S k)++xr 0).
Proof. intro k. apply (checked_turn k 1 0 1 lip lip 0). vm_compute. reflexivity. Qed.
Lemma bare_turn : forall k,
    Turn (bank (S k) []++W) (bank (S k) midword++xr 3).
Proof.
  intro k. unfold bank. rewrite <-app_assoc. apply (checked_turn k 1 1 0 W midword 3).
  vm_compute. reflexivity.
Qed.
Lemma cap_open : forall k,
    Turn (cap (S k)++W) (bank (S k) top++xr 3).
Proof.
  intro k. change (Turn (bank (S k) lip++W) (bank (S k) top++xr 3)).
  unfold bank. rewrite <-app_assoc. apply (checked_turn k 1 0 1 (lip++W) top 3).
  vm_compute. reflexivity.
Qed.
Lemma cap_lower : forall k,
    Turn (bank (S k) top++X) (bank (S k) Y++xr 2).
Proof.
  intro k. unfold bank. rewrite <-app_assoc.
  apply (checked_turn k 1 0 1 (top++X) Y 2). vm_compute. reflexivity.
Qed.
Lemma cap_spend : forall k,
    Turn (bank (S k) Y) (bank k midword++xr 1).
Proof. intro k. apply (checked_turn k 1 0 0 Y midword 1). vm_compute. reflexivity. Qed.
Lemma to_joint : forall k,
    Turn (bank k midword++X) (bank k joint++xr 2).
Proof.
  intro k. unfold bank. rewrite <-app_assoc.
  apply (checked_turn k 0 0 0 (midword++X) joint 2). vm_compute. reflexivity.
Qed.

Lemma branch : forall k,
    Turn (bank (S k) joint++X) (bank (S k) dot++xr 2).
Proof.
  intro k. unfold bank. rewrite <-app_assoc.
  apply (checked_turn k 1 0 1 (joint++X) dot 2). vm_compute. reflexivity.
Qed.
Lemma last_dot : forall k,
    Turn (bank (S k) dot++X) (cap k++xr 2).
Proof.
  intros [|k];[literal|]. change (Turn (bank (S (S k)) dot++X) (bank (S k) lip++xr 2)).
  unfold bank. rewrite <-app_assoc.
  apply (checked_turn k 2 0 1 (dot++X) lip 2). vm_compute. reflexivity.
Qed.
Lemma upper : forall k,
    Turn ((bank (S k) dot++xr 2)++Y) (bank (S k) notch++xr 1).
Proof.
  intro k. unfold bank. rewrite <-app_assoc,<-app_assoc.
  apply (checked_turn k 1 0 1 (dot++xr 2++Y) notch 1). vm_compute. reflexivity.
Qed.
Lemma middle : forall k, Turn (bank (S k) notch) (bank (S k) hollow++xr 1).
Proof. intro k. apply (checked_turn k 1 0 1 notch hollow 1). vm_compute. reflexivity. Qed.
Lemma lower : forall k, Turn (bank (S k) hollow) (bank (S k) dot++xr 1).
Proof. intro k. apply (checked_turn k 1 0 1 hollow dot 1). vm_compute. reflexivity. Qed.

Lemma reload_turn : Turn (bank 0 joint++X) (bank 0 []++xr 2).
Proof. literal. Qed.
Lemma restart1 : Turn ((bank 0 []++xr 2)++Y) ((X++Y)++xr 1).
Proof. literal. Qed.
