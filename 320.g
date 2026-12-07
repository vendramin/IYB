Read("find.g");

# No warnings 
SetInfoLevel(InfoMorph, 0);

t0 := Runtime();
n := 320;
LogTo("320.log");
candidates := [1581,1582];
done := [];

for k in candidates do

  t1 := Runtime();

  Print("ID: ", [n,k], "\c\n");
  tmp := FindBracePQ(SmallGroup(n,k));
  if not tmp = fail then 
    Add(done, k);
    Save(Concatenation("b", String(n), "_", String(k)), tmp);
  fi;
  Print("CPU time: ", Float((Runtime() - t1)/1000), " s\n");
  Print("--\c\n");
od;

Print("Total CPU time: ", Float((Runtime() - t0) / 1000), " s\n");

