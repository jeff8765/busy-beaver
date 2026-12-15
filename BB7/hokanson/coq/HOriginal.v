(** Exact table strings, including the one-step extension and all June alternate starts.
    "---" is the undefined transition. Every table here halts on a 1. *)
From H7 Require Export HStart.
From BB7 Require Export Uniq.
From Coq Require Import String Ascii.
Set Default Goal Selector "!".
Local Open Scope nat_scope.

Definition number (q:Q) :=
  match q with A=>0 | B=>1 | C=>2 | D=>3 | E=>4 | F=>5 | G=>6 end.
Definition read_state (c:ascii) :=
  match c with
  | "A"%char => Some A | "B"%char => Some B | "C"%char => Some C
  | "D"%char => Some D | "E"%char => Some E | "F"%char => Some F
  | "G"%char => Some G | _ => None end.
Definition parse (s:string) : TM := fun '(q,x) =>
  let i := 7*number q + match x with S0=>0 | S1=>3 end in
  match String.get i s, String.get (i+1) s, String.get (i+2) s with
  | Some a,Some d,Some b =>
    match read_state b with
    | None => None
    | Some y =>
      match a,d with
      | "0"%char,"L"%char => Some (S0,L,y)
      | "1"%char,"L"%char => Some (S1,L,y)
      | "0"%char,"R"%char => Some (S0,R,y)
      | "1"%char,"R"%char => Some (S1,R,y)
      | _,_=>None end end
  | _,_,_ => None end.
Definition h_str := "1RB0LD_1RC1RE_1LA1LD_1RG0LC_1RF---_1RD1RE_0RA0LA"%string.
Definition hp_str:= "0RB0LB_1RC0LE_1RD1RF_1LB1LE_1RA0LD_1RG---_1RE1RF"%string.
Definition b_str := "1RB1RF_1LC1LD_1RA0LD_1RE0LB_0RC0LC_1RG---_1RD1RF"%string.
Definition c_str := "1RB1RF_1LC0RF_1LA1LD_1LE---_1LF1LD_1LG0RA_0LB0RB"%string.
Definition f_str := "1RB1RG_1RC0LF_0RD0LD_1RE0LB_1RF1RG_1LD1LB_1RA---"%string.

Theorem table_h : String.length h_str=48 /\ forall x,tmH x=parse h_str x.
Proof. split;[reflexivity|intros [[] []];reflexivity]. Qed.
Definition certificate tm c n := exists u, c -[ tm ]->* u /\ halted tm u /\ ones u n.
Definition rename (f:Q->Q) (c:cfg) : cfg := (f (fst c),snd c).
Lemma renamed_steps : forall m m' f a b, Perm m m' f ->
    a -[m]->* b -> rename f a -[m']->* rename f b.
Proof.
  intros m m' f a b P J. induction J as [a|a a' b S E0 I].
  - constructor.
  - eapply evstep_step;[|exact I]. destruct a as [q t],a' as [q' t'].
    exact (perm_step _ _ _ q t q' t' P S).
Qed.
Lemma renamed : forall m m' f a n, Perm m m' f ->
    certificate m a n -> certificate m' (rename f a) n.
Proof.
  intros m m' f a n P [u [R0 [H N]]]. exists (rename f u).
  split;[exact (renamed_steps _ _ _ _ _ P R0)|]. split.
  - destruct u as [q t]. exact (perm_halted _ _ _ q t P H).
  - destruct N as [q [l [r [s [E0 M]]]]]. subst u.
    exists (f q),l,r,s. split;[reflexivity|assumption].
Qed.
Lemma mirrored : forall m a n, certificate m a n ->
    certificate (flip m) (flip_conf a) n.
Proof.
  intros m a n [u [R0 [H N]]]. exists (flip_conf u). split.
  - apply flip_evstep,R0.
  - split;[apply flip_halted,H|]. destruct N as [q [l [r [s [E0 M]]]]]. subst u.
    exists q,r,l,s. split;[reflexivity|lia].
Qed.

Definition plus_map (q:Q) :=
  match q with A=>B|B=>C|C=>D|D=>E|E=>F|F=>G|G=>A end.
Definition b_map (q:Q) :=
  match q with A=>C|B=>A|C=>B|D=>D|E=>F|F=>G|G=>E end.
Definition c_map (q:Q) :=
  match q with A=>B|B=>C|C=>A|D=>F|E=>D|F=>E|G=>G end.
Definition f_map (q:Q) :=
  match q with A=>D|B=>E|C=>F|D=>B|E=>G|F=>A|G=>C end.
Ltac permute_check :=
  split; [intros [] [] T;try discriminate;reflexivity
         |intros [] [] s d u T;try discriminate;inversion T;reflexivity].
Lemma plus_perm : Perm tmH (parse hp_str) plus_map.
Proof. permute_check. Qed.
Lemma b_perm : Perm tmH (parse b_str) b_map.
Proof. permute_check. Qed.
Lemma c_perm : Perm (flip tmH) (parse c_str) c_map.
Proof. permute_check. Qed.
Lemma f_perm : Perm tmH (parse f_str) f_map.
Proof. permute_check. Qed.

Theorem original_h : certificate (parse h_str) c0 hscore.
Proof.
  apply (renamed tmH (parse h_str) (fun q=>q) c0 hscore);[permute_check|exact score_A].
Qed.
Theorem original_plus : certificate (parse hp_str) c0 hscore.
Proof.
  destruct (renamed _ _ _ c0 hscore plus_perm score_A) as [u [B1 P]].
  exists u. split;[|exact P].
  eapply evstep_step;[apply (@step_right (parse hp_str) A B S0 S0);reflexivity|].
  change ((B,(S0 >> zz,S0,zz)) -[parse hp_str]->* u). rewrite zz_cons. exact B1.
Qed.
Theorem original_b : certificate (parse b_str) c0 bscore.
Proof. exact (renamed _ _ _ (blank B) bscore b_perm score_B). Qed.
Theorem original_c : certificate (parse c_str) c0 cscore.
Proof. exact (renamed _ _ _ _ _ c_perm (mirrored tmH (blank C) cscore score_C)). Qed.
Theorem original_f : certificate (parse f_str) c0 bscore.
Proof. exact (renamed _ _ _ (blank F) bscore f_perm score_F). Qed.
