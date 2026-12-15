From G12 Require Export GData.
Definition terminal p u := rep P p ++ X ++ [false] ++ W ++ rep X u ++ Zb.
