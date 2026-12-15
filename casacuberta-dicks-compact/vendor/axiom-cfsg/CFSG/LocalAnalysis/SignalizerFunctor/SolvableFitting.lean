/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/SignalizerFunctor/SolvableFitting.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `derivedSeries*` → `Subgroup.derivedSeries*` (Mathlib rename).

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.SignalizerFunctor.FittingCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import Mathlib
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Faithful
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
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.NormNum.Irrational
public import Mathlib.Tactic.NormNum.IsCoprime
public import Mathlib.Tactic.NormNum.IsSquare
public import Mathlib.Tactic.NormNum.LegendreSymbol
public import Mathlib.Tactic.NormNum.ModEq
public import Mathlib.Tactic.NormNum.NatFib
public import Mathlib.Tactic.NormNum.NatLog
public import Mathlib.Tactic.NormNum.NatSqrt
public import Mathlib.Tactic.NormNum.Ordinal
public import Mathlib.Tactic.NormNum.Parity
public import Mathlib.Tactic.NormNum.Prime
public import Mathlib.Tactic.NormNum.RealSqrt
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.Sheaves.Init
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

universe groupUniverse

namespace CFSG.SignalizerFunctor.Helpers

variable {GroupType : Type groupUniverse} [Group GroupType]

theorem nilpotent_subgroup_of_commutator_le_center (target : Subgroup GroupType)
    (central : ⁅target, target⁆ ≤ Subgroup.center GroupType) : Group.IsNilpotent target := by
  apply Group.IsNilpotent.mk
  refine ⟨2, top_unique ?_⟩
  intro element _
  apply Subgroup.mem_upperCentralSeries_succ_iff.mpr
  intro other
  rw [Subgroup.upperCentralSeries_one]
  apply Subgroup.mem_center_iff.mpr
  intro third
  apply Subtype.ext
  exact Subgroup.mem_center_iff.mp
    (central (Subgroup.commutator_mem_commutator element.property other.property)) third.val

theorem fitting_centralizer_characteristic :
    (Subgroup.centralizer (fittingSubgroup (GroupType := GroupType) : Set GroupType)).Characteristic := by
  let := fitting_subgroup_characteristic (GroupType := GroupType)
  infer_instance

theorem solvable_fitting_centralizer_le [Group.IsSolvable GroupType] :
    Subgroup.centralizer (fittingSubgroup (GroupType := GroupType) : Set GroupType) ≤ fittingSubgroup := by
  let centralizer := Subgroup.centralizer (fittingSubgroup (GroupType := GroupType) : Set GroupType)
  let _characteristic : centralizer.Characteristic := fitting_centralizer_characteristic
  have step : ∀ index : ℕ, Subgroup.derivedSeries centralizer (index + 1) ≤ Subgroup.center centralizer →
      Subgroup.derivedSeries centralizer index ≤ Subgroup.center centralizer := by
    intro index next_central
    let internal := Subgroup.derivedSeries centralizer index
    have nilpotent : Group.IsNilpotent internal := by
      apply nilpotent_subgroup_of_commutator_le_center
      exact (Subgroup.derivedSeries_succ centralizer index).symm.le.trans next_central
    let _internalCharacteristic : internal.Characteristic := inferInstance
    let embedded := internal.map centralizer.subtype
    let _embeddedCharacteristic : embedded.Characteristic := inferInstance
    have embedded_le : embedded ≤ fittingSubgroup := fitting_subgroup_contains embedded inferInstance
      (by let := nilpotent; exact Group.nilpotent_of_mulEquiv
            (internal.equivMapOfInjective centralizer.subtype centralizer.subtype_injective))
    intro element member
    apply Subgroup.mem_center_iff.mpr
    intro other
    apply Subtype.ext
    exact (Subgroup.mem_centralizer_iff.mp other.property element.val
      (embedded_le (Subgroup.mem_map_of_mem centralizer.subtype member))).symm
  have descend : ∀ distance index : ℕ,
      Subgroup.derivedSeries centralizer (index + distance) ≤ Subgroup.center centralizer →
      Subgroup.derivedSeries centralizer index ≤ Subgroup.center centralizer := by
    intro distance
    induction distance with
    | zero =>
      intro index central
      exact central
    | succ distance induction_hypothesis =>
      intro index central
      apply step index
      apply induction_hypothesis (index + 1)
      simpa only [Nat.add_assoc, Nat.add_comm distance 1] using central
  obtain ⟨depth, trivial⟩ := Group.IsSolvable.solvable (G := centralizer)
  have whole_central : (⊤ : Subgroup centralizer) ≤ Subgroup.center centralizer := by
    rw [← Subgroup.derivedSeries_zero centralizer]
    apply descend depth 0
    rw [zero_add, trivial]
    exact bot_le
  have commutative : IsMulCommutative centralizer := by
    apply (commutator_eq_bot_iff centralizer).mp
    exact (commutator_eq_bot_iff_center_eq_top centralizer).mpr (top_unique whole_central)
  let := commutative
  let _commGroup : CommGroup centralizer := { centralizer.toGroup with mul_comm := mul_comm' }
  exact fitting_subgroup_contains centralizer inferInstance inferInstance

end CFSG.SignalizerFunctor.Helpers
