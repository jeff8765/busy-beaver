(** The word score lemmas for the final sweep. *)
From FourTM Require Export GEntry.
Set Default Goal Selector "!".
Open Scope nat_scope.

Definition bitScore (w:bits) := count1 (map tb w).
Lemma count1_cat : forall a b, count1 (a++b) = count1 a + count1 b.
Proof.
  induction a; intro b; [reflexivity|]. cbn [app count1]. rewrite IHa. lia.
Qed.
Lemma count1_rev : forall a, count1 (rev a)=count1 a.
Proof.
  induction a; [reflexivity|]. cbn [rev count1]. rewrite count1_cat,IHa.
  cbn [count1]. lia.
Qed.
Lemma bitScore_cat : forall a b, bitScore (a++b) = bitScore a + bitScore b.
Proof. intros. unfold bitScore. rewrite map_app. apply count1_cat. Qed.
Lemma bitScore_rep : forall a k, bitScore (rep a k) = k*bitScore a.
Proof.
  intros a k. induction k as [|k I]; [reflexivity|].
  cbn [rep]. rewrite bitScore_cat,I. reflexivity.
Qed.
