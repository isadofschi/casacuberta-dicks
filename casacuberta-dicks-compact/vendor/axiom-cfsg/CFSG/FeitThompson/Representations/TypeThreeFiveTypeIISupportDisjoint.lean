/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/TypeThreeFiveTypeIISupportDisjoint.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.DadeCosetPacket
public import CFSG.FeitThompson.Definitions.DadeData
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.LocalTypesIIThroughV
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.PowerOperationOnClassFunctions
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TheWitnessedPConfiguration
public import CFSG.FeitThompson.Definitions.TotalDadeSupport
public import CFSG.FeitThompson.Definitions.UniqueMaximalOvergroup
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.NormalHallContainsPiSubgroups
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.OddOrder.LocalTypesConjugationInvariant
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
public import CFSG.FeitThompson.Representations.ClassFunctionInnerProductNorms
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
public import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
public import CFSG.FeitThompson.Statements.TauThirteenTypeIStatements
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
public import Mathlib.Algebra.Order.BigOperators.Expect
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Abs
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
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Data.Int.ModEq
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
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.Dimension.Finrank
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Pi
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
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
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.NumberTheory.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Multiplicity
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms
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
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.Ring.RingNF
public import Mathlib.Topology.Sheaves.Init

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson.Proofs

open CFSG.FeitThompson _root_.Subgroup Prep06
open _root_.CFSG.FeitThompson.Prep05
  (conjClosure leftCosetSet fixedSet centralizerIn signalizer hallCoreOf IsConjugateSubgroup)

universe u

section Aux

variable {G : Type*} [Group G]

theorem mem_conjClosure_iff' {S : Set G} {x : G} :
    x ∈ conjClosure S ↔ ∃ g : G, ∃ y ∈ S, g⁻¹ * y * g = x := by
  constructor
  · intro hx
    obtain ⟨g, hg⟩ := Set.mem_iUnion.1 hx
    obtain ⟨y, hy, hyx⟩ :=
      _root_.CFSG.FeitThompson.Prep05.mem_conjSet.1 hg
    exact ⟨g, y, hy, hyx⟩
  · rintro ⟨g, y, hy, hyx⟩
    exact Set.mem_iUnion.2 ⟨g,
      _root_.CFSG.FeitThompson.Prep05.mem_conjSet.2 ⟨y, hy, hyx⟩⟩

theorem conjClosure_eq_iUnion (S : Set G) :
    conjClosure S = ⋃ g : G, (fun x => g⁻¹ * x * g) '' S := (rfl)

theorem hallCoreIn_eq_hallCoreOf (N : Subgroup G) : hallCoreIn N = hallCoreOf N := (rfl)

theorem centralizerIn_zpowers_eq (X : Subgroup G) (a : G) :
    centralizerIn X (zpowers a) = X ⊓ centralizer ({a} : Set G) := by
  rw [_root_.CFSG.FeitThompson.Prep05.centralizerIn_eq,
    ← Subgroup.centralizer_closure ({a} : Set G), ← Subgroup.zpowers_eq_closure]

theorem dadeSupport_eq_conjClosure_leftCosetSet (H : G → Subgroup G) (a : G)
    (hR : H a ≤ Subgroup.centralizer ({a} : Set G)) :
    dadeSupport H a = conjClosure (leftCosetSet a (H a)) := by
  have hcoset : dadeCoset H a = leftCosetSet a (H a) := by
    rw [dadeCoset_eq_image]
    ext x
    simp only [Set.mem_image, SetLike.mem_coe,
      _root_.CFSG.FeitThompson.Prep05.mem_leftCosetSet]
    constructor
    · rintro ⟨u, hu, rfl⟩
      exact ⟨u, hu, (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.1 (hR hu)).symm⟩
    · rintro ⟨r, hr, rfl⟩
      exact ⟨r, hr, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.1 (hR hr)⟩
  ext x
  rw [mem_dadeSupport_iff, mem_conjClosure_iff', hcoset]
  constructor
  · rintro ⟨y, hy, hc⟩
    obtain ⟨c, hc⟩ := isConj_iff.1 hc
    exact ⟨c⁻¹, y, hy, by simpa using hc⟩
  · rintro ⟨g, y, hy, rfl⟩
    exact ⟨y, hy, isConj_iff.2 ⟨g⁻¹, by group⟩⟩

theorem dadeDeltaM_eq_biUnion [Finite G] (M : Subgroup G) :
    dadeDeltaM M =
      ⋃ x ∈ ((⁅M, M⁆ : Subgroup G) : Set G) \ {1},
        conjClosure (leftCosetSet x (signalizer x)) := by
  ext x
  rw [dadeDeltaM_eq, mem_totalDadeSupport_iff]
  simp only [Set.mem_iUnion, exists_prop]
  refine exists_congr fun a => and_congr_right fun ha => ?_
  have hT : dadeT M a = sigSignalizer a := dadeT_of_mem ha
  rw [dadeSupport_eq_conjClosure_leftCosetSet _ a (by
    rw [hT]; exact sigSignalizer_le_centralizer a), hT]
  rfl

theorem exists_pconfig_of_typeIII_IV_V [Finite G] {M : Subgroup G}
    (h : IsTypeIII M ∨ IsTypeIV M ∨ IsTypeV M) :
    ∃ E W₁ W₂ : Subgroup G, IsWitnessedPConfiguration M E W₁ W₂ := by
  rcases h with h | h | h
  · obtain ⟨E, W₁, W₂, hc, -⟩ := h.exists_isPConfigurationIIToIV
    exact ⟨E, W₁, W₂, hc.isWitnessedPConfiguration⟩
  · obtain ⟨E, W₁, W₂, hc, -⟩ := h.exists_isPConfigurationIIToIV
    exact ⟨E, W₁, W₂, hc.isWitnessedPConfiguration⟩
  · obtain ⟨W₁, W₂, hc⟩ := h.exists_isWitnessedPConfiguration_bot
    exact ⟨⊥, W₁, W₂, hc⟩

theorem exists_pconfig_of_typeII [Finite G] {N : Subgroup G} (h : IsTypeII N) :
    ∃ E W₁ W₂ : Subgroup G, IsWitnessedPConfiguration N E W₁ W₂ := by
  obtain ⟨E, W₁, W₂, hc, -⟩ := h.exists_isPConfigurationIIToIV
  exact ⟨E, W₁, W₂, hc.isWitnessedPConfiguration⟩

theorem isTypeIII_IV_V_map_conj [Finite G] {M : Subgroup G}
    (h : IsTypeIII M ∨ IsTypeIV M ∨ IsTypeV M) (g : G) :
    IsTypeIII (M.map (MulAut.conj g).toMonoidHom) ∨
      IsTypeIV (M.map (MulAut.conj g).toMonoidHom) ∨
      IsTypeV (M.map (MulAut.conj g).toMonoidHom) := by
  rcases h with h | h | h
  · exact Or.inl (by simpa using h.conj g⁻¹)
  · exact Or.inr (Or.inl (by simpa using h.conj g⁻¹))
  · exact Or.inr (Or.inr (by simpa using h.conj g⁻¹))

end Aux

open scoped Classical in
theorem FPF_type_iii_v_type_ii_support_disjoint
    (h₁ : _root_.CFSG.FeitThompson.Statements.FBG_five_type_local_classification.{u})
    (h₂ : Statements.FNI_p_configuration_kappa_factors.{u})
    (h₃ : _root_.CFSG.FeitThompson.Statements.FPF_kappa_positive_core_derived_support_disjoint.{u})
    (h₄ : _root_.CFSG.FeitThompson.Statements.FPF_non_type_i_sigma_core_identities.{u}) :
    Statements.FPF_type_iii_v_type_ii_support_disjoint.{u} := by
  intro G _ _ hG M N hM hN hMtype hNtype B_N D_N hB hD
  have hFBG : _root_.CFSG.FeitThompson.IsFBGAmbient G :=
    ⟨hG.odd, hG.simple, hG.nonabelian, hG.solvable⟩
  have hOSM : IsOddSimpleMinimal G := ⟨hG.odd, hG.simple, hG.nonabelian, hG.solvable⟩
  have hMSO : _root_.CFSG.FeitThompson.Prep05.IsMinimalSimpleOdd G :=
    ⟨hG.odd, hG.simple, hG.nonabelian, hG.solvable⟩
  have hnotconj : ¬ IsConjugateSubgroup M N := by
    rintro ⟨g, rfl⟩
    have h5 := (h₁ G hFBG).1 _ hN
    have hII : _root_.CFSG.FeitThompson.localTypes
        (M.map (MulAut.conj g).toMonoidHom) 1 := hNtype
    rcases isTypeIII_IV_V_map_conj hMtype g with h | h | h
    · have : (1 : Fin 5) = 2 := h5.unique hII h
      simp at this
    · have : (1 : Fin 5) = 3 := h5.unique hII h
      simp at this
    · have : (1 : Fin 5) = 4 := h5.unique hII h
      simp at this
  obtain ⟨EM, W₁M, W₂M, hcM⟩ := exists_pconfig_of_typeIII_IV_V hMtype
  obtain ⟨EN, W₁N, W₂N, hcN⟩ := exists_pconfig_of_typeII hNtype
  have hkM := (h₂ G hOSM M EM W₁M W₂M hM hcM).1
  have hkN := (h₂ G hOSM N EN W₁N W₂N hN hcN).1
  have hdisj := h₃ G hMSO M N hM hN hnotconj hkM hkN
  rw [(h₄ G hMSO M hM).2 hMtype, (h₄ G hMSO N hN).1 hNtype] at hdisj
  have hBN : B_N = fixedSet (⁅N, N⁆ : Subgroup G) (hallCoreOf N) := by
    rw [hB]
    ext a
    simp only [Set.mem_ofPred_eq,
      _root_.CFSG.FeitThompson.Prep05.mem_fixedSet,
      centralizerIn_zpowers_eq, Set.mem_sdiff, SetLike.mem_coe, Set.mem_singleton_iff]
    tauto
  have hDN : D_N = conjClosure B_N := by rw [hD]; rfl
  have hmain : Disjoint (dadeDeltaM M) D_N := by
    rw [dadeDeltaM_eq_biUnion M, hDN, hBN]
    exact hdisj
  refine ⟨Set.disjoint_iff_inter_eq_empty.1 hmain, fun f h hf hh => ?_⟩
  refine cfInner_eq_zero_of_disjoint_support (Set.disjoint_of_subset ?_ ?_ hmain)
  · intro x hx
    by_contra hc
    exact hx (hf x hc)
  · intro x hx
    by_contra hc
    exact hx (hh x hc)

end CFSG.FeitThompson.Proofs
