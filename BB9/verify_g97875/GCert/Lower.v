(** Growth estimates for the repeated transfer. Only natural numbers occur. *)
From G12 Require Export GValid.
Set Default Goal Selector "!".
Open Scope nat_scope.

Lemma it0 : forall {A:Type} (g:A->A) x, Nat.iter 0 g x=x.
Proof. reflexivity. Qed.
Lemma its : forall {A:Type} (g:A->A) n x, Nat.iter (S n) g x=g (Nat.iter n g x).
Proof. reflexivity. Qed.
Lemma itr : forall {A:Type} (g:A->A) n x, Nat.iter (S n) g x=Nat.iter n g (g x).
Proof. induction n; intros; [reflexivity|]. rewrite !its. rewrite <-IHn. reflexivity. Qed.
Lemma itplus : forall {A:Type} (g:A->A) n m x,
 Nat.iter (n+m) g x = Nat.iter n g (Nat.iter m g x).
Proof. intros A g n; induction n; intros;[reflexivity|].
 rewrite Nat.add_succ_l,!its,IHn. reflexivity. Qed.
Lemma half : forall n, 2*(n/2)<=n /\ n<=2*(n/2)+1.
Proof. intros. pose proof (Nat.div_mod n 2 ltac:(lia)).
 pose proof (Nat.mod_upper_bound n 2 ltac:(lia)). lia. Qed.

Definition grows (g:nat->nat) := forall x, 2<=x -> 16*x+64<=g x.
Definition incr (g:nat->nat) := forall x y, 2<=x -> x<=y -> g x<=g y.

Lemma iter_low : forall g, grows g -> forall n x, 2<=x ->
 x+64*n<=Nat.iter n g x.
Proof. intros g G n;induction n;intros x D.
 - rewrite it0. lia.
 - rewrite its. specialize (IHn x D). specialize (G (Nat.iter n g x) ltac:(lia)). lia.
Qed.
Lemma iter_lift : forall g, grows g -> forall k n x, 2<=x -> k<=n ->
 Nat.iter k g x +64*(n-k)<=Nat.iter n g x.
Proof. intros g G k n x X I. pose proof (iter_low _ G k x X).
 pose proof (iter_low _ G (n-k) (Nat.iter k g x) ltac:(lia)).
 rewrite <-itplus,Nat.sub_add in H0 by lia. lia. Qed.
Lemma iter_both : forall g, grows g -> incr g -> forall a b u v, 2<=u -> u<=v -> a<=b ->
 Nat.iter a g u <= Nat.iter b g v.
Proof. intros g G M a b u v X Y Z.
 assert (K:Nat.iter a g u <= Nat.iter a g v).
 { clear b Z. induction a.
   - exact Y.
   - rewrite !its. apply M;[pose proof (iter_low _ G a u X);lia|assumption]. }
 pose proof (iter_lift _ G a b v ltac:(lia) Z). lia. Qed.

Fixpoint big (k:nat) (x:nat) : nat :=
 match k with
 | O => 0
 | S j => match j with
          | O => 40*2^x-8
          | S _ => Nat.iter (x/2) (big j) 6 - 2
          end
 end.
Lemma big1 : forall x, big 1 x=40*2^x-8.
Proof. reflexivity. Qed.
Lemma bigS : forall j x, 1<=j -> big (S j) x = Nat.iter (x/2) (big j) 6 - 2.
Proof. intros [|j] x H;[lia|reflexivity]. Qed.
Global Opaque big.
Lemma it6 : forall g, grows g -> forall n, 6+150*n <= Nat.iter n g 6.
Proof. intros g G n;induction n.
 - rewrite it0. lia.
 - rewrite its. specialize (G (Nat.iter n g 6) ltac:(lia)). lia.
Qed.
Lemma big_grows : forall j, 1<=j -> grows (big j).
Proof.
 intros [|j] H;[lia|]. clear H. induction j as [|j IH]; intros x D.
 - rewrite big1. assert (x+2<=2^x).
   { induction D;[cbn;lia|]. rewrite Nat.pow_succ_r'. lia. }
   lia.
 - rewrite bigS by lia. pose proof (it6 _ IH (x/2)).
   pose proof (half x). lia.
Qed.
Lemma big_inc : forall j, 1<=j -> incr (big j).
Proof.
 intros [|[|j]] H x y D E;[lia| |].
 - rewrite !big1. pose proof (Nat.pow_le_mono_r 2 x y ltac:(lia) E). lia.
 - rewrite !bigS by lia.
   pose proof (iter_lift _ (big_grows (S j) ltac:(lia)) (x/2) (y/2) 6 ltac:(lia)
     (ltac:(pose proof (half x);pose proof (half y);lia))). lia.
Qed.
Lemma big_rise : forall j x, 1<=j -> 6<=x -> big j x <= big (S j) x.
Proof.
 intros j x J X. rewrite bigS by lia.
 pose proof (half x). pose proof (big_grows _ J) as G.
 replace (x/2) with (S (S (x/2-2))) by lia.
 pose proof (iter_low _ G (x/2-2) 6 ltac:(lia)).
 rewrite !its.
 pose proof (big_inc j J x (Nat.iter (x/2-2) (big j) 6) ltac:(lia) ltac:(lia)).
 pose proof (G (big j (Nat.iter (x/2-2) (big j) 6)) ltac:(specialize (G x ltac:(lia));lia)). lia.
Qed.
Lemma big_level : forall i j x, 1<=i -> i<=j -> 6<=x -> big i x <= big j x.
Proof. intros i j x I D X;induction D.
 - lia.
 - pose proof (big_rise m x ltac:(lia) X). lia.
Qed.
Lemma big2 : forall k, 1<=k -> big (S k) 2 = big k 6-2.
Proof. intros. rewrite bigS by lia. reflexivity. Qed.
Lemma big2_raise : forall i j, 2<=i -> i<=j -> big i 2<=big j 2.
Proof. intros [|i] [|j] I D;try lia. rewrite !big2 by lia.
 pose proof (big_level i j 6 ltac:(lia) ltac:(lia) ltac:(lia)). lia. Qed.
Lemma iter_double : forall g, grows g -> forall n x, 2<=x -> 2^n*x<=Nat.iter n g x.
Proof. intros g G n;induction n;intros x D.
 - rewrite it0. cbn;lia.
 - rewrite Nat.pow_succ_r',its. specialize (IHn x D).
   pose proof (iter_low _ G n x D). specialize (G (Nat.iter n g x) ltac:(lia)).
   nia.
Qed.
