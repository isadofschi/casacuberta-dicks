/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.CombComplex.Model.CombModelProof
import CDCompact.Shared.AlgebraicTopology.CombComplex.CellMap.Defs

/-!
# The combinatorial model of an infinite contractible `2`-dimensional `G`-CW complex

For an admissible action of `G` on a CW complex `C` of any cardinality, with `DimLE C 2`, the
model `Model.M (eqCWOfAdmissible hadm)` is simply connected (when `C` is contractible) and fixed
point free (when `C` is). No finiteness is used. The vanishing of `H₂` of the model
(`H2Zero`) is proved in `ModelH2`.
-/

open Set Topology Topology.RelCWComplex CategoryTheory CDCompact CDCompact.Bridge
  CDCompact.Bridge.Graph CDCompact.Bridge.Model

namespace CDCompact.Bridge

variable {G : Type} [Group G] {X : Type} [TopologicalSpace X] [T2Space X] {C : Set X}
  [CWComplex C] [MulAction G C]

/-- The combinatorial model of `C` (`Model.M`, for the reoriented CW structure). -/
noncomputable def modelM (hadm : IsAdmissibleAction G C) : Comb.CombComplex G :=
  @Model.M X _ _ G _ C (Smith.CWComplex.reparam (Smith.reorientData hadm)) _ (eqCWOfAdmissible hadm)

/-- The model is simply connected. -/
theorem modelSimplyConnected (hadm : IsAdmissibleAction G C) (hdim : DimLE C 2)
    (hcontr : ContractibleSpace C) : CDCompact.Comb.SimplyConnected (modelM hadm) := by
  let Q := eqCWOfAdmissible hadm
  letI : CWComplex C := Smith.CWComplex.reparam (Smith.reorientData hadm)
  haveI : SimplyConnectedSpace C := SimplyConnectedSpace.ofContractible C
  have hC : ∀ a b : C, Joined a b := fun a b => PathConnectedSpace.joined a b
  have hne : Nonempty (cell C 0) := by
    obtain ⟨x⟩ := (inferInstance : Nonempty C)
    obtain ⟨a, -⟩ := TauCeti.exists_joined_skeletonLT (C := C) (n := 0) (A := P0 C) (by simp)
      (skeletonLT C _).subset_complex x
    exact ⟨(TauCeti.zeroCellEquiv C).symm a⟩
  refine ⟨⟨hne, fun v w => Model.nonempty_hom Q hC v w⟩, fun v₀ => ?_⟩
  obtain ⟨φ, hφ⟩ := exists_surj Q hdim hC v₀
  exact hφ.subsingleton

/-- The model is fixed point free. -/
theorem modelFixedPointFree (hadm : IsAdmissibleAction G C) (hfpf : FixedPointFree G C) :
    ¬ (modelM hadm).HasFixedVertex := by
  let Q := eqCWOfAdmissible hadm
  letI : CWComplex C := Smith.CWComplex.reparam (Smith.reorientData hadm)
  rintro ⟨v, h⟩
  obtain ⟨g, hg⟩ := hfpf (ιC v)
  apply hg
  have h1 : ιC (g • v : cell C 0) = g • ιC v := by
    apply Subtype.ext
    exact (Q.smul_map g 0 v ![] (by simp)).symm
  rw [← h1]
  exact congrArg ιC (h g)

/-- The explicit model `modelM hadm` is simply connected and fixed point free. -/
theorem exists_model (hadm : IsAdmissibleAction G C) (hdim : DimLE C 2)
    (hcontr : ContractibleSpace C) (hfpf : FixedPointFree G C) :
    ∃ M : Comb.CombComplex G, M = modelM hadm ∧ CDCompact.Comb.SimplyConnected M ∧
      ¬ M.HasFixedVertex :=
  ⟨_, rfl, modelSimplyConnected hadm hdim hcontr, modelFixedPointFree hadm hfpf⟩

end CDCompact.Bridge
