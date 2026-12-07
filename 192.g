Read("find.g");

n := 192;
LogTo("192.log");

t0 := Runtime();

candidates := [ 180, 181, 183, 187, 945, 947, 948, 950, 953, 954,
  962, 963, 964, 965, 966, 979, 982, 983, 984, 985, 986, 987,
  988, 989, 990, 1017, 1018, 1019, 1482, 1483, 1484, 1485,
  1486, 1491, 1492, 1494 ];

done := [];

for k in candidates do

  t1 := Runtime();

  Print("ID: ", [n, k], "\c\n");
  tmp := FindBracePQ(SmallGroup(n,k));
  if not tmp = fail then 
    Add(done, k);
    Save(Concatenation("b", String(n), "_", String(k)), tmp);
  fi;
  Print("CPU time: ", Float((Runtime() - t1) / 1000), " s\n");
  Print("--\c\n");
od;

Print("Total CPU time: ", Float((Runtime() - t0) / 1000), " s\n");

