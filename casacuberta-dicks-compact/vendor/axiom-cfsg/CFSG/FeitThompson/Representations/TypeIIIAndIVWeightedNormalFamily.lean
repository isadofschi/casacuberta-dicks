/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/TypeIIIAndIVWeightedNormalFamily.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.CoherentExtensionOfACharacterFamilyMap
public import CFSG.FeitThompson.Definitions.CoreDetectingNormalInducedFamily
public import CFSG.FeitThompson.Definitions.KernelFilteredIrreducibleCharacters
public import CFSG.FeitThompson.Definitions.LocalTypesIIThroughV
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalInducedCharacterFamily
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TISubsetWithItsExactNormalizer
public import CFSG.FeitThompson.Definitions.TheWitnessedPConfiguration
public import CFSG.FeitThompson.Definitions.WeightedSubcoherenceBlockData
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Representations.CentralFrobeniusLayerDegreeSquareSum
public import CFSG.FeitThompson.Representations.ClassFunctionInnerProductNorms
import CFSG.FeitThompson.Representations.CoherenceDeterminesUniformBridgeImage
import CFSG.FeitThompson.Representations.CoherentImageAntirealBlockSelection
import CFSG.FeitThompson.Representations.CoreDetectingFamilyAntirealBlocks
import CFSG.FeitThompson.Representations.CyclicTIIsometryExistence
public import CFSG.FeitThompson.Representations.DadeMapWellDefinedLinear
import CFSG.FeitThompson.Representations.EqualDegreeDifferenceSaturatesAntirealBlocks
import CFSG.FeitThompson.Representations.FreeCentralSectionTISylowRestriction
public import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.LinearQuotientCharactersLocalArray
public import CFSG.FeitThompson.Representations.OddCyclicFactorOrders
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeTIEnlargedInduction
public import CFSG.FeitThompson.Representations.PrimeTILocalBridgeSupportNorm
public import CFSG.FeitThompson.Representations.PrimeTILocalTransporterTISet
import CFSG.FeitThompson.Representations.QuotientLayerDegreeSquareSum
import CFSG.FeitThompson.Representations.RegularRepresentationContainsIrreducibles
import CFSG.FeitThompson.Representations.TypeIIIVLocalCharacterConstants
import CFSG.FeitThompson.Representations.VirtualCharacterIntegerCoefficients
public import CFSG.FeitThompson.Statements.TypeIIIIVExclusionStatements
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Group.Finset.Indicator
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.BigOperators.GroupWithZero.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Category.FGModuleCat.Abelian
public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.DirectSum.Module
public import Mathlib.Algebra.EuclideanDomain.Int
public import Mathlib.Algebra.Field.Defs
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.Subgroup.ZPowers.Basic
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.LinearMap.Defs
public import Mathlib.Algebra.Module.Pi
public import Mathlib.Algebra.Module.Torsion.Basic
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Order.Algebra
public import Mathlib.Algebra.Order.Antidiag.Prod
public import Mathlib.Algebra.Order.BigOperators.Expect
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Order.Ring.Nat
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Int
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.Submonoid
public import Mathlib.Algebra.Ring.Divisibility.Basic
public import Mathlib.Algebra.Torsor.Defs
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Norm
public import Mathlib.Analysis.Complex.Order
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Analysis.Normed.Ring.Lemmas
public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Real.Basic
public import Mathlib.CategoryTheory.Category.Init
public import Mathlib.CategoryTheory.Functor.Functorial
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.Matroid.Init
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.Fin.VecNotation
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.Sort
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Data.Fintype.Fin
public import Mathlib.Data.Int.ModEq
public import Mathlib.Data.Int.Notation
public import Mathlib.Data.Int.Order.Units
public import Mathlib.Data.Matrix.Mul
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Factorization.Defs
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Prime.Int
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Data.Set.Finite.Range
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.Sym.Sym2.Init
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.QuotientGroup
public import Mathlib.Data.ZMod.Units
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.Separable
public import Mathlib.FieldTheory.SplittingField.Construction
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Abelianization.Finite
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.Focal
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Hom
public import Mathlib.GroupTheory.GroupAction.SubMulAction
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Defs
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Subgroup
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.Dimension.Finrank
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Pi
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.ExteriorPower.Basis
public import Mathlib.LinearAlgebra.FiniteDimensional.Basic
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FixedSubmodule
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.Basis
public import Mathlib.LinearAlgebra.Matrix.Charpoly.Minpoly
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.Unique
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.Logic.Equiv.Fintype
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.NumberTheory.ArithmeticFunction.Misc
public import Mathlib.NumberTheory.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Multiplicity
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms
public import Mathlib.Order.Bounds.Defs
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Coprime.Lemmas
public import Mathlib.RingTheory.DedekindDomain.Basic
public import Mathlib.RingTheory.Flat.Equalizer
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.IntegralClosure.IsIntegral.Defs
public import Mathlib.RingTheory.IntegralDomain
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.MvPolynomial.Symmetric.Defs
public import Mathlib.RingTheory.MvPolynomial.Symmetric.NewtonIdentities
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.Bound.Init
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.GCD
public import Mathlib.Tactic.NormNum.Ineq
public import Mathlib.Tactic.NormNum.Irrational
public import Mathlib.Tactic.NormNum.IsCoprime
public import Mathlib.Tactic.NormNum.IsSquare
public import Mathlib.Tactic.NormNum.LegendreSymbol
public import Mathlib.Tactic.NormNum.ModEq
public import Mathlib.Tactic.NormNum.NatFib
public import Mathlib.Tactic.NormNum.NatLog
public import Mathlib.Tactic.NormNum.NatSqrt
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.NormNum.Ordinal
public import Mathlib.Tactic.NormNum.Parity
public import Mathlib.Tactic.NormNum.Pow
public import Mathlib.Tactic.NormNum.Prime
public import Mathlib.Tactic.NormNum.RealSqrt
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.Positivity.Basic
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.Ring.RingNF
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Topology.Sheaves.Presheaf
public import Std.Tactic.BVDecide.Normalize.Prop

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

open _root_.Subgroup CFSG.FeitThompson.Prep06

theorem irrDetect_top_eq_nonprincipalIrr (K : Type*) [Group K] [Finite K] :
    irrDetect ℂ (⊤ : Subgroup K) = nonprincipalIrr K := by
  ext θ
  rw [mem_irrDetect_iff_values, mem_nonprincipalIrr, Irr_eq_irrChar]
  refine ⟨fun h => ⟨h.1, ?_⟩, fun h => ⟨h.1, ?_⟩⟩
  · obtain ⟨x, -, hx⟩ := h.2
    intro hcon
    exact hx (by rw [hcon]; rfl)
  · by_contra hcon
    simp only [not_exists, not_and] at hcon
    exact h.2 (eq_one_of_mem_Irr_of_forall_apply_eq ((Irr_eq_irrChar K).symm ▸ h.1)
      fun k => by simpa using hcon k (mem_top k))

theorem indFamDetect_top_eq_indFam_nonprincipalIrr {L : Type*} [Group L] [Fintype L]
    (K : Subgroup L) : indFamDetect K (⊤ : Subgroup ↥K) = indFam K (nonprincipalIrr ↥K) := by
  rw [indFamDetect_eq_indFam, irrDetect_top_eq_nonprincipalIrr]

variable {G : Type*} [Group G] [Finite G] {M W₁ W₂ U : Subgroup G}

theorem map_subtype_sup_subgroupOf (hc : IsWitnessedPConfiguration M U W₁ W₂) :
    Subgroup.map M.subtype (W₁.subgroupOf M ⊔ W₂.subgroupOf M) = W₁ ⊔ W₂ := by
  rw [← Subgroup.subgroupOf_sup hc.le_M_W₁ hc.le_M_W₂,
    Subgroup.map_subgroupOf_eq_of_le (sup_le hc.le_M_W₁ hc.le_M_W₂)]

theorem cyclicTIDiff_map_subtype_eq (hc : IsWitnessedPConfiguration M U W₁ W₂) :
    cyclicTIDiff (Subgroup.map M.subtype (W₁.subgroupOf M ⊔ W₂.subgroupOf M))
      (Subgroup.map M.subtype (W₁.subgroupOf M)) (Subgroup.map M.subtype (W₂.subgroupOf M))
      = cyclicTIset W₁ W₂ := by
  rw [map_subtype_sup_subgroupOf hc, Subgroup.map_subgroupOf_eq_of_le hc.le_M_W₁,
    Subgroup.map_subgroupOf_eq_of_le hc.le_M_W₂, cyclicTIDiff_sup_eq_cyclicTIset]

theorem setOf_conj_cyclicTIDiff_map_subtype (hc : IsWitnessedPConfiguration M U W₁ W₂) :
    {g : G | (fun x => g⁻¹ * x * g) ''
        cyclicTIDiff (Subgroup.map M.subtype (W₁.subgroupOf M ⊔ W₂.subgroupOf M))
          (Subgroup.map M.subtype (W₁.subgroupOf M)) (Subgroup.map M.subtype (W₂.subgroupOf M))
      = cyclicTIDiff (Subgroup.map M.subtype (W₁.subgroupOf M ⊔ W₂.subgroupOf M))
          (Subgroup.map M.subtype (W₁.subgroupOf M)) (Subgroup.map M.subtype (W₂.subgroupOf M))}
      = ((Subgroup.map M.subtype (W₁.subgroupOf M ⊔ W₂.subgroupOf M) : Subgroup G) : Set G) := by
  rw [cyclicTIDiff_map_subtype_eq hc, map_subtype_sup_subgroupOf hc,
    setOf_conj_eq_self_eq_normalizer, hc.isTIWithNormalizer_cyclicTIset.normalizer_eq]

theorem inter_conj_cyclicTIDiff_map_subtype (hc : IsWitnessedPConfiguration M U W₁ W₂) :
    ∀ g ∉ Subgroup.map M.subtype (W₁.subgroupOf M ⊔ W₂.subgroupOf M),
      (fun x => g⁻¹ * x * g) ''
          cyclicTIDiff (Subgroup.map M.subtype (W₁.subgroupOf M ⊔ W₂.subgroupOf M))
            (Subgroup.map M.subtype (W₁.subgroupOf M)) (Subgroup.map M.subtype (W₂.subgroupOf M))
        ∩ cyclicTIDiff (Subgroup.map M.subtype (W₁.subgroupOf M ⊔ W₂.subgroupOf M))
            (Subgroup.map M.subtype (W₁.subgroupOf M)) (Subgroup.map M.subtype (W₂.subgroupOf M))
        = ∅ := by
  intro g hg
  rw [map_subtype_sup_subgroupOf hc] at hg
  rw [cyclicTIDiff_map_subtype_eq hc, Set.inter_comm]
  exact Set.disjoint_iff_inter_eq_empty.1
    (hc.isTIWithNormalizer_cyclicTIset.disjoint_image_conj_inv hg)

theorem coe_mem_cyclicTIset_of_mem (hc : IsWitnessedPConfiguration M U W₁ W₂)
    {v : ↥M} (hv : v ∈ cyclicTIset (W₁.subgroupOf M) (W₂.subgroupOf M)) :
    (v : G) ∈ cyclicTIset W₁ W₂ := by
  rw [mem_cyclicTIset] at hv ⊢
  refine ⟨?_, fun hcon => hv.2.1 (Subgroup.mem_subgroupOf.2 hcon),
    fun hcon => hv.2.2 (Subgroup.mem_subgroupOf.2 hcon)⟩
  rw [← map_subtype_sup_subgroupOf hc]
  exact ⟨v, hv.1, rfl⟩

theorem image_cyclicTIsetConj_subset_mixedConj (hc : IsWitnessedPConfiguration M U W₁ W₂) :
    (fun x : ↥M => (x : G)) ''
        cyclicTIsetConj (W₁.subgroupOf M) (W₂.subgroupOf M) ⊆ mixedConj M W₁ W₂ := by
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨t, v, hv, rfl⟩ := mem_cyclicTIsetConj.1 hx
  exact Set.mem_biUnion (t : ↥M).2 ⟨(v : G), coe_mem_cyclicTIset_of_mem hc hv, by push_cast; rfl⟩

omit [Finite G] in
theorem coe_mem_sdiff_commutator {M : Subgroup G} {x : ↥M}
    (hx : x ∈ (derivedOf M : Subgroup ↥M)) (hx1 : x ≠ 1) :
    (x : G) ∈ ((⁅M, M⁆ : Subgroup G) : Set G) \ {1} :=
  ⟨by rw [← map_subtype_derivedOf M]; exact ⟨x, hx, rfl⟩, fun hcon => hx1 (Subtype.ext hcon)⟩

theorem image_bridgeSupport_sdiff_subset_dadeA0 (hc : IsWitnessedPConfiguration M U W₁ W₂) :
    (fun x : ↥M => (x : G)) ''
        bridgeSupport (((derivedOf M : Subgroup ↥M) : Set ↥M) \ {1})
          (W₁.subgroupOf M) (W₂.subgroupOf M) ⊆ dadeA0 M W₁ W₂ := by
  rw [image_bridgeSupport]
  refine Set.union_subset ?_
    ((image_cyclicTIsetConj_subset_mixedConj hc).trans Set.subset_union_right)
  rintro _ ⟨x, ⟨hx, hx1⟩, rfl⟩
  exact Set.subset_union_left (coe_mem_sdiff_commutator hx hx1)

omit [Finite G] in
theorem conj_image_sdiff_derivedOf_eq (M : Subgroup G) (t : ↥M) :
    (fun a => t⁻¹ * a * t) '' (((derivedOf M : Subgroup ↥M) : Set ↥M) \ {1})
      = ((derivedOf M : Subgroup ↥M) : Set ↥M) \ {1} := by
  have hKn : (derivedOf M : Subgroup ↥M).Normal := by rw [derivedOf_eq]; infer_instance
  ext x
  simp only [Set.mem_image, Set.mem_sdiff, SetLike.mem_coe, Set.mem_singleton_iff]
  refine ⟨?_, fun hx => ⟨t * x * t⁻¹, ⟨?_, ?_⟩, by group⟩⟩
  · rintro ⟨y, ⟨hy, hy1⟩, rfl⟩
    refine ⟨by simpa using hKn.conj_mem y hy t⁻¹, fun hcon => hy1 ?_⟩
    have hy' : y = t * (t⁻¹ * y * t) * t⁻¹ := by group
    rw [hy', hcon]; group
  · simpa using hKn.conj_mem x hx.1 t
  · refine fun hcon => hx.2 ?_
    have hx' : x = t⁻¹ * (t * x * t⁻¹) * t := by group
    rw [hx', hcon]; group

omit [Finite G] in
theorem sdiff_inf_centralizer_subset (M : Subgroup G) {y : ↥M} :
    (((derivedOf M : Subgroup ↥M) ⊓ Subgroup.centralizer {y} : Subgroup ↥M) : Set ↥M) \ {1}
      ⊆ ((derivedOf M : Subgroup ↥M) : Set ↥M) \ {1} :=
  fun _ hz => ⟨(Subgroup.mem_inf.1 hz.1).1, hz.2⟩

end CFSG.FeitThompson

namespace CFSG.FeitThompson.Proofs

open _root_.Subgroup CFSG.FeitThompson CFSG.FeitThompson.Prep06

universe u

open scoped Classical in
theorem FPF_type_iii_iv_weighted_normal_family
    (h₁ : Statements.FPF_type_iii_v_extended_dade_support.{u})
    (h₂ : Statements.FPF_type_iii_v_induced_family_noncoherence.{u}) :
    Statements.FPF_type_iii_iv_weighted_normal_family.{u} := by
  classical
  intro G _ _ hG M U W₁ W₂ hM htype hc S hS
  have htype' : IsTypeIII M ∨ IsTypeIV M ∨ IsTypeV M := htype.imp_right Or.inl
  obtain ⟨-, -, -, hD, htau⟩ := h₁ G hG M U W₁ W₂ hM htype' hc
  have h := hc.isPrimeCyclicTIHyp_subgroupOf hG.odd
  have hKn : (derivedOf M).Normal := h.normal
  have : Fintype ↑(Irr ↥(W₁.subgroupOf M)) := Fintype.ofFinite _
  have hSdet : S = indFamDetect (derivedOf M) ((derivedOf M).subgroupOf (derivedOf M)) := by
    rw [hS, indFamNonprincipal_eq, Subgroup.subgroupOf_self,
      indFamDetect_top_eq_indFam_nonprincipalIrr]
  have hStop : S = indFamDetect (derivedOf M) (⊤ : Subgroup ↥(derivedOf M)) := by
    rwa [Subgroup.subgroupOf_self] at hSdet
  have hAconj := conj_image_sdiff_derivedOf_eq M
  have hA : ∀ y ∈ (derivedOf M : Subgroup ↥M), y ≠ 1 →
      (((derivedOf M) ⊓ Subgroup.centralizer {y} : Subgroup ↥M) : Set ↥M) \ {1}
        ⊆ ((derivedOf M : Subgroup ↥M) : Set ↥M) \ {1} :=
    fun y _ _ => sdiff_inf_centralizer_subset M
  have hA₀ := image_bridgeSupport_sdiff_subset_dadeA0 hc
  have hvanish : ∀ f ∈ Submodule.span ℤ S, f 1 = 0 →
      ∀ x : ↥M, (x : G) ∉ dadeA0 M W₁ W₂ → f x = 0 := by
    intro f hf hf1 x hx
    refine PrimeDadeSubcoherence.apply_eq_zero_of_mem_intSpanZeroAtOne
      (H := derivedOf M) hAconj hA (mem_intSpanZeroAtOne.2 ⟨by rwa [← hSdet], hf1⟩) ?_
    exact fun hmem => hx (sdiff_subset_dadeA0 M W₁ W₂ (coe_mem_sdiff_commutator hmem.1
      (fun hc1 => hmem.2 hc1)))
  have hspanIrr : ∀ f ∈ Submodule.span ℤ S, f ∈ Submodule.span ℤ (Irr ↥M) := fun f hf =>
    Submodule.span_le.2
      (fun g hg => PrimeDadeSubcoherence.mem_span_Irr_of_mem_indFamDetect (hStop ▸ hg)) hf
  obtain ⟨σ, hσ⟩ := h.exists_isCyclicTIIsometry
  obtain ⟨ω, hω⟩ := (h.isCyclicTIPair_map_subtype (setOf_conj_cyclicTIDiff_map_subtype hc)
    (inter_conj_cyclicTIDiff_map_subtype hc)).exists_isCyclicTIIsometry
  obtain ⟨R, hsub, -, -, -⟩ := PrimeDadeSubcoherence.exists_isSubcoherent_indFamDetect
    (L := M) (K := derivedOf M) (W₁ := W₁.subgroupOf M) (W₂ := W₂.subgroupOf M)
    (σ := σ) (ω := ω) (A₀ := dadeA0 M W₁ W₂) (T := dadeT M) hG.odd h hσ
    (H := derivedOf M) h.right_le le_rfl hAconj hA hA₀ hD
    (setOf_conj_cyclicTIDiff_map_subtype hc) (inter_conj_cyclicTIDiff_map_subtype hc) hω
    (S := indFamDetectFinset (derivedOf M) ((derivedOf M).subgroupOf (derivedOf M)))
    (by rw [coe_indFamDetectFinset])
  have hmemF : ∀ f ∈ S,
      f ∈ indFamDetectFinset (derivedOf M) ((derivedOf M).subgroupOf (derivedOf M)) :=
    fun f hf => mem_indFamDetectFinset.2 (hSdet ▸ hf)
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  ·
    exact fun f hf => ⟨PrimeDadeSubcoherence.ne_zero_of_mem_indFamDetect (hStop ▸ hf),
      PrimeDadeSubcoherence.isCharacter_of_mem_indFamDetect (hStop ▸ hf)⟩
  ·
    exact fun f hf => hStop ▸ PrimeDadeSubcoherence.star_mem_indFamDetect (hStop ▸ hf)
  ·
    exact fun f hf =>
      PrimeDadeSubcoherence.star_ne_self_of_mem_indFamDetect_of_odd_natCard hG.odd (hStop ▸ hf)
  ·
    exact fun f hf g hg hne =>
      PrimeDadeSubcoherence.cfInner_eq_zero_of_mem_indFamDetect (hStop ▸ hf) (hStop ▸ hg) hne
  ·
    intro f hf g hg hf1 hg1
    obtain ⟨hadd, -, hinner, hZ, -⟩ := htau f g
      (mem_classFun_of_mem_span_Irr (hspanIrr f hf))
      (mem_classFun_of_mem_span_Irr (hspanIrr g hg)) (hvanish f hf hf1) (hvanish g hg hg1)
    refine ⟨hadd, hinner, ?_, hZ (by rw [virtualChars_eq_span_Irr]; exact hspanIrr f hf)⟩
    exact PrimeDadeSubcoherence.dadeMapFun_apply_one_eq_zero hD
      (mem_dadeDomain.2 ⟨mem_classFun_of_mem_span_Irr (hspanIrr f hf), hvanish f hf hf1⟩)
  ·
    refine ⟨fun f => ((R f : Finset (G → ℂ)) : Set (G → ℂ)),
      fun f hf => ⟨(R f).finite_toSet, ?_, ?_, ?_⟩, ?_⟩
    · intro r hr
      rw [SetLike.mem_coe, virtualChars_eq_span_Irr]
      exact virtualCharSpan_le_span_Irr G (hsub.R_subset f (hmemF f hf) r hr)
    · intro r hr s hs
      rw [← charInner_eq_cfInner]
      by_cases hrs : r = s
      · subst hrs; simpa using hsub.charInner_R_self f (hmemF f hf) r hr
      · simpa [hrs] using hsub.charInner_R_of_ne f (hmemF f hf) r hr s hs hrs
    · rw [dadeTau_eq, hsub.tau_sub_star f (hmemF f hf), finsum_mem_coe_finset]
    · intro f hf g hg hgf hgsf r hr s hs
      rw [← charInner_eq_cfInner]
      exact hsub.charInner_R_R f (hmemF f hf) g (hmemF g hg) hgf hgsf r hr s hs
  ·
    exact hS ▸ h₂ G hG M U W₁ W₂ hM htype' hc

end CFSG.FeitThompson.Proofs
