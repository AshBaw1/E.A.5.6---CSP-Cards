% Use this editor as a MiniZinc scratch book
include "globals.mzn";

int: k;
int: n;

int: m = k * n;

array[1..n, 1..k] of var 1..m: pos;

constraint
  all_different([pos[i,j] | i in 1..n, j in 1..k]);

constraint
  forall(i in 1..n, j in 1..k-1) (
    pos[i,j+1] = pos[i,j] + i + 1
  );

solve satisfy;

array[1..m] of var 1..n: sol;

constraint
  forall(i in 1..n, j in 1..k) (
    sol[pos[i,j]] = i
  );

output [
  "positions = \(pos)\n",
  "solution = \(sol)\n"
];