/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file
`CFSG/LieType/SeitzGeneration/ExcParabolicTw.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Extracted for cd-compact by Iván Sadofschi Costa and Claude (Anthropic): the declarations below are
copied unchanged into a standalone module with fewer imports.
-/
module

public import CFSG.Blueprint.Catalog

/-! VENDOR shim: `nonempty_derivedCentralQuotient_equiv`, copied from AxiomMath/CFSG 965a077
(`CFSG/LieType/SeitzGeneration/ExcParabolicTw.lean`, Apache-2.0), so that
`Adapters.CatalogueFieldBridges.Exceptional` need not import the Seitz-generation module. -/

public section

namespace CFSG.LieType.SeitzGeneration

open CFSG.Blueprint

theorem nonempty_derivedCentralQuotient_equiv {G : Type} [Group G] (H C : Subgroup G)
    (h : ⁅H, H⁆ = C) (hZ : Subgroup.center C = ⊥) : Nonempty (DerivedCentralQuotient H ≃* C) := by
  subst h
  exact ⟨(QuotientGroup.quotientMulEquivOfEq hZ).trans QuotientGroup.quotientBot⟩

end CFSG.LieType.SeitzGeneration
