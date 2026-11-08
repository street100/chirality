# reads probe lines; prints which of R0..R4 are red
/^ctor / {nc++; if ($3!=0) fielded++}
/^extern / {ne++}
/^extern .* parse / {np++; if ($2!=$4) r2bad++; cmp=$6; sig=$8;
  if (sig=="i64,i64,->Bool" && cmp==1) ok3++; else if (sig=="i64,i64,->i64" && cmp==0) ok3++; else r3bad++;
  if (sig ~ /Bool$/) nb++; else ni++}
END { red="";
  if (nc<1 || ne<1) red=red" R0";
  if (nc!=np) red=red" R1";
  if (r2bad>0) red=red" R2";
  if (r3bad>0) red=red" R3";
  if (fielded>0) red=red" R4";
  printf "ctors=%d externs=%d parsed=%d i64=%d bool=%d red=[%s]\n", nc, ne, np, ni, nb, red }
