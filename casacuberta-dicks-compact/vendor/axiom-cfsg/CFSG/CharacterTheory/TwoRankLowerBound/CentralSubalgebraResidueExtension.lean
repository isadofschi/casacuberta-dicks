/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/CentralSubalgebraResidueExtension.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.AlgebraicIntegerResidue
public import CFSG.CharacterTheory.TwoRankLowerBound.CentralCharacterHom
public import CFSG.CharacterTheory.TwoRankLowerBound.CentralCharacterResidueCompleteness
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterBasis
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterExpansion
public import CFSG.CharacterTheory.TwoRankLowerBound.FiniteCharacters
public import CFSG.CharacterTheory.TwoRankLowerBound.LocalizedAlgebraicIntegers
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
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
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RingTheory.Coalgebra.CoassocSimps
public import Mathlib.RingTheory.Ideal.NatInt
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.ENatToNat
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
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.Sheaves.Init
public import Std.Tactic.BVDecide.Normalize.Prop
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

open scoped BigOperators Classical

namespace CFSG.TwoRankLowerBound.Helpers

theorem finite_coordinate_scalar_residue_extension {ring coefficient residue index : Type*}
    [CommRing ring] [CommRing coefficient] [CommRing residue] [Fintype index]
    (coordinate : index → ring →+* coefficient) (scalar : coefficient →+* ring)
    (reduction : coefficient →+* residue)
    (hscalar : ∀ label coefficientValue, coordinate label (scalar coefficientValue) = coefficientValue)
    (hseparates : ∀ left right : ring,
      (∀ label, coordinate label left = coordinate label right) → left = right)
    (subalgebra : Subring ring)
    (hcontains : ∀ coefficientValue, scalar coefficientValue ∈ subalgebra)
    (hom : subalgebra →+* residue) [IsDomain residue]
    (hhomScalar : ∀ coefficientValue,
      hom ⟨scalar coefficientValue, hcontains coefficientValue⟩ = reduction coefficientValue) :
    ∃ label, hom = (reduction.comp (coordinate label)).comp subalgebra.subtype := by
  let scalarMap : coefficient →+* subalgebra := scalar.codRestrict subalgebra hcontains
  let restricted : index → subalgebra →+* coefficient :=
    fun label => (coordinate label).comp subalgebra.subtype
  let : (RingHom.ker hom).IsPrime := RingHom.ker_isPrime hom
  have hseparatesRestricted : ∀ left right : subalgebra,
      (∀ label, restricted label left = restricted label right) → left = right := by
    intro left right hequal
    apply Subtype.ext
    exact hseparates left.val right.val hequal
  have hcontraction : Ideal.comap scalarMap (RingHom.ker hom) = RingHom.ker reduction := by
    ext coefficientValue
    change hom ⟨scalar coefficientValue, hcontains coefficientValue⟩ = 0 ↔
      reduction coefficientValue = 0
    rw [hhomScalar]
  obtain ⟨label, hkernel⟩ := finite_coordinate_prime_over_scalar_kernel restricted scalarMap reduction
    (fun label coefficientValue => hscalar label coefficientValue) hseparatesRestricted
    (RingHom.ker hom) hcontraction
  refine ⟨label, ?_⟩
  apply RingHom.ext
  intro value
  let coefficientValue := coordinate label value.val
  have hmember : value - scalarMap coefficientValue ∈ RingHom.ker
      (reduction.comp (restricted label)) := by
    rw [RingHom.mem_ker, RingHom.comp_apply, map_sub]
    change reduction (coordinate label value.val - coordinate label (scalar coefficientValue)) = 0
    rw [hscalar, sub_self, map_zero]
  rw [← hkernel, RingHom.mem_ker, map_sub] at hmember
  change hom value - hom ⟨scalar coefficientValue, hcontains coefficientValue⟩ = 0 at hmember
  rw [hhomScalar, sub_eq_zero] at hmember
  exact hmember

theorem centralSubalgebraResidue_extension {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G)
    (ideal : Ideal ComplexAlgebraicIntegers) [ideal.IsMaximal]
    (subalgebra : Subring (centralCoefficientSubring (G := G) (localizedComplexIntegerRing ideal)))
    (hcontains : ∀ scalar : localizedComplexIntegerRing ideal,
      centralCoefficientScalarHom (localizedComplexIntegerRing ideal) scalar ∈ subalgebra)
    (hom : subalgebra →+* ComplexAlgebraicIntegers ⧸ ideal)
    (hscalar : ∀ scalar : localizedComplexIntegerRing ideal,
      hom ⟨centralCoefficientScalarHom (localizedComplexIntegerRing ideal) scalar, hcontains scalar⟩ =
        localizedComplexIntegerResidue ideal scalar) :
    ∃ label : basis.index, hom = (centralCharacterResidueHom basis ideal label).comp subalgebra.subtype := by
  let : Field (ComplexAlgebraicIntegers ⧸ ideal) := Ideal.Quotient.field ideal
  exact finite_coordinate_scalar_residue_extension (localCentralCharacterHom basis ideal)
    (centralCoefficientScalarHom _) (localizedComplexIntegerResidue ideal)
    (localCentralCharacterHom_scalar basis ideal) (localCentralCharacterHom_separates basis ideal)
    subalgebra hcontains hom hscalar

end CFSG.TwoRankLowerBound.Helpers
