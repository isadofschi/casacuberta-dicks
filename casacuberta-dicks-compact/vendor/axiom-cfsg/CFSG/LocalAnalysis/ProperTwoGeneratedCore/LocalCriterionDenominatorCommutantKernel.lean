/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ProperTwoGeneratedCore/LocalCriterionDenominatorCommutantKernel.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.Assembly.Defs
public import CFSG.LocalAnalysis.ProperTwoGeneratedCore.LocalCriterionDenominatorCommutant
public import CFSG.LocalAnalysis.ProperTwoGeneratedCore.LocalCriterionDenominatorCommutantConjugation
public import CFSG.LocalAnalysis.ProperTwoGeneratedCore.LocalCriterionDenominatorFieldNormalizer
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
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

variable {K V F : Type*} [Field K] [AddCommGroup V] [Module K V] [Group F]

theorem map_mem_normalizer_zpowers (rho : F →* LinearMap.GeneralLinearGroup K V)
    (g n : F) (hn : n ∈ Subgroup.normalizer (Subgroup.zpowers g : Set F)) :
    rho n ∈ Subgroup.normalizer (Subgroup.zpowers (rho g) :
      Set (LinearMap.GeneralLinearGroup K V)) := by
  apply Subgroup.mem_normalizer_iff_map_conj_eq.mpr
  rw [MonoidHom.map_zpowers]
  have h := Subgroup.mem_normalizer_iff_map_conj_eq.mp hn
  rw [MonoidHom.map_zpowers] at h
  have hmap := congrArg (Subgroup.map rho) h
  simp only [MonoidHom.map_zpowers] at hmap
  change Subgroup.zpowers (rho (n * g * n⁻¹)) = Subgroup.zpowers (rho g) at hmap
  change Subgroup.zpowers (rho n * rho g * (rho n)⁻¹) = Subgroup.zpowers (rho g)
  simpa only [map_mul, map_inv] using hmap

@[expose] def cyclicNormalizerCommutantAction
    (rho : F →* LinearMap.GeneralLinearGroup K V) (g : F) :
    Subgroup.normalizer (Subgroup.zpowers g : Set F) →*
      (rationalCommutant (rho g : Module.End K V) ≃ₐ[K]
        rationalCommutant (rho g : Module.End K V)) :=
  invariantSubalgebraAction
    (endomorphismConjugation.comp (rho.comp
      (Subgroup.normalizer (Subgroup.zpowers g : Set F)).subtype))
    (rationalCommutant (rho g : Module.End K V))
    (fun n S hS => normalizer_preserves_rationalCommutant (rho g)
      ⟨rho n.val, map_mem_normalizer_zpowers rho g n.val n.property⟩ S hS)

theorem cyclicNormalizerCommutantAction_mem_ker_iff
    (rho : F →* LinearMap.GeneralLinearGroup K V) (hrho : Function.Injective rho)
    (g : F) (hfield : IsField (rationalCommutant (rho g : Module.End K V)))
    (n : Subgroup.normalizer (Subgroup.zpowers g : Set F)) :
    n ∈ (cyclicNormalizerCommutantAction rho g).ker ↔
      n.val ∈ Subgroup.centralizer ({g} : Set F) := by
  change cyclicNormalizerCommutantAction rho g n = 1 ↔ _
  constructor
  · intro hn
    have hgg : (rho g : Module.End K V) ∈ rationalCommutant (rho g : Module.End K V) :=
      (mem_rationalCommutant_iff _ _).mpr rfl
    have hfix := congrArg (fun e : rationalCommutant (rho g : Module.End K V) ≃ₐ[K]
        rationalCommutant (rho g : Module.End K V) =>
          (e ⟨rho g, hgg⟩ : Module.End K V)) hn
    have h := (endomorphismConjugation_eq_self_iff (rho n.val)
      (rho g : Module.End K V)).mp hfix
    apply CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr
    apply hrho
    rw [map_mul, map_mul]
    apply Units.ext
    exact h
  · intro hn
    apply AlgEquiv.ext
    intro S
    apply Subtype.ext
    change endomorphismConjugation (rho n.val) S.val = S.val
    have hcomm := congrArg (fun x : F => (rho x : Module.End K V))
      (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hn)
    have hnS : (rho n.val : Module.End K V) ∈ rationalCommutant (rho g : Module.End K V) :=
      (mem_rationalCommutant_iff _ _).mpr (by
        simpa only [map_mul, Units.val_mul] using hcomm.symm)
    apply (endomorphismConjugation_eq_self_iff (rho n.val) S.val).mpr
    exact congrArg Subtype.val
      (hfield.mul_comm (⟨rho n.val, hnS⟩ : rationalCommutant (rho g : Module.End K V))
        S)

theorem cyclicNormalizerCommutantAction_ker_eq
    (rho : F →* LinearMap.GeneralLinearGroup K V) (hrho : Function.Injective rho)
    (g : F) (hfield : IsField (rationalCommutant (rho g : Module.End K V))) :
    (cyclicNormalizerCommutantAction rho g).ker =
      (Subgroup.centralizer ({g} : Set F)).subgroupOf
        (Subgroup.normalizer (Subgroup.zpowers g : Set F)) := by
  ext n
  exact cyclicNormalizerCommutantAction_mem_ker_iff rho hrho g hfield n

theorem cyclic_normalizer_centralizer_index_dvd_four
    [Finite K] [FiniteDimensional K V] [Nontrivial V]
    (rho : F →* LinearMap.GeneralLinearGroup K V) (hrho : Function.Injective rho)
    (g : F)
    (hirr : ∀ U : Submodule K V,
      (∀ v ∈ U, (rho g : Module.End K V) v ∈ U) → U = ⊥ ∨ U = ⊤)
    (hdim : Module.finrank K V = 4) :
    (Subgroup.centralizer ({g} : Set F)).relIndex
      (Subgroup.normalizer (Subgroup.zpowers g : Set F)) ∣ 4 := by
  rw [Subgroup.relIndex, ← cyclicNormalizerCommutantAction_ker_eq rho hrho g
    (rationalCommutant_isField (rho g : Module.End K V) hirr)]
  exact rationalCommutant_normalizer_kernel_index_dvd_four
    (rho.comp (Subgroup.normalizer (Subgroup.zpowers g : Set F)).subtype)
    (rho g : Module.End K V) hirr hdim
    (fun n S hS => normalizer_preserves_rationalCommutant (rho g)
      ⟨rho n.val, map_mem_normalizer_zpowers rho g n.val n.property⟩ S hS)

end CFSG.ProperTwoGeneratedCore.LocalCriterionDenominator
