/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.CombComplex.Model.Model
import CDCompact.Shared.AlgebraicTopology.CombComplex.Bridge
import TauCeti.AlgebraicTopology.FundamentalGroup.Homeomorph

/-!
# The topological bridge `combModel`

For a finite admissible `2`-dimensional acyclic `G`-CW complex `C`:
* reorient the characteristic maps equivariantly (`Smith.CWComplex.reparam`, `Smith.smul_psi`);
* build the combinatorial model `Model.M` (vertices, edges and `2`-cells are the cells of `C`;
  the attaching walks are `Ψ₁` of the attaching loops, chosen equivariantly);
* `Model.φZ : π₁(C) → π₁(M)` is onto.

This is the topological bridge between CW complexes and combinatorial ones.
-/

open Set Topology Topology.RelCWComplex CategoryTheory

noncomputable section

namespace CDCompact.Bridge

open Graph Model

variable {X : Type} [TopologicalSpace X] [T2Space X]

/-- The point of a `0`-cell, in `C`. -/
def ιC {C : Set X} [CWComplex C] (v : cell C 0) : C :=
  ⟨(TauCeti.zeroCellPoint C v : X), (skeletonLT C _).subset_complex (TauCeti.zeroCellPoint C v).2⟩

/-- **The surjection on fundamental groups**, for an equivariant CW structure. -/
theorem exists_surj {G : Type} [Group G] {C : Set X} [CWComplex C] [MulAction G C]
    (Q : EqCW G C) (hdim : DimLE C 2) (hC : ∀ a b : C, Joined a b) (v₀ : cell C 0) :
    ∃ φ : FundamentalGroup C (ιC v₀) →* Comb.CombComplex.pi1 (M Q) v₀, Function.Surjective φ := by
  have hZ : (TwoCells.Z C : Set X) = C :=
    TauCeti.skeletonLT_eq_complex_of_isEmpty_cell (C := C) 3 fun m hm => hdim m (by omega)
  let e : C ≃ₜ TwoCells.Z C := Homeomorph.setCongr hZ.symm
  have he : e (ιC v₀) = z₀ Q v₀ := rfl
  refine ⟨(φZ Q v₀ hC).comp (FundamentalGroup.homeomorphMulEquivOfEq e he).toMonoidHom,
    (φZ_surjective Q v₀ hC).comp
      (FundamentalGroup.homeomorphMulEquivOfEq e he).surjective⟩

/-- The equivariant structure of an admissible action, for the reoriented CW structure. -/
def eqCWOfAdmissible {G : Type} [Group G] {C : Set X} [CWComplex C] [MulAction G C]
    (hadm : IsAdmissibleAction G C) :
    @EqCW X _ _ G _ C (Smith.CWComplex.reparam (Smith.reorientData hadm)) _ :=
  @EqCW.mk X _ _ G _ C (Smith.CWComplex.reparam (Smith.reorientData hadm)) _
    (fun n => Smith.cellAction hadm n) hadm.continuous_smul
    (fun g n e y hy => Smith.smul_psi hadm g e hy)

/-- **The topological bridge**: a finite admissible 2-dimensional acyclic `G`-CW
complex `X` has a combinatorial model `M` with an equivariant vertex map, the same numbers of
cells, connected graph, and a **surjection** `π₁(X) → π₁(M)` (an isomorphism is not needed:
perfectness and nontrivial representations pass along surjections). The form for complexes of
any cardinality is `combModelGen` (`Model/ModelH2.lean`). -/
theorem combModel :
    ∀ (G : Type) [Group G] [Finite G] (X : Type) [TopologicalSpace X] [T2Space X] (C : Set X)
      [CWComplex C] [RelCWComplex.Finite C] [MulAction G C],
      IsAdmissibleAction G C → DimLE C 2 → IsAcyclic C →
      ∃ (M : Comb.CombComplex G) (_ : Finite M.V) (_ : Finite M.E) (_ : Finite M.F)
        (ι : M.V → C) (v₀ : M.V),
        (∀ (g : G) v, ι (g • v) = g • ι v) ∧
        Nat.card M.V = Nat.card (cell C 0) ∧ Nat.card M.E = Nat.card (cell C 1) ∧
        Nat.card M.F = Nat.card (cell C 2) ∧
        (∀ v, Nonempty (Comb.CombComplex.vtx M v₀ ⟶ Comb.CombComplex.vtx M v)) ∧
        ∃ φ : FundamentalGroup C (ι v₀) →* Comb.CombComplex.pi1 M v₀,
          Function.Surjective φ := by
  intro G _ _ X _ _ C _ _ _ hadm hdim hac
  have hf : ∀ n, Finite (cell C n) := fun n => RelCWComplex.FiniteType.finite_cell n
  let Q := eqCWOfAdmissible hadm
  letI : CWComplex C := Smith.CWComplex.reparam (Smith.reorientData hadm)
  have : Nonempty (TopCat.of C) := ⟨⟨_, hac.1.some_mem⟩⟩
  have h0 : Limits.IsZero ((TauCeti.reducedSingularHomologyFunctor (ModuleCat.of ℤ ℤ) 0).obj
      (TopCat.of C)) := by
    have := hac.2 0
    exact ModuleCat.isZero_of_subsingleton _
  have hpc : PathConnectedSpace (TopCat.of C) :=
    TauCeti.pathConnectedSpace_of_isZero_reducedSingularHomologyFunctor_zero h0
  have hC : ∀ a b : C, Joined a b := fun a b => PathConnectedSpace.joined (X := TopCat.of C) a b
  obtain ⟨a, -⟩ := TauCeti.exists_joined_skeletonLT (C := C) (n := 0) (A := P0 C) (by simp)
    (skeletonLT C _).subset_complex ⟨_, hac.1.some_mem⟩
  let v₀ : cell C 0 := (TauCeti.zeroCellEquiv C).symm a
  obtain ⟨φ, hφ⟩ := exists_surj Q hdim hC v₀
  refine ⟨M Q, hf 0, hf 1, hf 2, ιC, v₀, fun g v => ?_, rfl, rfl, rfl,
    fun v => nonempty_hom Q hC v₀ v, φ, hφ⟩
  apply Subtype.ext
  exact (Q.smul_map g 0 v ![] (by simp)).symm

end CDCompact.Bridge

end
