# This file computes the list of groups of Lemma 3.1.
#
# For n = 192 and 201 <= n <= 383, n not a prime power, we run over
# the solvable groups of order n and discard G if
#   (1) G is nilpotent;
#   (2) G has a proper normal Hall subgroup of nilpotency class at most two;
#   (3) O_p(G) and O_q(G) are nontrivial for two different primes p and q;
#   (4) G has a nontrivial proper abelian normal subgroup with a complement.

LogTo("candidates.log");

Discard := function(G)
  local primes, pi, H, N;

  # (1)
  if IsNilpotentGroup(G) then
    return 1;
  fi;

  # (2)
  primes := Set(Factors(Size(G)));
  for pi in Combinations(primes) do
    if pi <> [] and pi <> primes then
      H := HallSubgroup(G, pi);
      if IsNormal(G, H) and IsNilpotentGroup(H) and NilpotencyClassOfGroup(H) <= 2 then
        return 2;
      fi;
    fi;
  od;

  # (3)
  if Number(primes, p->Size(PCore(G, p)) > 1) >= 2 then
    return 3;
  fi;

  # (4)
  for N in NormalSubgroups(G) do
    if IsAbelian(N) and Size(N) > 1 and Size(N) < Size(G) and
       ComplementClassesRepresentatives(G, N) <> [] then
      return 4;
    fi;
  od;

  return fail;
end;

t0 := Runtime();
result := [];

for n in Concatenation([192], [201..383]) do
  if not IsPrimePowerInt(n) then
    for k in [1..NumberSmallGroups(n)] do
      G := SmallGroup(n, k);
      if IsSolvableGroup(G) and Discard(G) = fail then
        Add(result, [n, k]);
      fi;
    od;
  fi;
od;

Print("Groups not discarded: ", result, "\n");
Print("Total CPU time: ", Float((Runtime() - t0) / 1000), " s\n");
