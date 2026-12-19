(** Left turns for the one-block countdown. The token in a tagged word
    is interpreted at an arbitrary natural number k of five-bit blocks. *)
From Bank Require Export GBlank GPath.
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
    compact_sweepFuel 512 (tagged 0 i u) = Some (tagged a b (v ++ xr x)) ->
    safeTurn (bank (i+k) u) (bank (a+b+k) v ++ xr x).
Proof.
  intros k i a b u v x H.
  pose proof (compact_checked_sweep _ (fun _=>k) _ _ H) as J.
  rewrite !read_tag in J. unfold bank. rewrite <-app_assoc. exact J.
Qed.

Definition short : bits := [true;true;true;false].
Definition long : bits := [true;true;true;true;false].
Definition signal : bits := [true;false;true;true;true;true;true;false].

Definition same (l:bits) := safeTurn l (l++xr 0).
Definition branch0 (extra:bool) (l m:bits) :=
  exists r u v w, safeTurn l (r++xr 3) /\ safeTurn r u /\
    (if extra then safeTurn (u++Y) (v++xr 1) else u++Y=v) /\
    safeTurn v (w++xr 1) /\ safeTurn w (m++xr 0).
Definition branch1 (l m:bits) :=
  exists r w, safeTurn l (r++xr 3) /\ safeTurn r (w++xr 1) /\ safeTurn w (m++xr 0).

Ltac literal := apply (literal_turn 128); vm_compute; reflexivity.
Lemma start_turn : safeTurn startBits (short++xr 0).
Proof. literal. Qed.
Lemma same_short : same short.
Proof. unfold same. literal. Qed.
Lemma same_long : same long.
Proof. unfold same. literal. Qed.
Lemma same_signal : forall k, same (bank k signal).
Proof.
  intro k. apply (checked_turn k 0 0 0 signal signal 0). vm_compute. reflexivity.
Qed.
Lemma increment : forall k, safeTurn (bank k []) (bank (S k) []++xr 0).
Proof. intro k. apply (checked_turn k 0 1 0 [] [] 0). vm_compute. reflexivity. Qed.

Lemma short_zero : branch0 false (short++W) long.
Proof.
  exists [true;true;false;false], P, (P++Y), [true;false;true;false;false].
  split;[literal|]. split;[literal|]. split;[reflexivity|]. split;literal.
Qed.
Lemma long_zero : branch0 true (long++W) short.
Proof.
  exists [true;true;true;false;false], (startBits++X), [true;false;false;false;false], startBits.
  split;[literal|]. split;[literal|]. split;[literal|]. split;literal.
Qed.
Lemma long_one : branch1 (long++W) short.
Proof.
  exists [true;true;true;false;false], startBits. split;[literal|]. split;literal.
Qed.
Lemma short_make : exists r, safeTurn (short++W) (r++xr 3) /\ safeTurn r (bank 1 []++xr 0).
Proof. exists [true;true;false;false]. split;literal. Qed.

Lemma signal_zero : forall k, branch0 true (bank k signal++W) (bank k W).
Proof.
  intro k. exists (bank k [true;false;true;true;true;true;false;false]), (bank k [true;false;true;true;false;false;true;false]), (bank k [true;false;true;true;false;false;false;false]), (bank k [true;false;true;true;false;false]).
  split.
  - unfold bank. rewrite <-app_assoc. apply (checked_turn k 0 0 0 (signal++W) [true;false;true;true;true;true;false;false] 3). vm_compute. reflexivity.
  - split.
    + rewrite <-(app_nil_r (bank k [true;false;true;true;false;false;true;false])). apply (checked_turn k 0 0 0 [true;false;true;true;true;true;false;false] [true;false;true;true;false;false;true;false] 0). vm_compute. reflexivity.
    + split.
      * unfold bank. rewrite <-app_assoc. apply (checked_turn k 0 0 0 [true;false;true;true;false;false;true;false;false;false] [true;false;true;true;false;false;false;false] 1). vm_compute. reflexivity.
      * split.
        -- apply (checked_turn k 0 0 0 [true;false;true;true;false;false;false;false] [true;false;true;true;false;false] 1). vm_compute. reflexivity.
        -- apply (checked_turn k 0 0 0 [true;false;true;true;false;false] W 0). vm_compute. reflexivity.
Qed.
Lemma signal_one : forall k, branch1 (bank k signal++W) (bank k W).
Proof.
  intro k. exists (bank k [true;false;true;true;true;true;false;false]), (bank k [true;false;true;true;false;false]). split.
  - unfold bank. rewrite <-app_assoc. apply (checked_turn k 0 0 0 (signal++W) [true;false;true;true;true;true;false;false] 3). vm_compute. reflexivity.
  - split.
    + apply (checked_turn k 0 0 0 [true;false;true;true;true;true;false;false] [true;false;true;true;false;false] 1). vm_compute. reflexivity.
    + apply (checked_turn k 0 0 0 [true;false;true;true;false;false] W 0). vm_compute. reflexivity.
Qed.
Lemma spend : forall k, branch0 true (bank (S k) W) (bank k signal).
Proof.
  intro k. exists (bank (S k) [true;false;true;false;false]), (bank (S k) long), (bank (S k) [true;true;true;false;false]), (bank (S k) startBits).
  split.
  - apply (checked_turn k 1 1 0 W [true;false;true;false;false] 3). vm_compute. reflexivity.
  - split.
    + rewrite <-(app_nil_r (bank (S k) long)). apply (checked_turn k 1 0 1 [true;false;true;false;false] long 0). vm_compute. reflexivity.
    + split.
      * unfold bank. rewrite <-app_assoc. apply (checked_turn k 1 0 1 [true;true;true;true;false;false;false] [true;true;true;false;false] 1). vm_compute. reflexivity.
      * split.
        -- apply (checked_turn k 1 0 1 [true;true;true;false;false] startBits 1). vm_compute. reflexivity.
        -- apply (checked_turn k 1 0 0 startBits signal 0). vm_compute. reflexivity.
Qed.
