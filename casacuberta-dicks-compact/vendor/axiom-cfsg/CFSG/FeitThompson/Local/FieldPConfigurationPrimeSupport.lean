/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/FieldPConfigurationPrimeSupport.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.LocalTypesIIThroughV
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TISubsetWithItsExactNormalizer
public import CFSG.FeitThompson.Definitions.TheLocalFrobeniusTypePredicate
public import CFSG.FeitThompson.Definitions.TheWitnessedPConfiguration
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.MaximalIntersectionSylowNormalizerControl
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
public import CFSG.FeitThompson.Local.SylowCorePrimeSupportDetection
import CFSG.FeitThompson.Local.TwoCoreMixedSaturationMeasure
import CFSG.FeitThompson.Local.TypePInnerActionFaithful
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
public import CFSG.FeitThompson.Representations.CanonicalPiSetComponent
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
import CFSG.FeitThompson.Representations.TwoTISaturationsFourRegionAverage
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaCandidateStatements
public import CFSG.FeitThompson.Statements.TauThirteenTypeIStatements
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
public import Mathlib.Algebra.EuclideanDomain.Field
public import Mathlib.Algebra.EuclideanDomain.Int
public import Mathlib.Algebra.Field.Defs
public import Mathlib.Algebra.Field.IsField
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
public import Mathlib.Algebra.Order.Field.Power
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Order.Ring.Nat
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Int
public import Mathlib.Algebra.Order.Star.Real
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Algebra.Polynomial.FieldDivision
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.Submonoid
public import Mathlib.Algebra.Ring.Divisibility.Basic
public import Mathlib.Algebra.Ring.GeomSum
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
public import Mathlib.Combinatorics.Matroid.Basic
public import Mathlib.Combinatorics.Matroid.Init
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.EReal.Inv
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
public import Mathlib.Data.Nat.Prime.Basic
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
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.Minpoly.Finite
public import Mathlib.FieldTheory.PrimeField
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
public import Mathlib.LinearAlgebra.Determinant
public import Mathlib.LinearAlgebra.Dimension.Finrank
public import Mathlib.LinearAlgebra.Dual.Defs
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
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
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
public import Mathlib.NumberTheory.LegendreSymbol.AddCharacter
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Multiplicity
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms
public import Mathlib.Order.Bounds.Defs
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Interval.Set.Nat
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
public import Mathlib.RingTheory.Coalgebra.IsFrobenius
public import Mathlib.RingTheory.Coprime.Lemmas
public import Mathlib.RingTheory.DedekindDomain.Basic
public import Mathlib.RingTheory.Flat.Equalizer
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.HopfAlgebra.Basic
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
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.IntervalCases
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.Monotonicity.Lemmas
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
public import Std.Tactic.BVDecide.Normalize.Prop
public import Mathlib.Topology.Sheaves.Presheaf

namespace CFSG.FeitThompson

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup Pointwise
open CFSG.FeitThompson.Prep05

variable {G : Type*} [Group G]

theorem hallCoreIn_eq_hallCoreOf (M : Subgroup G) :
    CFSG.FeitThompson.hallCoreIn M = hallCoreOf M := by
  rw [CFSG.FeitThompson.hallCoreIn_eq, hallCoreOf_eq]

theorem sat_sharp_eq_conjugatesOfSet (Y : Subgroup G) :
    CFSG.FeitThompson.sat (CFSG.FeitThompson.sharp Y) = Group.conjugatesOfSet ((Y : Set G) \ {1}) := by
  rw [conjugatesOfSet_eq_iUnion_image_conj_inv, CFSG.FeitThompson.sat_eq, CFSG.FeitThompson.sharp_eq]
  rfl

theorem inf_centralizer_singleton_eq_bot_of_forall_invariant {U P : Subgroup G}
    (hUab : IsMulCommutative ↥U) (hUP : U ≤ normalizer (P : Set G))
    (hirr : ∀ V : Subgroup G, V ≤ P → U ≤ normalizer (V : Set G) → V = ⊥ ∨ V = P)
    (hfaith : U ⊓ centralizer (P : Set G) = ⊥)
    {u : G} (hu : u ∈ U) (hu1 : u ≠ 1) :
    P ⊓ centralizer ({u} : Set G) = ⊥ := by
  set V : Subgroup G := P ⊓ centralizer ({u} : Set G) with hV
  have hcommU : ∀ x ∈ U, ∀ y ∈ U, Commute x y := fun x hx y hy =>
    congrArg Subtype.val (hUab.is_comm.comm (⟨x, hx⟩ : ↥U) (⟨y, hy⟩ : ↥U))
  have hstep : ∀ v ∈ U, ∀ x ∈ V, v * x * v⁻¹ ∈ V := by
    intro v hv x hx
    have cv : Commute v u := hcommU v hv u hu
    have cx : Commute x u := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.1 hx.2
    exact ⟨(Subgroup.mem_normalizer_iff.1 (hUP hv) x).1 hx.1,
      CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.2 ((cv.mul_left cx).mul_left cv.inv_left)⟩
  have hnorm : U ≤ normalizer (V : Set G) := by
    intro v hv
    rw [Subgroup.mem_normalizer_iff]
    intro x
    refine ⟨fun hx => hstep v hv x hx, fun hx => ?_⟩
    have h2 := hstep v⁻¹ (U.inv_mem hv) _ hx
    have he : v⁻¹ * (v * x * v⁻¹) * v⁻¹⁻¹ = x := by group
    rwa [he] at h2
  rcases hirr V inf_le_left hnorm with h | h
  · exact h
  · exfalso
    have huc : u ∈ U ⊓ centralizer (P : Set G) := by
      refine ⟨hu, Subgroup.mem_centralizer_iff.2 fun x hx => ?_⟩
      have hxV : x ∈ V := by rw [h]; exact hx
      exact CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.1 hxV.2
    rw [hfaith] at huc
    exact hu1 (Subgroup.mem_bot.1 huc)

theorem natCard_hallCoreOf_eq_pow_factorization [Finite G] {S U W₁ : Subgroup G} {p : ℕ}
    (hp : p.Prime)
    (hsemi₁ : FreeCore.IsInternalSemidirectProduct S (hallCoreOf S) (U ⊔ W₁))
    (hsemi₂ : FreeCore.IsInternalSemidirectProduct (U ⊔ W₁) U W₁)
    (hcop : Nat.Coprime (Nat.card ↥(hallCoreOf S)) (Nat.card ↥U * Nat.card ↥W₁))
    (hcardH : Nat.card ↥(hallCoreOf S) = p ^ Nat.card ↥W₁) :
    Nat.card ↥(hallCoreOf S) = p ^ (Nat.card ↥S).factorization p := by
  have hq0 : Nat.card ↥W₁ ≠ 0 := Nat.card_pos.ne'
  have hpH : p ∣ Nat.card ↥(hallCoreOf S) := hcardH ▸ dvd_pow_self p hq0
  have hnd : ¬ p ∣ Nat.card ↥U * Nat.card ↥W₁ :=
    hp.coprime_iff_not_dvd.1 (Nat.Coprime.coprime_dvd_left hpH hcop)
  have hcards : Nat.card ↥S = p ^ Nat.card ↥W₁ * (Nat.card ↥U * Nat.card ↥W₁) := by
    rw [hsemi₁.natCard_eq_mul, hsemi₂.natCard_eq_mul, hcardH]
  rw [hcardH, hcards, Nat.factorization_mul (pow_ne_zero _ hp.pos.ne')
    (Nat.mul_ne_zero Nat.card_pos.ne' Nat.card_pos.ne'), Finsupp.add_apply,
    hp.factorization_pow, Nat.factorization_eq_zero_of_not_dvd hnd]
  simp

theorem isSylowCorePrimeSetup_of_pConfiguration [Finite G] {S U W₁ W₂ : Subgroup G} {p : ℕ}
    (hp : p.Prime) (hcardPG : Nat.card ↥(hallCoreOf S) = p ^ (Nat.card G).factorization p)
    (hHne : hallCoreOf S ≠ ⊥) (hUne : U ≠ ⊥)
    (hc : IsWitnessedPConfiguration S U W₁ W₂)
    (hnormP : normalizer ((hallCoreOf S : Subgroup G) : Set G) = S)
    (hTIH : IsTIWithNormalizer ((hallCoreOf S : Set G) \ {1}) S)
    (hcU : ∀ v ∈ U, v ≠ 1 → hallCoreOf S ⊓ centralizer ({v} : Set G) = ⊥) :
    IsSylowCorePrimeSetup p S (hallCoreOf S) U W₁ W₂ (⁅S, S⁆ : Subgroup G) := by
  have hSP : S ≤ normalizer ((hallCoreOf S : Subgroup G) : Set G) :=
    le_normalizer_map_subtype_hallCore S
  have hSJ : S ≤ normalizer ((⁅S, S⁆ : Subgroup G) : Set G) :=
    Subgroup.normalizer_commutator_ge_left S S
  exact {
    prime := hp
    card_P := hcardPG
    ne_bot_P := hHne
    ne_bot_U := hUne
    ne_bot_B := hc.ne_bot_W₁
    normal_P := hc.normal_subgroupOf_hallCore
    coe_mul_coe_eq_J := by
      calc (hallCoreOf S : Set G) * (U : Set G)
          = ((hallCoreOf S ⊔ U : Subgroup G) : Set G) :=
            (Subgroup.coe_mul_of_right_le_normalizer_left _ _ (hc.le_M_E.trans hSP)).symm
        _ = ((⁅S, S⁆ : Subgroup G) : Set G) := by rw [hallCoreOf_eq, hc.sup_hallCore_E]
    inf_P_U := disjoint_iff.1 hc.disjoint_hallCore_E
    normal_J := normal_subgroupOf_commutator_self S
    coe_mul_coe_eq_S := by
      calc ((⁅S, S⁆ : Subgroup G) : Set G) * (W₁ : Set G)
          = ((⁅S, S⁆ ⊔ W₁ : Subgroup G) : Set G) :=
            (Subgroup.coe_mul_of_right_le_normalizer_left _ _ (hc.le_M_W₁.trans hSJ)).symm
        _ = (S : Set G) := by rw [hc.sup_commutator_W₁]
    inf_J_B := disjoint_iff.1 hc.disjoint_commutator_W₁
    coprime_card := Nat.coprime_comm.1 hc.coprime_natCard_W₁_natCard_commutator
    inf_centralizer_U := hcU
    le_A_P := hc.le_hallCore_W₂
    inf_centralizer_B := hc.inf_centralizer_eq_W₂
    normalizer_P := hnormP
    ti_punctured := fun x hx => hTIH.disjoint_image_conj_inv hx }

end

end CFSG.FeitThompson

namespace CFSG.FeitThompson.Proofs

public section

open _root_.Subgroup CFSG.FeitThompson
open CFSG.FeitThompson
open CFSG.FeitThompson.Prep05

universe u

theorem FBG_field_p_configuration_prime_support
    (h₁ : Statements.FCH_type_p_action_kernel_ratio.{u})
    (h₂ : Statements.FNI_type_p_elementary_core_structure.{u}) :
    Statements.FBG_field_p_configuration_prime_support.{u} := by
  intro G _ _ hG S U W₁ W₂ p hS hc hp2 hp hirr g hgP hgW
  have hG' : Prep05.IsMinimalSimpleOdd G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable⟩
  obtain ⟨-, -, -, -, -, -, hUne, hUab, hsemi₁, hsemi₂, hcop, -,
    -, hcardH, -, -, hHne, -, -, -, -, -, hTIH, -⟩ :=
    h₂ G hG' S U W₁ W₂ hS hc p (Nat.card ↥W₁) hp2.symm rfl
  have hfaith : centralizerIn U (hallCoreOf S) = ⊥ :=
    (FNI_type_p_inner_action_faithful.{u} h₁ h₂ G hG' S U W₁ W₂ hS hc).1
  have hSP : S ≤ normalizer ((hallCoreOf S : Subgroup G) : Set G) :=
    le_normalizer_map_subtype_hallCore S
  have hnormP : normalizer ((hallCoreOf S : Subgroup G) : Set G) = S := by
    rw [← normalizer_sdiff_one (hallCoreOf S)]; exact hTIH.normalizer_eq
  have hcardPG : Nat.card ↥(hallCoreOf S) = p ^ (Nat.card G).factorization p :=
    natCard_eq_pow_factorization_of_normalizer_le hp
      (natCard_hallCoreOf_eq_pow_factorization hp hsemi₁ hsemi₂ hcop hcardH) (le_of_eq hnormP)
  have hcU : ∀ v ∈ U, v ≠ 1 → hallCoreOf S ⊓ centralizer ({v} : Set G) = ⊥ := fun v hv hv1 =>
    inf_centralizer_singleton_eq_bot_of_forall_invariant hUab (hc.le_M_E.trans hSP)
      (by simpa [hallCoreIn_eq_hallCoreOf] using hirr.2) hfaith hv hv1
  have hsetup := isSylowCorePrimeSetup_of_pConfiguration hp hcardPG hHne hUne hc hnormP hTIH hcU
  by_contra hcoprime
  have hdvd : p ∣ orderOf g := by
    by_contra hnd
    exact hcoprime (Nat.coprime_comm.1 (hp.coprime_iff_not_dvd.2 hnd))
  rcases hsetup.mem_conjugatesOfSet_punctured_union hdvd with h | h
  · exact hgP (by rwa [sat_sharp_eq_conjugatesOfSet, hallCoreIn_eq_hallCoreOf])
  · exact hgW (by rwa [sat_sharp_eq_conjugatesOfSet, sup_comm W₁ W₂])

end

end CFSG.FeitThompson.Proofs
