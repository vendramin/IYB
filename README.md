# On IYB groups 

This repository contains supporting code for the paper 
_A note on IYB groups_, by R. Cascella, and L. Vendramin.

## Files

* `192.g`: The file constructs the IYB structure for the 36 groups of order 192 of Lemma 3.1.
* `320.g`: The file constructs the IYB structure for the 2 groups of order 320 of Lemma 3.1.
* `384.g`: The file shows that the group with ID [384,569] is not IYB.

## Data

The folder constains all the IYB structures constructed. 

## How to use the data?

In the paper, we proved that all solvable groups of order 192 and 320 are IYB.
Up to some exceptions, this follows from results existing in the literature.
However, there are some particular cases to consider explicitly. 

For example, one needs to construct explicitly a IYB structure on the group
with ID `[192,180]`. The folder `data` contains these structures. To use this
information, one needs to proceed as follows. 

### Example 

We will use the IYB structure on the group with ID `[192,180]`. 

```
gap> LoadPackage("YangBaxter");
true
gap> Read("b192_180.g");
gap> br := Skewbrace(b192_180);;
gap> mul := UnderlyingMultiplicativeGroup(br);;
gap> IdGroup(mul);
[ 192, 180 ]
gap> add := UnderlyingAdditiveGroup(br);;
gap> AbelianInvariants(add);
[ 2, 2, 3, 4, 4 ]
```
