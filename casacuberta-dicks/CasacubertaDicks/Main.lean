/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CasacubertaDicks.Tower.Main
import CasacubertaDicks.Realization.Model
import CDCompact.Shared.AlgebraicTopology.GCW.HasFixedPoint

/-!
# The Casacuberta–Dicks conjecture

Every admissible action of a finite group on a contractible CW complex of dimension at most `2`,
of any cardinality, has a fixed point. The setting is that of `CDCompact` (`CDCompact.CD.Main`): a
CW complex `C` in a Hausdorff space `X` with an admissible action of `G` on `↥C`; here `C` need
not be finite.

The proof follows [SC26]:
* reduce to a contractible combinatorial `G`-2-complex without fixed vertices
  (`Realization.exists_combModel`);
* apply the combinatorial theorem `Comb.hasFixedVertex`, proved with Howie's towers [Howie] from
  Whitehead's asphericity conjecture for finite subcomplexes of contractible 2-complexes
  ([BIKM, Corollary B], `whitehead_finiteSubcomplex`) and the finite theorem
  ([SC25, Theorem A], [PSC25], `CDCompact.hasNontrivialUnitaryRep_of_acyclic`).

The only hypothesis is the classification of the finite simple groups
(`TauCeti.ClassificationStatement`), which enters through the finite theorem.

## References

* [SC26] I. Sadofschi Costa, *The Casacuberta–Dicks conjecture*, arXiv:2612.25001.
* [BIKM] L. Bartholdi, V. Ionin, A. Kuzminskiy, R. Mikhailov, *On the Whitehead asphericity
  conjecture*, arXiv:2612.22493.
* [SC25] I. Sadofschi Costa, *Group actions on contractible 2-complexes I*, Invent. Math. **242**
  (2025), 531–562, arXiv:2102.11458.
* [PSC25] K. I. Piterman, I. Sadofschi Costa, *Group actions on contractible 2-complexes II*,
  Invent. Math. **242** (2025), 563–570, arXiv:2102.11459.
* [Howie] J. Howie, *On pairs of 2-complexes and systems of equations over groups*, J. Reine
  Angew. Math. **324** (1981), 165–174.
-/

open Set Topology Topology.RelCWComplex CategoryTheory

namespace CasacubertaDicks

open CDCompact

/-- **The Casacuberta–Dicks conjecture** [SC26]. Every admissible action of a finite group on a
contractible CW complex of dimension `≤ 2`, of any cardinality, has a fixed point. From CFSG,
the only hypothesis. -/
theorem casacubertaDicks (hCFSG : TauCeti.ClassificationStatement.{0})
    (G : Type) [Group G] [Finite G] (X : Type) [TopologicalSpace X] [T2Space X] (C : Set X)
    [CWComplex C] [MulAction G C] (hadm : IsAdmissibleAction G C)
    (hdim : DimLE C 2) [ContractibleSpace C] : HasFixedPoint G C := by
  by_contra hfix
  obtain ⟨M, hM, hfree⟩ := Realization.exists_combModel G X C hadm hdim inferInstance
    (fixedPointFree_iff_not_hasFixedPoint.2 hfix)
  exact hfree (Comb.hasFixedVertex hCFSG G M hM)

end CasacubertaDicks
