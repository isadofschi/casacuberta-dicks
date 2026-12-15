/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/SignalizerFunctor/SimplePrimePowerConjugacyClass.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.LocalAnalysis.SignalizerFunctor.CoprimeClassDegreeScalarAlternative
public import CFSG.LocalAnalysis.SignalizerFunctor.PrimeDegreeCharacterEscape
public import CFSG.LocalAnalysis.SignalizerFunctor.RegularCharacterDecomposition
public import CFSG.LocalAnalysis.SignalizerFunctor.RegularSimpleMultiplicity
public import CFSG.LocalAnalysis.SignalizerFunctor.SimpleGroupAlgebraModules
public import CFSG.Mathlib.GroupTheory.Basic
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Int
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.Convex.StrictCombination
public import Mathlib.Analysis.InnerProductSpace.OfNorm
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.NumberField.House
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.RepresentationTheory.AlgebraRepresentation.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RingTheory.Coalgebra.CoassocSimps
public import Mathlib.RingTheory.Coalgebra.IsFrobenius
public import Mathlib.RingTheory.Etale.Weakly
public import Mathlib.RingTheory.Finiteness.ModuleFinitePresentation
public import Mathlib.RingTheory.HopfAlgebra.Basic
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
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
public import Mathlib.Topology.Sheaves.Init

public section

universe groupUniverse vectorUniverse

namespace CFSG.SignalizerFunctor.Helpers

theorem simple_group_representation_injective
    {GroupType : Type groupUniverse} [Group GroupType] [IsSimpleGroup GroupType]
    {VectorType : Type vectorUniverse} [AddCommGroup VectorType] [Module ℂ VectorType]
    (representation : Representation ℂ GroupType VectorType)
    (nontrivial_action : ¬∀ element, representation element = 1) : Function.Injective representation := by
  rcases CFSG.eq_bot_or_eq_top_of_normal representation.ker inferInstance with trivial_kernel | full_kernel
  · exact representation.ker_eq_bot_iff.mp trivial_kernel
  · apply False.elim
    apply nontrivial_action
    intro element
    apply MonoidHom.mem_ker.mp
    rw [full_kernel]
    exact Subgroup.mem_top element

theorem injective_representation_scalar_central
    {GroupType : Type groupUniverse} [Group GroupType]
    {VectorType : Type vectorUniverse} [AddCommGroup VectorType] [Module ℂ VectorType]
    (representation : Representation ℂ GroupType VectorType) (injective : Function.Injective representation)
    (element : GroupType) (scalar : ℂ)
    (scalar_equal : representation element = scalar • (1 : Module.End ℂ VectorType)) :
    element ∈ Subgroup.center GroupType := by
  rw [Subgroup.mem_center_iff]
  intro selected
  apply injective
  rw [map_mul, map_mul, scalar_equal, mul_smul_comm, smul_mul_assoc, mul_one, one_mul]

theorem nonprincipal_coprime_degree_character_exists
    (GroupType : Type groupUniverse) [Group GroupType] [Finite GroupType]
    (prime : ℕ) (prime_prime : prime.Prime) (element : GroupType) (element_ne : element ≠ 1) :
    ∃ summand : Submodule (MonoidAlgebra ℂ GroupType) (MonoidAlgebra ℂ GroupType),
      IsSimpleModule (MonoidAlgebra ℂ GroupType) summand ∧
      (¬∀ selected : GroupType, (Representation.ofModule' (k := ℂ) (G := GroupType) summand) selected = 1) ∧
      ¬prime ∣ Module.finrank ℂ summand ∧
        (Representation.ofModule' (k := ℂ) (G := GroupType) summand).character element ≠ 0 := by
  classical
  obtain ⟨summands, finite, _internal, simple, identity⟩ := finite_group_regular_character_identity GroupType
  let : Fintype summands := finite.fintype
  let classes := Quotient (simpleSummandSetoid (fun summand : summands => summand.val))
  let : Fintype classes := Fintype.ofFinite classes
  dsimp only at identity
  obtain ⟨summandClass, nonprincipal, not_divides, nonzero⟩ := regular_identity_prime_degree_escape
    (fun summandClass : classes => summandClass.out.val)
    (fun summandClass => simple summandClass.out.val summandClass.out.property) identity prime prime_prime element element_ne
  exact ⟨summandClass.out.val, simple summandClass.out.val summandClass.out.property, nonprincipal, not_divides, nonzero⟩

theorem simple_group_prime_power_class_central
    (GroupType : Type groupUniverse) [Group GroupType] [Finite GroupType] [IsSimpleGroup GroupType]
    (prime : ℕ) (prime_prime : prime.Prime) (exponent : ℕ)
    (element : GroupType) (element_ne : element ≠ 1)
    (class_power : (conjugacyClassFinset element).card = prime ^ exponent) :
    element ∈ Subgroup.center GroupType := by
  classical
  obtain ⟨summand, simple, nonprincipal, not_divides, nonzero⟩ :=
    nonprincipal_coprime_degree_character_exists GroupType prime prime_prime element element_ne
  let : IsSimpleModule (MonoidAlgebra ℂ GroupType) summand := simple
  let : FiniteDimensional ℂ summand := finite_group_algebra_submodule_finiteDimensional summand
  let : Nontrivial summand := IsSimpleModule.nontrivial (MonoidAlgebra ℂ GroupType) summand
  let representation := Representation.ofModule' (k := ℂ) (G := GroupType) summand
  let : representation.IsIrreducible := simple_group_algebra_module_irreducible summand
  have degree_coprime : Nat.Coprime (Module.finrank ℂ summand) (conjugacyClassFinset element).card := by
    rw [class_power]
    have prime_coprime := (prime_prime.coprime_iff_not_dvd).mpr not_divides
    exact prime_coprime.symm.pow_right exponent
  rcases coprime_class_degree_scalar_alternative representation element degree_coprime with zero | scalar
  · exact False.elim (nonzero zero)
  · exact injective_representation_scalar_central representation
      (simple_group_representation_injective representation nonprincipal) element _ scalar

end CFSG.SignalizerFunctor.Helpers
