# A note on IYB groups 

This repository contains supporting code for the paper 
[A note on IYB groups](https://arxiv.org/abs/2612.11565), by R. Cascella, and L. Vendramin.

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24935831.svg)](https://doi.org/10.5281/zenodo.24935831)


## Files

* `find.g`: Basic functions to find IYB structures (Lemma 3.2).
* `candidates.g`: The file computes the list of groups of Lemma 3.1.
* `192.g`: The file constructs the IYB structure for the 36 groups of order 192 of Lemma 3.1 (this proves Lemma 3.3). It takes about 4 hours.
* `320.g`: The file constructs the IYB structure for the 2 groups of order 320 of Lemma 3.1 (this proves Lemma 3.3).
* `384.g`: The file shows that the group with ID `[384,569]` is not IYB (Proposition 3.4).

The `.log` files contain the output of these calculations.

## Data

The folder `data` contains all the IYB structures constructed. 

## How to use the data?

In the paper, we proved that all solvable groups of order 192 and 320 are IYB.
Up to some exceptions, this follows from results existing in the literature.
However, there are some particular cases to consider explicitly. 

For example, one needs to construct explicitly an IYB structure on the group
with ID `[192,180]`. The folder `data` contains these structures. To use this
information, one needs to proceed as follows. 

### Example 

We will use the IYB structure on the group with ID `[192,180]` 
and check that the data of the file is indeed a brace. 

```
gap> LoadPackage("YangBaxter");
true
gap> Read("data/b192_180.g");
gap> br := Skewbrace(b192_180);;
gap> mul := UnderlyingMultiplicativeGroup(br);;
gap> IdGroup(mul);
[ 192, 180 ]
gap> add := UnderlyingAdditiveGroup(br);;
gap> AbelianInvariants(add);
[ 2, 2, 3, 4, 4 ]
gap> IS_BRACE(br);
true
```

