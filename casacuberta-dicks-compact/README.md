# Casacuberta–Dicks for finite 2-complexes, in Lean 4

This project is a Lean 4 formalization of the theorem

> **Theorem.** Every admissible action of a finite group on a finite contractible CW complex of
> dimension at most 2 has a fixed point.

The only hypothesis is the classification of finite simple groups, which enters as an argument
`hCFSG : TauCeti.ClassificationStatement.{0}`.
We keep it as a hypothesis to avoid both vendoring the full AxiomMath/CFSG repository and patching it so that it builds with a more recent TauCeti revision than the one it pins. 


## References

The three papers formalized:

- [SC25] I. Sadofschi Costa, *Group actions on contractible 2-complexes I*, Invent. Math. **242**
  (2025), 531–562, arXiv:2102.11458. Formalized: Theorem A (the main theorem), Theorem B, Proposition 11.3.
- [PSC25] K. I. Piterman, I. Sadofschi Costa, *Group actions on contractible 2-complexes II*,
  Invent. Math. **242** (2025), 563–570, arXiv:2102.11459. Formalized: Theorem C.
- [OS02] B. Oliver, Y. Segev, *Fixed point free actions on Z-acyclic 2-complexes*, Acta Math.
  **189** (2002), 203–285. Formalized: Theorems A and B, using CFSG.

Inputs that the papers cite are also formalized: Brown, Swan, Rim, Jacobinski,
Gerstenhaber–Rothaus, Howie, Aschbacher–Segev, Kleidman (²G₂(q)), Hartley, and facts about
specific finite simple groups. The Lean files cite the works below by these keys. Works cited in
only one or two files have their full reference in the module docstring of those files.

- [A2] M. Aschbacher, *Overgroups of Sylow subgroups in sporadic groups*, Mem. Amer. Math. Soc.
  **60** (1986), no. 343.
- [AS] M. Aschbacher, Y. Segev, *A fixed point theorem for groups acting on finite 2-dimensional
  acyclic simplicial complexes*, Proc. London Math. Soc. (3) **67** (1993), 329–354.
- [Atl] J. H. Conway, R. T. Curtis, S. P. Norton, R. A. Parker, R. A. Wilson, *Atlas of finite
  groups*, Clarendon Press, Oxford, 1985.
- [BHRD] J. N. Bray, D. F. Holt, C. M. Roney-Dougal, *The maximal subgroups of the
  low-dimensional finite classical groups*, London Math. Soc. Lecture Note Ser. 407, Cambridge
  University Press, 2013.
- [Bourbaki] N. Bourbaki, *Groupes et algèbres de Lie. Chapitres 2 et 3*, Éléments de
  Mathématique, Springer, 2006.
- [Br] K. S. Brown, *Presentations for groups acting on simply-connected complexes*, J. Pure Appl.
  Algebra **32** (1984), 1–10.
- [Carter] R. W. Carter, *Simple groups of Lie type*, Pure and Applied Mathematics 28, Wiley,
  1972.
- [Dornhoff] L. Dornhoff, *Group representation theory. Part A: Ordinary representation theory*,
  Pure and Applied Mathematics 7, Marcel Dekker, 1971.
- [GLS3] D. Gorenstein, R. Lyons, R. Solomon, *The classification of the finite simple groups.
  Number 3*, Math. Surveys Monogr. 40.3, Amer. Math. Soc., 1998.
- [GR] M. Gerstenhaber, O. S. Rothaus, *The solution of sets of equations in groups*, Proc. Nat.
  Acad. Sci. U.S.A. **48** (1962), 1531–1533.
- [Ha] R. W. Hartley, *Determination of the ternary collineation groups whose coefficients lie in
  the GF(2ⁿ)*, Ann. of Math. (2) **27** (1925), 140–158.
- [Howie] J. Howie, *On pairs of 2-complexes and systems of equations over groups*, J. Reine
  Angew. Math. **324** (1981), 165–174.
- [Hu] B. Huppert, *Endliche Gruppen I*, Grundlehren der mathematischen Wissenschaften 134,
  Springer, 1967.
- [Jac] H. Jacobinski, *Genera and decompositions of lattices over orders*, Acta Math. **121**
  (1968), 1–29.
- [JT] Z. Janko, J. G. Thompson, *On a class of finite simple groups of Ree*, J. Algebra **4**
  (1966), 274–292.
- [Kl] P. B. Kleidman, *The maximal subgroups of the Chevalley groups G₂(q) with q odd, the Ree
  groups ²G₂(q), and their automorphism groups*, J. Algebra **117** (1988), 30–71.
- [Lee] J. M. Lee, *Introduction to smooth manifolds*, 2nd ed., Graduate Texts in Mathematics
  218, Springer, 2013.
- [Quillen] D. Quillen, *Homotopy properties of the poset of nontrivial p-subgroups of a group*,
  Adv. Math. **28** (1978), 101–128.
- [Rim] D. S. Rim, *Modules over finite groups*, Ann. of Math. (2) **69** (1959), 700–712.
- [S1] Y. Segev, *Group actions on finite acyclic simplicial complexes*, Israel J. Math. **82**
  (1993), 381–394.
- [Swan] R. G. Swan, *Induced representations and projective modules*, Ann. of Math. (2) **71**
  (1960), 552–578.
- [Sz] M. Suzuki, *On a class of doubly transitive groups*, Ann. of Math. (2) **75** (1962),
  105–145.
- [Wa] H. N. Ward, *On Ree's series of simple groups*, Trans. Amer. Math. Soc. **121** (1966),
  62–89.

## Checking the result

What has to be trusted is Lean's kernel, Mathlib, TauCeti and the statement in
`comparator/Challenge.lean`. That file imports only Mathlib and TauCeti (finite CW complexes,
contractibility, and `TauCeti.ClassificationStatement`). It states `casacubertaDicksFinite` with
`sorry` and copies verbatim the three definitions it uses: `IsAdmissibleAction`, `DimLE` and
`HasFixedPoint`. Oliver–Segev's Theorem A and the rest of the proof are not part of the trusted
statement.

- [Comparator](https://github.com/leanprover/comparator) (`lake comparator`, built into Lake)
  checks that the declarations of the same names in the project (`comparator/Solution.lean`
  imports `CDCompact.CD.Main`) have the same statements, use the same definitions, and depend only
  on the standard axioms:
  ```sh
  lake build Challenge Solution
  lake comparator --config comparator/comparator.json
  ```
  It replays the whole proof in the kernel, which needs far more memory than the build (over
  16 GB), and a sandbox (bubblewrap).
- `comparator/CheckStatements.lean` makes the same statement comparison cheaply, trusting the
  `.olean` files of the build instead of replaying the proofs: same statements, the same
  definitions (followed recursively), and only the permitted axioms. It takes seconds:
  ```sh
  lake build Challenge Solution
  lake env lean --run comparator/CheckStatements.lean
  ```
- `scripts/Axioms.lean` prints the axioms of the headline theorems and of every numbered
  result. Its expected output, `scripts/Axioms.expected.txt`, lists only `propext`,
  `Classical.choice` and `Quot.sound`.

## Layout

| directory | contents | files | lines |
|---|---|---:|---:|
| `CDCompact/CD/` | the formalization of [SC25] and [PSC25] | 100 | 21,798 |
| `CDCompact/OS/` | the formalization of [OS02] | 181 | 34,355 |
| `CDCompact/Cited/` | results from other papers, one directory per paper: Brown, Gerstenhaber–Rothaus, Howie, Jacobinski, Rim, Swan | 36 | 7,112 |
| `CDCompact/FiniteSimpleGroups/` | facts about specific finite (simple) groups: subgroup structure, automorphisms, small isomorphisms, sporadic data | 457 | 104,520 |
| `CDCompact/Shared/` | general mathematics not specific to any of the papers, organized like Mathlib | 284 | 57,650 |
| **total `CDCompact/`** | | **1,058** | **225,435** |
| `vendor/` | pieces of AxiomMath/CFSG and compatibility shims | 7,027 | 3,664,381 |

## Building

The project uses Lean `v4.37.0-rc1` (`lean-toolchain`) and depends on
[TauCeti](https://github.com/TauCetiProject/TauCeti), which brings Mathlib. Fetch both caches
before building; never compile Mathlib or TauCeti from source:

```sh
lake exe cache get                     # Mathlib
(cd .lake/packages/TauCeti && bash scripts/lake-cache-get.sh .)   # TauCeti
lake build CDCompact
lake env lean scripts/Axioms.lean      # compare with scripts/Axioms.expected.txt
```

A full build compiles about 40 000 modules. Most of them come from the caches; the vendored
certificate modules are compiled locally and are slow. Some files need
5–12 GB of memory each. With 16 GB, run `scripts/build_sporadic.sh` first: it builds the heaviest ones
one at a time.

## Credits and license

This is an autoformalization. It was directed by Iván Sadofschi Costa and written by Claude
(Anthropic), models Claude Opus 5.5, Claude Sonnet 5.5 and Claude Fable 5.2.

Released under the Apache 2.0 license, see `LICENSE`. The vendored code in `vendor/` (from
AxiomMath/CFSG, plus one shim from TauCeti, both Apache 2.0) carries its own attribution headers;
`vendor/README.md` lists the sources, the header convention and the provenance of each shim.
