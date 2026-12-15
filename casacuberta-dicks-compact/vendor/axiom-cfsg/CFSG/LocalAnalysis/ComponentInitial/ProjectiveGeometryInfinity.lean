/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ComponentInitial/ProjectiveGeometryInfinity.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBGeneralLinearNative
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBHigherLinearAction
public import CFSG.LocalAnalysis.ComponentInitial.LinearFlagElation
public import CFSG.LocalAnalysis.ComponentInitial.LinearHigherAutomorphismTransport
public import CFSG.LocalAnalysis.ComponentInitial.ProjectiveGeometryAffine
public import CFSG.LocalAnalysis.ComponentInitial.ProjectiveGeometryLattice
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import Mathlib
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Length
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection

public section

namespace CFSG.LocalAnalysis.ComponentInitial

namespace ProjectiveGeometry

open Module LinearFlag

variable {K : Type*} [Field K] {n d : ℕ}

theorem coordImage_symm_coordImage (σ : K ≃+* K) (W : Submodule K (Fin n → K)) :
    coordImage σ.symm (coordImage σ W) = W := by
  ext v
  simp [mem_coordImage]

theorem coordImage_coordImage_symm (σ : K ≃+* K) (W : Submodule K (Fin n → K)) :
    coordImage σ (coordImage σ.symm W) = W := by
  ext v
  simp [mem_coordImage]

@[expose] noncomputable def coordImageOrderIso (σ : K ≃+* K) :
    Submodule K (Fin n → K) ≃o Submodule K (Fin n → K) where
  toFun := coordImage σ
  invFun := coordImage σ.symm
  left_inv := coordImage_symm_coordImage σ
  right_inv := coordImage_coordImage_symm σ
  map_rel_iff' {W W'} := by
    change coordImage σ W ≤ coordImage σ W' ↔ W ≤ W'
    constructor
    · intro h w hw
      have := h (coord_mem_coordImage hw)
      rw [mem_coordImage] at this
      simpa using this
    · intro h v hv
      rw [mem_coordImage] at hv ⊢
      exact h hv

theorem coordImageOrderIso_apply (σ : K ≃+* K) (W : Submodule K (Fin n → K)) :
    coordImageOrderIso σ W = coordImage σ W :=
  rfl

theorem coordImage_span_singleton (σ : K ≃+* K) (v : Fin n → K) :
    coordImage σ (K ∙ v) = K ∙ fun i => σ (v i) := by
  ext w
  rw [mem_coordImage, Submodule.mem_span_singleton, Submodule.mem_span_singleton]
  constructor
  · rintro ⟨c, hc⟩
    refine ⟨σ c, funext fun i => ?_⟩
    have h := congrFun hc i
    simp only [Pi.smul_apply, smul_eq_mul] at h ⊢
    rw [← map_mul, h, RingEquiv.apply_symm_apply]
  · rintro ⟨c, rfl⟩
    refine ⟨σ.symm c, funext fun i => ?_⟩
    simp

theorem coord_extend (σ : K ≃+* K) (x : Fin d → K) (c : K) :
    (fun i => σ (extend x c i)) = extend (fun i => σ (x i)) (σ c) :=
  extend_ext (fun i => by simp) (by simp)

theorem infinity_extension (σ : K ≃+* K)
    (Ψ : Submodule K (Fin (d + 1) → K) ≃o Submodule K (Fin (d + 1) → K))
    (hΨa : ∀ x : Fin d → K, Ψ (affinePoint x) = affinePoint fun i => σ (x i))
    (hΨH : Ψ (infinityHyperplane d K) = infinityHyperplane d K) :
    ∀ W : Submodule K (Fin (d + 1) → K), Ψ W = coordImage σ W := by
  have hpt : ∀ L : Submodule K (Fin (d + 1) → K), finrank K L = 1 →
      Ψ L = coordImageOrderIso σ L := by
    intro L hL
    rw [coordImageOrderIso_apply]
    rcases point_cases hL with ⟨x, rfl⟩ | ⟨u, -, rfl⟩
    · rw [hΨa, affinePoint, affinePoint, coordImage_span_singleton, coord_extend, map_one]
    · have h1 : infinityPoint u = (affinePoint 0 ⊔ affinePoint u) ⊓ infinityHyperplane d K := by
        rw [affinePoint_sup, sub_zero, projLine_inf]
      have h2 : (fun i => σ ((0 : Fin d → K) i)) = 0 := funext fun i => by simp
      have hΨu : Ψ (infinityPoint u) = infinityPoint fun i => σ (u i) := by
        rw [h1, Ψ.map_inf, Ψ.map_sup, hΨa, hΨa, hΨH, h2, affinePoint_sup, sub_zero, projLine_inf]
      rw [hΨu, infinityPoint, infinityPoint, coordImage_span_singleton, coord_extend, map_zero]
  intro W
  rw [orderIso_eq_of_forall_point Ψ (coordImageOrderIso σ) hpt]
  rfl

end ProjectiveGeometry

end CFSG.LocalAnalysis.ComponentInitial
