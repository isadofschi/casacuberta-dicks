/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.Main
import CDCompact.OS.Chain.Realize
import CDCompact.Shared.AlgebraicTopology.CombComplex.Realization.Main
import CDCompact.Shared.AlgebraicTopology.CombComplex.Realization.TriModel
import CDCompact.Shared.AlgebraicTopology.CombComplex.Realization.TriLoops
import CDCompact.Shared.AlgebraicTopology.CombComplex.Model.SubcomplexModel
import CDCompact.Shared.AlgebraicTopology.CombComplex.Pi1.Iso

/-!
# The finite theorem for combinatorial complexes

`CasacubertaDicks.Comb.hasFixedVertex_of_finite`: a finite group acting on a finite contractible
combinatorial 2-complex has a fixed vertex. This is the combinatorial form of the finite
Casacuberta–Dicks theorem [SC25, Theorem A], [PSC25], formalized in `CDCompact`.

For a finite combinatorial `G`-2-complex `K`, the realization `K.RC = |K.tri|`
(`CDCompact.Comb.CombComplex.RC`) is a finite `2`-dimensional admissible `G`-CW complex.
* `CDCompact.Comb.CombComplex.isAcyclic_RC_iff`: `K.RC` is acyclic when `K` is.
* `fixedPointFree_RC`: `K.RC` has no fixed point when `K` has no fixed vertex.

Let `K` be a finite contractible combinatorial `G`-complex without a fixed vertex. Its realization
is acyclic and fixed point free, so `CDCompact.hasNontrivialUnitaryRep_of_acyclic` ([SC25,
Theorem A], second sentence) gives a nontrivial unitary representation of its `π₁`. But `K.RC` is
path connected and its combinatorial model `M (EqCW.trivial K.RC)` is simply connected
(`CDCompact.Bridge.triLoops`, `CDCompact.Bridge.simplyConnected_model_of_triLoops`), so `K.RC` is
simply connected (`CDCompact.Bridge.simplyConnectedSpace_of_comb`) and `π₁(K.RC)` has no
nontrivial representation. Contradiction. The Lean statement uses the second sentence of [SC25,
Theorem A] rather than the fixed point form, which avoids Whitehead's theorem for CW complexes.
-/

namespace CasacubertaDicks.Realization

section

open Set Finsupp CDCompact CDCompact.Comb CDCompact.Comb.CombComplex CDCompact.Smith
  CDCompact.OSChain

variable {G : Type} [Group G] {K : CombComplex G}

/-- No fixed vertex in `K` implies that the realization is fixed point free. -/
theorem fixedPointFree_RC (hK : ¬ K.HasFixedVertex) :
    FixedPointFree G (K.RC : Set K.RX) := by
  intro x
  by_contra hx
  push Not at hx
  obtain ⟨n, i, hxi⟩ := Topology.CWComplex.exists_openCell_of_mem x.2
  have hfix : ∀ g : G, cellSmul (isAdmissible (K := K)) g i = i := fun g =>
    mem_fixedCells_iff'.mp (CDCompact.mem_fixedCells_of_mem (isAdmissible (K := K)) (⊤ : Subgroup G) hxi
      fun h _ => hx h) g (Subgroup.mem_top g)
  have hw : ∀ w ∈ (i : AbstractSimplicialComplex.RealizationCell K.tri n).1.1, ∀ g : G, g • w = w :=
    fun w hw g => (cell_fixed_iff g i).mp (hfix g) w hw
  obtain ⟨κ, hκ⟩ := exists_carrier (K := K) (i : AbstractSimplicialComplex.RealizationCell K.tri n).1.2
  have hF : ∀ g : G, FixK K g κ := fun g => (hκ g).mp (fun w hw' => hw w hw' g)
  apply hK
  rcases κ with v | e | σ
  · exact ⟨v, hF⟩
  · exact ⟨K.src e, fun g => by rw [← K.smul_src, hF g]⟩
  · exact ⟨K.base σ, fun g => by rw [← K.smul_base, hF g]⟩

end

end CasacubertaDicks.Realization

open Set Topology CategoryTheory CDCompact CDCompact.Comb CDCompact.Comb.CombComplex
  CDCompact.Bridge

noncomputable section

namespace CasacubertaDicks.Comb

/-- **The finite theorem, combinatorial form** ([SC25, Theorem A], [PSC25]). A finite group acting
on a finite contractible combinatorial 2-complex has a fixed vertex. The only hypothesis is the
classification of the finite simple groups. -/
theorem hasFixedVertex_of_finite (hCFSG : TauCeti.ClassificationStatement.{0}) (G : Type)
    [Group G] [Finite G] (K : CDCompact.Comb.CombComplex G) (hfin : CDCompact.Comb.IsFinite K)
    (hcontr : CDCompact.Comb.Contractible K) :
    K.HasFixedVertex := by
  by_contra hnofix
  obtain ⟨hV, hE, hF⟩ := hfin
  have hac : IsAcyclic (K.RC : Set K.RX) := isAcyclic_RC_iff.mpr hcontr.2
  have hfpf : CDCompact.FixedPointFree G (K.RC : Set K.RX) :=
    CasacubertaDicks.Realization.fixedPointFree_RC hnofix
  have : RelCWComplex.FiniteDimensional (K.RC : Set K.RX) :=
    ⟨by filter_upwards [Filter.eventually_gt_atTop 2] with n hn using dimLE_RC n hn⟩
  have : RelCWComplex.FiniteType (K.RC : Set K.RX) := ⟨fun n => inferInstance⟩
  have : RelCWComplex.Finite (K.RC : Set K.RX) :=
    RelCWComplex.finite_of_finiteDimensional_finiteType _
  have hrep := CDCompact.hasNontrivialUnitaryRep_of_acyclic hCFSG G K.RX (K.RC : Set K.RX)
    isAdmissible dimLE_RC hac hfpf
  have : Nonempty (TopCat.of (K.RC : Set K.RX)) := ⟨⟨_, hac.1.some_mem⟩⟩
  have h0 : Limits.IsZero ((TauCeti.reducedSingularHomologyFunctor (ModuleCat.of ℤ ℤ) 0).obj
      (TopCat.of (K.RC : Set K.RX))) := by
    have := hac.2 0
    exact ModuleCat.isZero_of_subsingleton _
  have hpc : PathConnectedSpace (TopCat.of (K.RC : Set K.RX)) :=
    TauCeti.pathConnectedSpace_of_isZero_reducedSingularHomologyFunctor_zero h0
  have hC : ∀ a b : (K.RC : Set K.RX), Joined a b := fun a b =>
    PathConnectedSpace.joined (X := TopCat.of (K.RC : Set K.RX)) a b
  have hM : CDCompact.Comb.SimplyConnected (CDCompact.Bridge.Model.M (EqCW.trivial (K.RC : Set K.RX))) :=
    simplyConnected_model_of_triLoops (triLoops _ _) hcontr.1
  haveI := simplyConnectedSpace_of_comb (EqCW.trivial (K.RC : Set K.RX)) dimLE_RC hC hM
  exact not_hasNontrivialUnitaryRep_of_simplyConnected _ hrep

end CasacubertaDicks.Comb

end
