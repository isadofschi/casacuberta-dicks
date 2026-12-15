/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/CentralCharacterHom.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.AlgebraicIntegerResidue
public import CFSG.CharacterTheory.TwoRankLowerBound.CentralIdempotentSpectral
public import CFSG.CharacterTheory.TwoRankLowerBound.CentralScalarIntegrality
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterBasis
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterExpansion
public import CFSG.CharacterTheory.TwoRankLowerBound.CoefficientBlocks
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

@[expose] noncomputable def centralCoefficientSubring {G : Type*} [Group G] (ring : Subring ℂ) :
    Subring (MonoidAlgebra ℂ G) :=
  groupAlgebraCoefficientSubring ring ⊓ Subring.center (MonoidAlgebra ℂ G)

noncomputable instance centralCoefficientSubring_commRing {G : Type*} [Group G] (ring : Subring ℂ) :
    CommRing (centralCoefficientSubring (G := G) ring) :=
  { (inferInstance : Ring (centralCoefficientSubring (G := G) ring)) with
    mul_comm := by
      intro left right
      apply Subtype.ext
      change left.val * right.val = right.val * left.val
      exact (Subring.mem_center_iff.mp left.property.2 right.val).symm }

theorem centralCoefficientSubring_coefficients {G : Type*} [Group G] (ring : Subring ℂ)
    (value : centralCoefficientSubring (G := G) ring) :
    ∀ element, value.val.coeff element ∈ ring := value.property.1

theorem centralCoefficientSubring_commutes {G : Type*} [Group G] (ring : Subring ℂ)
    (value : centralCoefficientSubring (G := G) ring) :
    ∀ other : MonoidAlgebra ℂ G, Commute value.val other := by
  intro other
  exact (Subring.mem_center_iff.mp value.property.2 other).symm

@[expose] noncomputable def centralComplexCharacterHom {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) (ring : Subring ℂ) (label : basis.index) :
    centralCoefficientSubring (G := G) ring →+* ℂ where
  toFun value := centralCharacterScalar basis value.val label
  map_one' := by
    apply irreducible_scalar_identity_injective (basis.representation label) (basis.irreducible label)
    dsimp only
    rw [← centralCharacterScalar_action basis _
      (centralCoefficientSubring_commutes ring 1), Subring.coe_one, map_one, one_smul]
  map_mul' left right := by
    apply irreducible_scalar_identity_injective (basis.representation label) (basis.irreducible label)
    dsimp only
    rw [← centralCharacterScalar_action basis _
      (centralCoefficientSubring_commutes ring (left * right)), Subring.coe_mul, map_mul,
      centralCharacterScalar_action basis _ (centralCoefficientSubring_commutes ring left),
      centralCharacterScalar_action basis _ (centralCoefficientSubring_commutes ring right),
      smul_mul_smul_comm, one_mul]
  map_zero' := by
    apply irreducible_scalar_identity_injective (basis.representation label) (basis.irreducible label)
    dsimp only
    rw [← centralCharacterScalar_action basis _
      (centralCoefficientSubring_commutes ring 0), Subring.coe_zero, map_zero, zero_smul]
  map_add' left right := by
    apply irreducible_scalar_identity_injective (basis.representation label) (basis.irreducible label)
    dsimp only
    rw [← centralCharacterScalar_action basis _
      (centralCoefficientSubring_commutes ring (left + right)), Subring.coe_add, map_add,
      centralCharacterScalar_action basis _ (centralCoefficientSubring_commutes ring left),
      centralCharacterScalar_action basis _ (centralCoefficientSubring_commutes ring right), add_smul]

@[expose] noncomputable def centralCoefficientScalarHom {G : Type*} [Group G] (ring : Subring ℂ) :
    ring →+* centralCoefficientSubring (G := G) ring where
  toFun scalar := ⟨algebraMap ℂ (MonoidAlgebra ℂ G) scalar.val, by
    constructor
    · change ∀ element, (MonoidAlgebra.single (1 : G) scalar.val).coeff element ∈ ring
      intro element
      simp only [MonoidAlgebra.coeff_single, Finsupp.single_apply]
      split_ifs
      · exact scalar.property
      · exact ring.zero_mem
    · apply Subring.mem_center_iff.mpr
      intro other
      exact (Algebra.commutes scalar.val other).symm⟩
  map_one' := Subtype.ext (map_one _)
  map_mul' left right := Subtype.ext (map_mul _ left.val right.val)
  map_zero' := Subtype.ext (map_zero _)
  map_add' left right := Subtype.ext (map_add _ left.val right.val)

theorem centralComplexCharacterHom_scalar {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) (ring : Subring ℂ) (label : basis.index)
    (scalar : ring) :
    centralComplexCharacterHom basis ring label (centralCoefficientScalarHom ring scalar) =
      scalar.val := by
  apply irreducible_scalar_identity_injective (basis.representation label) (basis.irreducible label)
  change centralCharacterScalar basis _ label • 1 = _
  rw [← centralCharacterScalar_action basis _
    (centralCoefficientSubring_commutes ring (centralCoefficientScalarHom ring scalar))]
  change (basis.representation label).representation.asAlgebraHom
    (algebraMap ℂ (MonoidAlgebra ℂ G) scalar.val) = scalar.val • 1
  rw [AlgHom.commutes, Algebra.algebraMap_eq_smul_one]

@[expose] noncomputable def localCentralCharacterHom {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G)
    (ideal : Ideal ComplexAlgebraicIntegers) [ideal.IsPrime] (label : basis.index) :
    centralCoefficientSubring (G := G) (localizedComplexIntegerRing ideal) →+*
      localizedComplexIntegerRing ideal :=
  (centralComplexCharacterHom basis (localizedComplexIntegerRing ideal) label).codRestrict _
    fun value => centralCharacterScalar_mem_localizedComplexIntegerRing basis ideal
      value.val value.property.1 (centralCoefficientSubring_commutes _ value) label

theorem localCentralCharacterHom_coe {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G)
    (ideal : Ideal ComplexAlgebraicIntegers) [ideal.IsPrime] (label : basis.index)
    (value : centralCoefficientSubring (G := G) (localizedComplexIntegerRing ideal)) :
    (localCentralCharacterHom basis ideal label value : ℂ) =
      centralCharacterScalar basis value.val label := rfl

theorem localCentralCharacterHom_scalar {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G)
    (ideal : Ideal ComplexAlgebraicIntegers) [ideal.IsPrime] (label : basis.index)
    (scalar : localizedComplexIntegerRing ideal) :
    localCentralCharacterHom basis ideal label
      (centralCoefficientScalarHom (localizedComplexIntegerRing ideal) scalar) = scalar := by
  apply Subtype.ext
  exact centralComplexCharacterHom_scalar basis _ label scalar

@[expose] noncomputable def centralCharacterResidueHom {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G)
    (ideal : Ideal ComplexAlgebraicIntegers) [ideal.IsMaximal] (label : basis.index) :
    centralCoefficientSubring (G := G) (localizedComplexIntegerRing ideal) →+*
      ComplexAlgebraicIntegers ⧸ ideal :=
  (localizedComplexIntegerResidue ideal).comp (localCentralCharacterHom basis ideal label)

theorem centralCharacterResidueHom_scalar {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G)
    (ideal : Ideal ComplexAlgebraicIntegers) [ideal.IsMaximal] (label : basis.index)
    (scalar : localizedComplexIntegerRing ideal) :
    centralCharacterResidueHom basis ideal label
      (centralCoefficientScalarHom (localizedComplexIntegerRing ideal) scalar) =
      localizedComplexIntegerResidue ideal scalar := by
  change localizedComplexIntegerResidue ideal
    (localCentralCharacterHom basis ideal label _) = _
  rw [localCentralCharacterHom_scalar]

theorem centralCharacterResidueHom_surjective {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G)
    (ideal : Ideal ComplexAlgebraicIntegers) [ideal.IsMaximal] (label : basis.index) :
    Function.Surjective (centralCharacterResidueHom basis ideal label) := by
  intro residue
  obtain ⟨scalar, rfl⟩ := localizedComplexIntegerResidue_surjective ideal residue
  exact ⟨centralCoefficientScalarHom _ scalar, centralCharacterResidueHom_scalar basis ideal label scalar⟩

end CFSG.TwoRankLowerBound.Helpers
