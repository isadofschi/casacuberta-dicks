# Vendored code

## `axiom-cfsg/`: AxiomMath/CFSG

Lean files from [AxiomMath/CFSG](https://github.com/AxiomMath/CFSG) at commit `965a077`, released
under the Apache 2.0 license (copy in `axiom-cfsg/LICENSE`). Only the modules this project needs are
vendored, mostly certificates about specific groups, together with the data files that some
certificate modules read during elaboration (copied unchanged; they carry no header).

The upstream files have no copyright header. Each vendored file starts with a notice naming the
upstream commit and file:

```
/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Models.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
```

The last line states what was changed:

- `Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.`: import lists
  are cut down to the vendored modules.
- `Modified for cd-compact: changes are marked `-- VENDOR:` (imports as upstream).`: certificate
  modules copied with their imports, then edited.
- `Unmodified.`: certificate modules identical to upstream apart from the notice.

Every other change (ports to this project's Lean, Mathlib and TauCeti, cut declarations) is
recorded by a `-- VENDOR:` line after `module`. Attribution notices inside upstream files (e.g.
`CFSG/ThirdParty/Mathlib/SmoothGroupAlgClosed.lean`, adapted from Mathlib) are kept.
`CFSG/Blueprint/NativeSporadicJ1.lean` is not an upstream file: it is the J₁ part of upstream
`CFSG/Blueprint/NativeSporadic.lean`, split off (its notice says "part of file").

## Compatibility shims

`axiom-cfsg-compat/CFSG/VendorCompat*` holds the shims; the regeneration copies them to
`axiom-cfsg/CFSG/VendorCompat*` (the copies there may have pruned imports, the headers are the
same). They replace declarations that are missing from this project's dependencies, or that sit
in upstream modules with very large import closures.

| Shim (`CFSG/VendorCompat…`) | Source | Copyright |
| --- | --- | --- |
| `.lean` (`normal_conj_mem`) | written for cd-compact | Iván Sadofschi Costa |
| `/AltFiveSimple.lean` | written for cd-compact | Iván Sadofschi Costa |
| `/CentralizerEq.lean` | written for cd-compact | Iván Sadofschi Costa |
| `/CoxeterSimple.lean` | written for cd-compact (statement as in TauCeti `1f9b441`, `TauCeti/GroupTheory/Coxeter/Geometric.lean`) | Iván Sadofschi Costa |
| `/Coxeter.lean` | TauCeti `1f9b441`, `TauCeti/LinearAlgebra/RootSystem/Coxeter/Matrix.lean` (two declarations, modified) | The Tau Ceti contributors |
| `/Sz/FactsBits.lean` | AxiomMath/CFSG `965a077`, `CFSG/CGT/T75E/RootOrders.lean` (extracted) | AxiomMath/CFSG authors |
| `/Sz/IsSz.lean` | AxiomMath/CFSG, `CFSG/Quasithin/Background/A3StructureDefs.lean` (extracted) | AxiomMath/CFSG authors |
| `/Sz/BenderBits.lean` | AxiomMath/CFSG, `CFSG/Holt/BenderBasic.lean`, `CFSG/Goldschmidt/Steps/G32QSz8.lean`, `CFSG/SignalizerFunctorTheorem/CatalogBridge/NearSz.lean` (extracted) | AxiomMath/CFSG authors |
| `/Sz/CardIsSz.lean` | AxiomMath/CFSG, `CFSG/Quasithin/Background/F918Z4c1Sz.lean` (adapted) | AxiomMath/CFSG authors |
| `/Sz/CentralizerEquiv.lean` | AxiomMath/CFSG, `CFSG/LocalAnalysis/ProperTwoGeneratedCore/LocalCriterionDenominator{Centralizers,Cyclic}.lean` (adapted) | AxiomMath/CFSG authors |
| `/Sz/PointAction.lean` | AxiomMath/CFSG, `…/Section23/ProofsSzPointAction.lean`, `CFSG/LocalAnalysis/EvenBN/GMSK/SzFacts.lean`, `CFSG/GH74/Filter/Statements.lean` (adapted) | AxiomMath/CFSG authors |
| `/Walter/Main.lean` | AxiomMath/CFSG, `CFSG/Walter/FinalNative.lean`, `CFSG/Milestones/CL_LIT_Walter_abelian_Sylow_two_simple.lean` (adapted) | AxiomMath/CFSG authors |
| `/Exc/FieldFrob.lean` | AxiomMath/CFSG, `CFSG/LieType/Chevalley/EvenExceptionalActorCoverage.lean` (adapted) | AxiomMath/CFSG authors |
| `/Exc/DerivedCentralQuotient.lean` | AxiomMath/CFSG, `CFSG/LieType/SeitzGeneration/ExcParabolicTw.lean` (extracted) | AxiomMath/CFSG authors |
| `/Exc/QuotCenter.lean` | AxiomMath/CFSG, `CFSG/LocalAnalysis/AGLEmbedding/KFactProofs/ONanLieOutDiagBasic.lean` (extracted) | AxiomMath/CFSG authors |
| `/Exc/FrobBits.lean` | AxiomMath/CFSG, `CFSG/LocalAnalysis/EvenBN/G2/Automorphisms.lean` (adapted: one instance added) | AxiomMath/CFSG authors |
| `/Exc/SylowConj.lean` | AxiomMath/CFSG, `CFSG/GroupTheory/QuasiDihedralFusion/Basic.lean` (extracted) | AxiomMath/CFSG authors |

"Extracted" means the declarations are copied unchanged into a standalone module; "adapted"
means they were also changed, as the file's header says. Each shim's header carries the source,
the copyright line of its origin and, if it is not verbatim, what was changed and by whom. Shims
written for cd-compact carry the project header (Apache 2.0, `../LICENSE`).

TauCeti (https://github.com/TauCetiProject/TauCeti) is released under the Apache 2.0 license, the
same text as `axiom-cfsg/LICENSE`.
