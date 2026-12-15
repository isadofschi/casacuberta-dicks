/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/TypeIDadePacketsAvoidPPackets.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.FeitThompson.Definitions.AdmissibleCoprimeActionQuadruple
public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.DadeCosetPacket
public import CFSG.FeitThompson.Definitions.DadeData
public import CFSG.FeitThompson.Definitions.DadeSupportExtension
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.LocalTypeI
public import CFSG.FeitThompson.Definitions.LocalTypesIIThroughV
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.PowerOperationOnClassFunctions
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TheLocalFrobeniusTypePredicate
public import CFSG.FeitThompson.Definitions.TotalDadeSupport
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.CentralProductPlaneCentralizer
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
import CFSG.FeitThompson.Local.HallCoreInSigmaCore
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.OddOrder.LocalTypesConjugationInvariant
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
import CFSG.FeitThompson.Representations.FreeCentralSectionTISylowRestriction
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
import CFSG.FeitThompson.Representations.TypeIFrobeniusCoherentFamily
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaCandidateStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.SignalizerTypeStatements
public import CFSG.FeitThompson.Statements.TauThirteenTypeIStatements
public import Mathlib
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Group.Finset.Indicator
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.BigOperators.GroupWithZero.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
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
public import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset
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
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.Matroid.Init
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.Fin.VecNotation
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.Sort
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Data.Fintype.Fin
public import Mathlib.Data.Int.ModEq
public import Mathlib.Data.Int.Order.Units
public import Mathlib.Data.Matrix.Mul
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Factorization.Defs
public import Mathlib.Data.Nat.GCD.BigOperators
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
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Basic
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
public import Mathlib.GroupTheory.GroupAction.Ring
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
public import Mathlib.GroupTheory.Transfer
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
public import Mathlib.LinearAlgebra.Semisimple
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
public import Mathlib.RepresentationTheory.Basic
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
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.MvPolynomial.Symmetric.Defs
public import Mathlib.RingTheory.MvPolynomial.Symmetric.NewtonIdentities
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Bound.Init
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.LinearCombination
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

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup Pointwise CFSG.FeitThompson
  CFSG.FeitThompson

universe u

variable {G : Type*} [Group G]

theorem not_isTypeI_of_isTypeII_or_isTypeIII [Finite G]
    (hclass : ∀ M : Subgroup G, IsCoatom M → ∃! i : Fin 5, localTypes M i)
    {M : Subgroup G} (hM : IsCoatom M) (h : IsTypeII M ∨ IsTypeIII M) : ¬ IsTypeI M := by
  intro h1
  obtain ⟨i, -, huniq⟩ := hclass M hM
  have h0 : (0 : Fin 5) = i := huniq 0 (by simpa using h1)
  rcases h with h | h
  · have := huniq 1 (by simpa using h); simp [← h0] at this
  · have := huniq 2 (by simpa using h); simp [← h0] at this

theorem exists_prime_dvd_natCard_hallCoreIn_and_orderOf [Finite G] {L : Subgroup G}
    (hD : IsDadeData L ((Prep03.hallCoreIn L : Set G) \ {1}) Prep03.sigR)
    {x : G} (hx : x ∈ Prep03.hallDadeSupport L) :
    ∃ r : ℕ, r.Prime ∧ r ∣ Nat.card ↥(Prep03.hallCoreIn L) ∧ r ∣ orderOf x := by
  obtain ⟨a, ha, hxa⟩ := mem_totalDadeSupport_iff.1 hx
  obtain ⟨y, hy, hconj⟩ := mem_dadeSupport_iff.1 hxa
  set u : G := y * a⁻¹ with hudef
  have hu : u ∈ Prep03.sigR a := mem_dadeCoset_iff.1 hy
  have hcomm : Commute u a := (((hD.le_centralizer ha) hu) a rfl).symm
  have hcop : Nat.Coprime (orderOf u) (orderOf a) := by
    refine Nat.Coprime.coprime_dvd_left (Subgroup.orderOf_dvd_natCard _ hu) ?_
    refine Nat.Coprime.coprime_dvd_right ?_ (hD.coprime_card ha ha)
    exact Subgroup.orderOf_dvd_natCard _ ⟨hD.mem_of_mem ha, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.2 rfl⟩
  have hy' : y = u * a := by rw [hudef]; group
  have hord : orderOf a ∣ orderOf x := by
    have h2 : orderOf y = orderOf u * orderOf a := by
      rw [hy']; exact hcomm.orderOf_mul_eq_mul_orderOf_of_coprime hcop
    rw [← orderOf_eq_of_isConj hconj, h2]
    exact Dvd.intro_left _ rfl
  have ha1 : a ≠ 1 := by simpa using ha.2
  have hane : orderOf a ≠ 1 := fun h => ha1 (orderOf_eq_one_iff.1 h)
  obtain ⟨r, hr, hrdvd⟩ := Nat.exists_prime_and_dvd hane
  exact ⟨r, hr, hrdvd.trans (Subgroup.orderOf_dvd_natCard _ ha.1), hrdvd.trans hord⟩

theorem orderOf_dvd_natCard_of_mem_sat [Finite G] {X : Subgroup G} {x : G}
    (hx : x ∈ Prep03.sat (X : Set G)) : orderOf x ∣ Nat.card ↥X := by
  obtain ⟨g, y, hy, rfl⟩ := Set.mem_iUnion.1 hx
  have h : IsConj y (g⁻¹ * y * g) := isConj_iff.2 ⟨g⁻¹, by group⟩
  rw [← orderOf_eq_of_isConj h]
  exact Subgroup.orderOf_dvd_natCard _ hy

theorem FCH_type_I_P_packet_separation
    (h₁ : Statements.FBG_five_type_local_classification.{u})
    (h₂ : Statements.FNI_type_p_elementary_core_structure.{u})
    (h₃ : Statements.FNI_type_p_prime_factors.{u})
    (h₄ : Statements.FPF_type_I_frobenius.{u})
    (h₅ : Statements.FTS_sigma_prime_separation.{u})
    (h₆ : Statements.FTS_type_I_dade_support.{u}) :
    Statements.FCH_type_I_P_packet_separation.{u} := by
  classical
  intro G _ _ hG S U W₁ W₂ hcfg L hL hI
  have _ : IsSimpleGroup G := hG.isSimpleGroup
  have hG1 : IsFBGAmbient G :=
    { odd_natCard := hG.odd_natCard
      isSimpleGroup := hG.isSimpleGroup
      not_isMulCommutative := hG.not_isMulCommutative
      isSolvable := hG.forall_isSolvable }
  have hG5 : Prep05.IsMinimalSimpleOdd G :=
    { odd_natCard := hG.odd_natCard
      isSimpleGroup := hG.isSimpleGroup
      not_isMulCommutative := hG.not_isMulCommutative
      isSolvable_of_ne_top := hG.forall_isSolvable }
  have hG9 : Prep09.IsMinimalSimpleOddOrder G :=
    { odd_natCard := hG.odd_natCard
      isSimpleGroup := hG.isSimpleGroup
      not_isMulCommutative := hG.not_isMulCommutative
      isSolvable_of_ne_top := hG.forall_isSolvable }
  set p : ℕ := Nat.card ↥W₂ with hpdef
  set q : ℕ := Nat.card ↥W₁ with hqdef
  obtain ⟨hclass, -⟩ := h₁ G hG1
  obtain ⟨hStype, hp, hq, -, -, -, -, -, -, -, -, -, -, hScard, -⟩ :=
    h₂ G hG5 S U W₁ W₂ hcfg.isCoatom hcfg.config p q rfl rfl
  obtain ⟨-, -, -, -, -, T, hT, -, V, -, hTcfg, -⟩ :=
    h₃ G hG5 S U W₁ W₂ hcfg.isCoatom hcfg.config p q rfl rfl
  obtain ⟨hTtype, -, -, -, -, -, -, -, -, -, -, -, -, hTcard, -⟩ :=
    h₂ G hG5 T V W₂ W₁ hT hTcfg q p rfl rfl
  obtain ⟨-, hsigL, -, -, -, hdade, -⟩ :=
    FCH_type_I_frobenius_coherent_family h₄ h₆ G hG L hL hI
  have hnotI : ∀ M : Subgroup G, IsCoatom M → (IsTypeII M ∨ IsTypeIII M) →
      ∀ g : G, M ≠ Prep09.conjSub g L := by
    intro M hM hMt g hEq
    exact not_isTypeI_of_isTypeII_or_isTypeIII hclass hM hMt (hEq ▸ hI.conj g)
  have hpS : p ∈ sigmaPrimes S := by
    refine mem_sigmaPrimes_of_dvd_natCard_hallCore hcfg.isCoatom hp ?_
    have h : Nat.card ↥(hallCore ↥S) = p ^ q := by
      rw [← Subgroup.card_subtype S (hallCore ↥S)]; exact hScard
    rw [h]
    exact dvd_pow_self p hq.pos.ne'
  have hqT : q ∈ sigmaPrimes T := by
    refine mem_sigmaPrimes_of_dvd_natCard_hallCore hT hq ?_
    have h : Nat.card ↥(hallCore ↥T) = q ^ p := by
      rw [← Subgroup.card_subtype T (hallCore ↥T)]; exact hTcard
    rw [h]
    exact dvd_pow_self q hp.pos.ne'
  have hsepS : sigmaPrimes L ∩ sigmaPrimes S = ∅ :=
    h₅ G hG9 L S hL hcfg.isCoatom (hnotI S hcfg.isCoatom hStype)
  have hsepT : sigmaPrimes L ∩ sigmaPrimes T = ∅ :=
    h₅ G hG9 L T hL hT (hnotI T hT hTtype)
  have hmemL : ∀ r : ℕ, r.Prime → r ∣ Nat.card ↥(Prep03.hallCoreIn L) → r ∈ sigmaPrimes L := by
    intro r hr hrd
    refine mem_sigmaPrimes_of_dvd_natCard_hallCore hL hr ?_
    rwa [← Subgroup.card_subtype L (hallCore ↥L)]
  have hpnd : ¬ p ∣ Nat.card ↥(Prep03.hallCoreIn L) := by
    intro hd
    have h : p ∈ sigmaPrimes L ∩ sigmaPrimes S := ⟨hmemL p hp hd, hpS⟩
    rw [hsepS] at h
    exact h
  have hqnd : ¬ q ∣ Nat.card ↥(Prep03.hallCoreIn L) := by
    intro hd
    have h : q ∈ sigmaPrimes L ∩ sigmaPrimes T := ⟨hmemL q hq hd, hqT⟩
    rw [hsepT] at h
    exact h
  have hcop : Nat.Coprime (Nat.card ↥(Prep03.hallCoreIn L)) (p * q) :=
    Nat.Coprime.mul_right ((hp.coprime_iff_not_dvd.2 hpnd).symm)
      ((hq.coprime_iff_not_dvd.2 hqnd).symm)
  have hWcard : Nat.card ↥(W₁ ⊔ W₂ : Subgroup G) = q * p :=
    hcfg.config.isInternalDirectProduct_sup.card_eq_mul
  have hdisj : Prep03.hallDadeSupport L ∩
      (Prep03.sat (Prep03.hallCoreIn S : Set G) ∪
        Prep03.sat ((W₁ ⊔ W₂ : Subgroup G) : Set G)) = ∅ := by
    refine Set.eq_empty_iff_forall_notMem.2 fun x ⟨hxD, hxS⟩ => ?_
    obtain ⟨r, hr, hrh, hrx⟩ := exists_prime_dvd_natCard_hallCoreIn_and_orderOf hdade hxD
    rcases hxS with hxS | hxS
    · have hdv : orderOf x ∣ p ^ q := by
        have h := orderOf_dvd_natCard_of_mem_sat hxS
        rwa [show Nat.card ↥(Prep03.hallCoreIn S) = p ^ q from hScard] at h
      have h : r = p := (Nat.prime_dvd_prime_iff_eq hr hp).1 (hr.dvd_of_dvd_pow (hrx.trans hdv))
      exact hpnd (h ▸ hrh)
    · have hdv : orderOf x ∣ q * p := hWcard ▸ orderOf_dvd_natCard_of_mem_sat hxS
      rcases (Nat.Prime.dvd_mul hr).1 (hrx.trans hdv) with h | h
      · exact hqnd ((Nat.prime_dvd_prime_iff_eq hr hq).1 h ▸ hrh)
      · exact hpnd ((Nat.prime_dvd_prime_iff_eq hr hp).1 h ▸ hrh)
  refine ⟨hcop, hdisj, fun f _ x hx => ?_⟩
  refine dadeSupportExtension_eq_zero_of_notMem fun hxD => ?_
  exact Set.eq_empty_iff_forall_notMem.1 hdisj x ⟨hxD, hx⟩

end

end CFSG.FeitThompson.Proofs
