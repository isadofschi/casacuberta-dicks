/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ProperTwoGeneratedCore/LocalCriterionDenominatorCommutant.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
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

variable {K V : Type*} [Field K] [AddCommGroup V] [Module K V]

@[expose] def rationalCommutant (T : Module.End K V) : Subalgebra K (Module.End K V) :=
  Subalgebra.centralizer K ({T} : Set (Module.End K V))

theorem mem_rationalCommutant_iff (T S : Module.End K V) :
    S ∈ rationalCommutant T ↔ T * S = S * T := by
  simp only [rationalCommutant, Subalgebra.mem_centralizer_iff, Set.mem_singleton_iff,
    forall_eq]

theorem irreducible_commuting_map_injective (T S : Module.End K V)
    (hirr : ∀ U : Submodule K V, (∀ v ∈ U, T v ∈ U) → U = ⊥ ∨ U = ⊤)
    (hS : S ∈ rationalCommutant T) (hSne : S ≠ 0) :
    Function.Injective S := by
  have hcomm : T * S = S * T := (mem_rationalCommutant_iff T S).mp hS
  have hkerinv : ∀ v ∈ S.ker, T v ∈ S.ker := by
    intro v hv
    rw [LinearMap.mem_ker] at hv ⊢
    have h := congrArg (fun f : Module.End K V => f v) hcomm
    simpa only [Module.End.mul_apply, hv, map_zero] using h.symm
  apply LinearMap.ker_eq_bot.mp
  rcases hirr S.ker hkerinv with hbot | htop
  · exact hbot
  · exact False.elim (hSne (LinearMap.ker_eq_top.mp htop))

theorem rationalCommutant_evaluation_injective (T : Module.End K V)
    (hirr : ∀ U : Submodule K V, (∀ v ∈ U, T v ∈ U) → U = ⊥ ∨ U = ⊤)
    (v : V) (hv : v ≠ 0) :
    Function.Injective (fun S : rationalCommutant T => (S : Module.End K V) v) := by
  intro S R heq
  apply Subtype.ext
  by_contra hne
  have hSR : (S : Module.End K V) - R ≠ 0 := sub_ne_zero.mpr hne
  have hinj := irreducible_commuting_map_injective T (S - R)
    hirr ((rationalCommutant T).sub_mem S.property R.property) hSR
  have hz : ((S : Module.End K V) - R) v =
      ((S : Module.End K V) - R) 0 := by simp only [LinearMap.sub_apply, heq, sub_self, map_zero]
  exact hv (hinj hz)

theorem rationalCommutant_isField [Finite K] [FiniteDimensional K V] [Nontrivial V]
    (T : Module.End K V)
    (hirr : ∀ U : Submodule K V, (∀ v ∈ U, T v ∈ U) → U = ⊥ ∨ U = ⊤) :
    IsField (rationalCommutant T) := by
  classical
  let : Finite V := Module.finite_of_finite K
  obtain ⟨v, hv⟩ := exists_ne (0 : V)
  let : Finite (rationalCommutant T) := Finite.of_injective
    (fun S : rationalCommutant T => (S : Module.End K V) v)
    (rationalCommutant_evaluation_injective T hirr v hv)
  let : Nontrivial (rationalCommutant T) :=
    nontrivial_of_ne (0 : rationalCommutant T) 1
      (fun h => zero_ne_one (congrArg Subtype.val h))
  let : NoZeroDivisors (rationalCommutant T) :=
    { eq_zero_or_eq_zero_of_mul_eq_zero := by
        intro S R hSR
        by_cases hS : S = 0
        · exact Or.inl hS
        · right
          apply Subtype.ext
          apply LinearMap.ext
          intro w
          have hSne : (S : Module.End K V) ≠ 0 := fun h => hS (Subtype.ext h)
          have hinj := irreducible_commuting_map_injective T S hirr S.property hSne
          apply hinj
          have h := congrArg (fun Q : rationalCommutant T => (Q : Module.End K V) w) hSR
          simpa only [Subalgebra.coe_mul, Module.End.mul_apply, ZeroMemClass.coe_zero,
            LinearMap.zero_apply, map_zero] using h }
  let : IsDomain (rationalCommutant T) := NoZeroDivisors.to_isDomain _
  exact Finite.isDomain_to_isField _

theorem rationalCommutant_finrank_le [FiniteDimensional K V]
    (T : Module.End K V)
    (hirr : ∀ U : Submodule K V, (∀ v ∈ U, T v ∈ U) → U = ⊥ ∨ U = ⊤)
    (v : V) (hv : v ≠ 0) :
    Module.finrank K (rationalCommutant T) ≤ Module.finrank K V := by
  let ev : rationalCommutant T →ₗ[K] V :=
    { toFun S := (S : Module.End K V) v
      map_add' S R := rfl
      map_smul' a S := rfl }
  exact LinearMap.finrank_le_finrank_of_injective (f := ev)
    (rationalCommutant_evaluation_injective T hirr v hv : Function.Injective ev)

end CFSG.ProperTwoGeneratedCore.LocalCriterionDenominator
