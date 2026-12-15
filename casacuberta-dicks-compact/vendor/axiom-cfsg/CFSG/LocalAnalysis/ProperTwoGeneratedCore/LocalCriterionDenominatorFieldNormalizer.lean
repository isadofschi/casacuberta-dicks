/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ProperTwoGeneratedCore/LocalCriterionDenominatorFieldNormalizer.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.LocalAnalysis.ProperTwoGeneratedCore.LocalCriterionDenominatorCommutant
public import CFSG.LocalAnalysis.ProperTwoGeneratedCore.LocalCriterionDenominatorFieldDegree
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Faithful
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.CentralizerCondition
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.SeriesPiGroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Coinduced
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Intertwining
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.TypeStar

public noncomputable section

namespace CFSG.ProperTwoGeneratedCore.LocalCriterionDenominator

section AlgebraAction

variable {K A F : Type*} [CommSemiring K] [Semiring A] [Algebra K A] [Group F]

@[expose] def invariantSubalgebraAction (rho : F →* (A ≃ₐ[K] A))
    (S : Subalgebra K A) (hS : ∀ g : F, ∀ x ∈ S, rho g x ∈ S) :
    F →* (S ≃ₐ[K] S) where
  toFun g :=
    { toFun x := ⟨rho g x, hS g x x.property⟩
      invFun x := ⟨rho g⁻¹ x, hS g⁻¹ x x.property⟩
      left_inv x := by
        apply Subtype.ext
        change rho g⁻¹ (rho g x.val) = x.val
        rw [← AlgEquiv.mul_apply, ← map_mul, inv_mul_cancel, map_one]
        rfl
      right_inv x := by
        apply Subtype.ext
        change rho g (rho g⁻¹ x.val) = x.val
        rw [← AlgEquiv.mul_apply, ← map_mul, mul_inv_cancel, map_one]
        rfl
      map_mul' x y := Subtype.ext (map_mul (rho g) x.val y.val)
      map_add' x y := Subtype.ext (map_add (rho g) x.val y.val)
      commutes' r := Subtype.ext ((rho g).commutes r) }
  map_one' := by
    apply AlgEquiv.ext
    intro x
    apply Subtype.ext
    change rho 1 x.val = x.val
    rw [map_one]
    rfl
  map_mul' g h := by
    apply AlgEquiv.ext
    intro x
    apply Subtype.ext
    change rho (g * h) x.val = rho g (rho h x.val)
    rw [map_mul, AlgEquiv.mul_apply]

theorem invariantSubalgebraAction_mem_ker (rho : F →* (A ≃ₐ[K] A))
    (S : Subalgebra K A) (hS : ∀ g : F, ∀ x ∈ S, rho g x ∈ S) (g : F) :
    g ∈ (invariantSubalgebraAction rho S hS).ker ↔
      ∀ x ∈ S, rho g x = x := by
  change invariantSubalgebraAction rho S hS g = 1 ↔ _
  constructor
  · intro hg x hx
    have h := congrArg (fun e : S ≃ₐ[K] S => (e ⟨x, hx⟩ : A)) hg
    exact h
  · intro hg
    apply AlgEquiv.ext
    intro x
    apply Subtype.ext
    exact hg x.val x.property

theorem invariantSubalgebraAction_ker_index_dvd (rho : F →* (A ≃ₐ[K] A))
    (S : Subalgebra K A) (hS : ∀ g : F, ∀ x ∈ S, rho g x ∈ S) :
    (invariantSubalgebraAction rho S hS).ker.index ∣ Nat.card (S ≃ₐ[K] S) := by
  rw [Subgroup.index_ker]
  exact Subgroup.card_subgroup_dvd_card _

end AlgebraAction

section EndomorphismAction

variable {K V : Type*} [Field K] [AddCommGroup V] [Module K V]

@[expose] def endomorphismConjugation :
    LinearMap.GeneralLinearGroup K V →* (Module.End K V ≃ₐ[K] Module.End K V) where
  toFun g := g.toLinearEquiv.conjAlgEquiv K
  map_one' := by
    ext S v
    simp only [LinearEquiv.conjAlgEquiv_apply_apply]
    rfl
  map_mul' g h := by
    ext S v
    simp only [AlgEquiv.mul_apply, LinearEquiv.conjAlgEquiv_apply_apply]
    rfl

theorem rationalCommutant_normalizer_kernel_index_dvd_four
    [Finite K] [FiniteDimensional K V] [Nontrivial V]
    {F : Type*} [Group F] (rho : F →* LinearMap.GeneralLinearGroup K V)
    (T : Module.End K V)
    (hirr : ∀ U : Submodule K V, (∀ v ∈ U, T v ∈ U) → U = ⊥ ∨ U = ⊤)
    (hdim : Module.finrank K V = 4)
    (hS : ∀ g : F, ∀ S ∈ rationalCommutant T,
      endomorphismConjugation (rho g) S ∈ rationalCommutant T) :
    (invariantSubalgebraAction (endomorphismConjugation.comp rho)
      (rationalCommutant T) hS).ker.index ∣ 4 :=
  (invariantSubalgebraAction_ker_index_dvd
    (endomorphismConjugation.comp rho) (rationalCommutant T) hS).trans
      (rationalCommutant_card_aut_dvd_four T hirr hdim)

end EndomorphismAction

end CFSG.ProperTwoGeneratedCore.LocalCriterionDenominator
