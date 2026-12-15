(** The final left word has four independent repeat counts. *)
From G12 Require Export GData.
Definition nearLeft := rep P 2.
Definition afterLeft := rep P 3 ++ X.
Definition haltBlock : bits := [true;true;true;false;true;true;false;true;false;true;false;true;false].
Definition endB : bits := [true;false;true;false;true;false;true;false;true;false;true;false;true;true;false;true;false;true;false;true;false;true;false;true;false;true;false;true;false;true;true;false;true;false;true;true;false].
Definition endC : bits := [true;false;true;true;false;true;false;true;true;false;true;false;true;true;false;true;false;true;false;true;false;true;false].
Definition endD : bits := [true;false;true;false;true;false;true;false;true;false;true;false;true;false;true;true;false].
Definition terminal a b c d :=
  nearLeft ++ rep P a ++ afterLeft ++ haltBlock ++
  rep (X++X) b ++ endB ++ rep P c ++ endC ++ rep (X++X) d ++ endD.
