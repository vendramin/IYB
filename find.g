LoadPackage("io");

# No annoying warnings :)
SetInfoLevel(InfoWarning, 0);
SetInfoLevel(InfoMorph, 0);
SetInfoLevel(InfoPerformance, 0);

Save := function(name, data)
  local f;
  f := IO_File(Concatenation(name, ".g"), "w");
  IO_Write(f, name, " := ", String(data), ";\n");
  IO_Close(f);
end;

Holomorph := function(ab)
  local e, p, T, aut;

  e := AsSSortedList(ab);
  p := f->PermList(List(e, a->PositionSorted(e, f(a))));
  T := Group(List(GeneratorsOfGroup(ab), b->p(a->a*b)));
  aut := Group(List(GeneratorsOfGroup(AutomorphismGroup(ab)), f->p(a->Image(f,a))));

  return rec(e := e, n := Length(e), T := T, aut := aut, zero := PositionSorted(e, One(ab)));
end;

TransitiveSubgroupInHolomorph := function(F, D)
  local N, FN, e, K, Y, U, hU, C, X;
  for N in Filtered(NormalSubgroups(F), N -> IsAbelian(N) and
           (Size(N) = 1 or (IsPGroup(N) and Size(D.T) mod Size(N) = 0))) do
    FN := Image(NaturalHomomorphismByNormalSubgroup(F, N));
    for e in IsomorphicSubgroups(D.aut, FN) do 
      K := Image(e);
      Y := ClosureGroup(D.T, K);                       
      for U in Filtered(NormalSubgroups(Y), U->IsSubgroup(D.T, U) and Size(U)=Size(N)) do
        hU := NaturalHomomorphismByNormalSubgroup(Y, U);
        for C in ComplementClassesRepresentatives(Image(hU), Image(hU, D.T)) do
          X := PreImage(hU, C);
          if IsTransitive(X, [1..D.n]) and IdGroup(X) = IdGroup(F) then
            return X;
          fi;
        od;
      od;
    od;
  od;
  return fail;
end;

Brace := function(G, p, q, D, X)
  local Q, P, nat, phi, sP, rt, act, base, TQ, sQ, shift, iso, l, g;

  Q := SylowSubgroup(G, q); 
  P := SylowSubgroup(G, p);

  nat := NaturalHomomorphismByNormalSubgroup(G, Core(G,Q));
  phi := IsomorphismGroups(Image(nat), X);

  # p-part: left action of g on A_p is the permutation phi(g^-1)
  sP := g -> D.zero^Image(phi, Image(nat, g^-1));

  # q-part: left action on G/P, carried by the regular normal C_q 
  rt := RightTransversal(G, P);

  act := ActionHomomorphism(G, rt, OnRight);
  base := PositionCanonical(rt, One(G));

  TQ := SylowSubgroup(Image(act), q);
  sQ := g->RepresentativeAction(TQ, base, base^Image(act,g^-1));

  # additive group A_p x C_q on the points [1..n] and [n+1..n+q]
  shift := MappingPermListList([1..q], [D.n+1..D.n+q]);
  iso := IsomorphismPermGroup(G);
  l := [];
  for g in AsSSortedList(G) do
    Add(l, [ PermList(List(D.e, a->PositionSorted(D.e, a*D.e[sP(g)])))*sQ(g)^shift, Image(iso, g)]);
  od;
  return l;
end;

FindBracePQ := function(G)
  local Q, F, l, ab, D, X, c, p, q;

  c := Collected(Factors(Size(G)));         
  if Length(c) <> 2 or ForAll(c,x->x[2]>1) then
    return fail;       
  fi;

  q := Maximum(List(Filtered(c, x -> x[2] = 1), x -> x[1]));
  p := First(c, x -> x[1] <> q)[1];
  Q := SylowSubgroup(G, q);

  if Size(Q) <> q or Size(G) <> q * Size(SylowSubgroup(G, p)) then
    return fail;
  fi;
  F := Image(NaturalHomomorphismByNormalSubgroup(G, Core(G,Q)));
  l := AllSmallGroups(Size(G)/q, IsAbelian, true);
  SortBy(l, x->Length(AbelianInvariants(x)));
  for ab in l do
    Print("#  A_p = ", AbelianInvariants(ab), " ... \c");
    D := Holomorph(ab);
    X := TransitiveSubgroupInHolomorph(F, D);
    if X <> fail then
      Print("yes\n");
      return Brace(G, p, q, D, X);
    fi;
    Print("no\n");
  od;
  return fail;
end;


