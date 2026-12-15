/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.CombComplex.Model.SubcomplexModel
import CDCompact.Shared.AlgebraicTopology.CombComplex.Model.CellularH1
import CDCompact.Shared.AlgebraicTopology.CombComplex.Model.CellularH2
import CDCompact.Shared.AlgebraicTopology.CombComplex.Model.FiniteSub
import CDCompact.Shared.AlgebraicTopology.CombComplex.HurewiczRank
import CDCompact.Shared.AlgebraicTopology.GCW.Acyclic

/-!
# `H₂` of the model vanishes; the model of an acyclic complex of any cardinality is acyclic

* `h2Zero_model_of_finite`: for a finite path-connected CW complex `Y` with
  `DimLE Y 2` and injective cellular `∂₂`, the trivial-group model `M (EqCW.trivial Y)` has `H₂ = 0`.
  Euler trick: `exists_surj` gives `π₁(Y) ↠ π₁(M)`, and `h2Zero_of_euler_le` combines it with the
  cellular Euler inequality `euler_le_ab`.
* `h2Zero_MSub` (B1e3): the same for a finite path-connected subcomplex `E` of an acyclic `C` with
  `DimLE C 2` (`cellular_d2_injective_sub`).
* `h2Zero_M`: for **any** equivariant structure `Q : EqCW G C` on an acyclic `C` with
  `DimLE C 2` (any cardinality), `H₂(M Q) = 0`. A `2`-cycle has finite support; it lies in a finite
  path-connected subcomplex (`exists_finite_connected_subcomplex`) on which `∂₂` of the model is
  injective (`d3_injOn_sub_trivial`).
* `acyclic_M_inf`: the model `M Q` of an acyclic `2`-dimensional complex of any cardinality is
  acyclic (perfect `π₁` through `exists_surj` and `IsAcyclic.commutator_eq_top`, `H₂ = 0` by `h2Zero_M`,
  `acyclic_of_perfect_of_injective`). Finite form: `acyclic_M` (`Model/SubModel.lean`).
* `combModelGen`: the topological bridge for complexes of any cardinality.
-/

open Set Topology Topology.RelCWComplex CategoryTheory Finsupp CDCompact CDCompact.Bridge
  CDCompact.Bridge.Graph CDCompact.Bridge.Model

namespace CDCompact.Bridge

variable {X : Type} [TopologicalSpace X] [T2Space X]

/-- **B1e3, general form.** -/
theorem h2Zero_model_of_finite (Y : Set X) [CWComplex Y] [Finite (cell Y 0)] [Finite (cell Y 1)]
    [Finite (cell Y 2)] [PathConnectedSpace Y] (hdim : DimLE Y 2)
    (hinj : Function.Injective (Smith.cd Y ℤ 3)) :
    CDCompact.Comb.H2Zero (M (EqCW.trivial Y)) := by
  have hC : ∀ a b : Y, Joined a b := fun a b => PathConnectedSpace.joined a b
  obtain ⟨y⟩ := (inferInstance : Nonempty Y)
  obtain ⟨v₀⟩ : Nonempty (cell Y 0) := Smith.nonempty_iff_cell_zero.mp ⟨y.1, y.2⟩
  let Q := EqCW.trivial Y
  obtain ⟨φ, hφ⟩ := exists_surj Q hdim hC v₀
  haveI := moduleFinite_ab Y (ιC v₀)
  haveI : Finite (M Q).V := ‹Finite (cell Y 0)›
  haveI : Finite (M Q).E := ‹Finite (cell Y 1)›
  haveI : Finite (M Q).F := ‹Finite (cell Y 2)›
  exact CDCompact.Comb.h2Zero_of_euler_le (K := M Q) v₀ (fun v => nonempty_hom Q hC v₀ v) φ hφ
    (euler_le_ab Y hinj (ιC v₀))

/-- **B1e3.** A finite path-connected subcomplex `E` of an acyclic `2`-dimensional complex has a
trivial-group model with `H₂ = 0`. -/
theorem h2Zero_MSub {C : Set X} [CWComplex C] (hac : IsAcyclic C) (hdim : DimLE C 2)
    (E : CWComplex.Subcomplex C) (hfin : RelCWComplex.Finite (E : Set X))
    (hpc : IsPathConnected (E : Set X)) :
    CDCompact.Comb.H2Zero (MSub E) := by
  haveI := hfin
  haveI : PathConnectedSpace (E : Set X) := isPathConnected_iff_pathConnectedSpace.mp hpc
  haveI : ∀ n, Finite (cell (E : Set X) n) := fun n => RelCWComplex.FiniteType.finite_cell n
  have hdimE : DimLE (E : Set X) 2 := fun n hn =>
    ⟨fun i => (hdim n hn).false (cast (CWComplex.Subcomplex.cell_def E n) i).1⟩
  exact h2Zero_model_of_finite (E : Set X) hdimE (cellular_d2_injective_sub hac hdim E)

end CDCompact.Bridge

namespace CDCompact.Bridge

variable {X : Type} [TopologicalSpace X] [T2Space X]

/-- An acyclic CW complex is path connected (reduced `H₀ = 0`). -/
lemma pathConnectedSpace_of_isAcyclic' {C : Set X} [CWComplex C] (hac : IsAcyclic C) :
    PathConnectedSpace C := by
  have : Nonempty (TopCat.of C) := ⟨⟨_, hac.1.some_mem⟩⟩
  have h0 : Limits.IsZero ((TauCeti.reducedSingularHomologyFunctor (ModuleCat.of ℤ ℤ) 0).obj
      (TopCat.of C)) := by
    have := hac.2 0
    exact ModuleCat.isZero_of_subsingleton _
  exact TauCeti.pathConnectedSpace_of_isZero_reducedSingularHomologyFunctor_zero h0

/-- **`H₂` of the model vanishes, any cardinality.** For an equivariant structure
`Q : EqCW G C` on an acyclic CW complex `C` with `DimLE C 2`, `∂₂` of the combinatorial model
`M Q` is injective. -/
theorem h2Zero_M {G : Type} [Group G] {C : Set X} [CWComplex C] [MulAction G C] (Q : EqCW G C)
    (hdim : DimLE C 2) (hac : IsAcyclic C) : CDCompact.Comb.H2Zero (M Q) := by
  haveI := pathConnectedSpace_of_isAcyclic' hac
  have hpc : IsPathConnected C := isPathConnected_iff_pathConnectedSpace.mpr inferInstance
  change Function.Injective ((M Q).d 3)
  rw [injective_iff_map_eq_zero]
  show ∀ x : cell C 2 →₀ ℤ, (M Q).d 3 x = 0 → x = 0
  intro x hx
  obtain ⟨E, hS, -, hfin, hEpc⟩ := CDCompact.Bridge.exists_finite_connected_subcomplex hpc
    ((fun c : cell C 2 => (⟨2, c⟩ : Σ n, cell C n)) '' (x.support : Set (cell C 2)))
    (x.support.finite_toSet.image _)
  have h2 := CDCompact.Bridge.h2Zero_MSub hac hdim E hfin hEpc
  have hxE : x ∈ (supported ℤ ℤ (E.I 2 : Set (cell C 2)) : Set (cell C 2 →₀ ℤ)) :=
    fun c hc => hS _ ⟨c, hc, rfl⟩
  exact CDCompact.Bridge.d3_injOn_sub_trivial Q E h2 hxE (Submodule.zero_mem _)
    (hx.trans (map_zero ((M Q).d 3)).symm)

/-- **The combinatorial model of an acyclic `2`-dimensional equivariant complex is acyclic**, for
complexes of any cardinality: `π₁(M Q)` is perfect (a quotient of the perfect `π₁(C)`,
`exists_surj`, `IsAcyclic.commutator_eq_top`) and `H₂(M Q) = 0` (`h2Zero_M`). The finite form is `acyclic_M`. -/
theorem acyclic_M_inf {G : Type} [Group G] {C : Set X} [CWComplex C] [MulAction G C]
    (Q : EqCW G C) (hdim : DimLE C 2) (hac : IsAcyclic C) : (Model.M Q).Acyclic := by
  haveI := pathConnectedSpace_of_isAcyclic' hac
  have hC : ∀ a b : C, Joined a b := fun a b => PathConnectedSpace.joined a b
  obtain ⟨a, -⟩ := TauCeti.exists_joined_skeletonLT (C := C) (n := 0) (A := P0 C) (by simp)
    (skeletonLT C _).subset_complex ⟨_, hac.1.some_mem⟩
  let v₀ : cell C 0 := (TauCeti.zeroCellEquiv C).symm a
  obtain ⟨φ, hφ⟩ := exists_surj Q hdim hC v₀
  have hperf : commutator (Comb.CombComplex.pi1 (Model.M Q) v₀) = ⊤ := by
    rw [commutator_def, ← Subgroup.map_top_of_surjective φ hφ, ← Subgroup.map_commutator,
      (commutator_def _).symm.trans (hac.commutator_eq_top (ιC v₀))]
  exact Comb.CombComplex.acyclic_of_perfect_of_injective v₀
    (fun v => Model.nonempty_hom Q hC v₀ v) hperf (h2Zero_M Q hdim hac)

/-- **The topological bridge for complexes of any cardinality.** An admissible `2`-dimensional
acyclic `G`-CW complex `C` (no finiteness of `G` or of the cells) has a combinatorial model `M`
with an equivariant vertex map, cell sets in bijection with those of `C`, connected graph, a
surjection `π₁(C) → π₁(M)`, and `M` acyclic. The finite form is `combModel`. -/
theorem combModelGen :
    ∀ (G : Type) [Group G] (X : Type) [TopologicalSpace X] [T2Space X] (C : Set X)
      [CWComplex C] [MulAction G C],
      IsAdmissibleAction G C → DimLE C 2 → IsAcyclic C →
      ∃ (M : Comb.CombComplex G) (ι : M.V → C) (v₀ : M.V),
        (∀ (g : G) v, ι (g • v) = g • ι v) ∧
        Nonempty (M.V ≃ cell C 0) ∧ Nonempty (M.E ≃ cell C 1) ∧ Nonempty (M.F ≃ cell C 2) ∧
        (∀ v, Nonempty (Comb.CombComplex.vtx M v₀ ⟶ Comb.CombComplex.vtx M v)) ∧
        (∃ φ : FundamentalGroup C (ι v₀) →* Comb.CombComplex.pi1 M v₀,
          Function.Surjective φ) ∧
        M.Acyclic := by
  intro G _ X _ _ C _ _ hadm hdim hac
  let Q := eqCWOfAdmissible hadm
  letI : CWComplex C := Smith.CWComplex.reparam (Smith.reorientData hadm)
  haveI := pathConnectedSpace_of_isAcyclic' hac
  have hC : ∀ a b : C, Joined a b := fun a b => PathConnectedSpace.joined a b
  obtain ⟨a, -⟩ := TauCeti.exists_joined_skeletonLT (C := C) (n := 0) (A := P0 C) (by simp)
    (skeletonLT C _).subset_complex ⟨_, hac.1.some_mem⟩
  let v₀ : cell C 0 := (TauCeti.zeroCellEquiv C).symm a
  obtain ⟨φ, hφ⟩ := exists_surj Q hdim hC v₀
  refine ⟨M Q, ιC, v₀, fun g v => ?_, ⟨Equiv.refl _⟩, ⟨Equiv.refl _⟩, ⟨Equiv.refl _⟩,
    fun v => nonempty_hom Q hC v₀ v, ⟨φ, hφ⟩, acyclic_M_inf Q hdim hac⟩
  apply Subtype.ext
  exact (Q.smul_map g 0 v ![] (by simp)).symm

end CDCompact.Bridge
