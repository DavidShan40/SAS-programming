/* cap input rows for the captured run */
options obs=100;

/* small deterministic stand-in for the RCT table the script imports from ExerciseRCT.xlsx */
data RCT;
  do id = 1 to 32;
    GroupNum = 1 + mod(id, 4);
    SEX = 1 + mod(floor(id / 4), 2);
    VO2MAXV00 = 2 + mod(id * 7, 13) / 10 + SEX * 0.5;
    VO2MAXV04 = VO2MAXV00 + (GroupNum - 1) * 0.05 + mod(id, 3) / 20 - 0.05;
    VO2MAXV08 = VO2MAXV00 + (GroupNum - 1) * 0.08 + mod(id, 5) / 25 - 0.05;
    VO2MAXV16 = VO2MAXV00 + (GroupNum - 1) * 0.10 + mod(id, 4) / 20 - 0.05;
    VO2MAXV24 = VO2MAXV00 + (GroupNum - 1) * 0.12 + mod(id, 7) / 30 - 0.08;
    if mod(id, 11) = 0 then VO2MAXV24 = .;
    output;
  end;
run;
