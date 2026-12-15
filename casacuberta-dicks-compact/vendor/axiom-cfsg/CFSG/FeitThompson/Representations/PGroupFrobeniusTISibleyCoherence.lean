/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/PGroupFrobeniusTISibleyCoherence.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.CoherentExtensionOfACharacterFamilyMap
import CFSG.FeitThompson.Definitions.CoreDetectingNormalInducedFamily
public import CFSG.FeitThompson.Definitions.DadeData
import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalInducedCharacterFamily
public import CFSG.FeitThompson.Definitions.TISubsetWithItsExactNormalizer
import CFSG.FeitThompson.Foundations.CoprimeAbelianComplementsConjugate
import CFSG.FeitThompson.Foundations.NonabelianPGroupInvariantCentralDerived
import CFSG.FeitThompson.Foundations.QuotientActsOnAbelianNormal
import CFSG.FeitThompson.Local.AbelianSylowNormalPrimeCentralizerFitting
import CFSG.FeitThompson.Local.CentralProductPlaneCentralizer
import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
import CFSG.FeitThompson.Local.ControlledNormalElementaryPlane
import CFSG.FeitThompson.Local.ControlledPlaneCentralizersPrimeCore
import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
import CFSG.FeitThompson.Local.CyclicCentralizerFactorRestriction
import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.PLengthOneNormalComplementElementSubgroup
import CFSG.FeitThompson.Local.PLengthOneSubgroupInheritance
import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
import CFSG.FeitThompson.Local.SupportingFrobeniusComplementShape
public import CFSG.FeitThompson.Representations.AbelianFrobeniusKernelTICoherence
import CFSG.FeitThompson.Representations.CentralFrobeniusLayerDegreeSquareSum
import CFSG.FeitThompson.Representations.CentralLayerCoherenceExtension
public import CFSG.FeitThompson.Representations.ClassFunctionInnerProductNorms
import CFSG.FeitThompson.Representations.CoprimePowerInducedLinearFamily
import CFSG.FeitThompson.Representations.CrossMaximalFirstWitnessValue
public import CFSG.FeitThompson.Representations.DadeIntegerIsometry
import CFSG.FeitThompson.Representations.DerivedKernelLayerUniformlyIrreducible
public import CFSG.FeitThompson.Representations.DisjointConjugateFamiliesOrthogonalImages
import CFSG.FeitThompson.Representations.FreeCentralSectionCoherentLayer
import CFSG.FeitThompson.Representations.FreeCentralSectionInducedLayerIrreducible
public import CFSG.FeitThompson.Representations.FreeCentralSectionTISylowRestriction
import CFSG.FeitThompson.Representations.FrobeniusKernelInductionIrreducible
public import CFSG.FeitThompson.Representations.FrobeniusReciprocityClassFunctions
import CFSG.FeitThompson.Representations.InductionIntegerIsometryTISupport
import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
import CFSG.FeitThompson.Representations.JoinedLayersStrictBoundRemainingChars
import CFSG.FeitThompson.Representations.LinearFrobeniusLayerCoherence
import CFSG.FeitThompson.Representations.NormalKernelLayerWeightedDegreeSum
import CFSG.FeitThompson.Representations.NormalSubgroupInduction
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
import CFSG.FeitThompson.Representations.PrimeCentralTorsionCharacteristic
import CFSG.FeitThompson.Representations.PrimeCubeLocalArrayNonlinearCharacters
import CFSG.FeitThompson.Representations.SibleyCentralLinearJoining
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
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Order.Ring.Nat
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Int
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.Submonoid
public import Mathlib.Algebra.Ring.Divisibility.Basic
public import Mathlib.Algebra.Torsor.Defs
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Norm
public import Mathlib.Analysis.Complex.Order
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Analysis.Normed.Ring.Lemmas
public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Real.Basic
public import Mathlib.CategoryTheory.Category.Init
public import Mathlib.Combinatorics.Matroid.Init
public import Mathlib.Data.Fin.VecNotation
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.Sort
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Fintype.Fin
public import Mathlib.Data.Int.ModEq
public import Mathlib.Data.Int.Order.Units
public import Mathlib.Data.Matrix.Mul
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Factorization.Defs
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Prime.Int
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.Set.Finite.Range
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.Sym.Sym2.Init
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.QuotientGroup
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.FieldTheory.Separable
public import Mathlib.FieldTheory.SplittingField.Construction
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
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.ExteriorPower.Basis
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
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
public import Mathlib.Logic.Equiv.Fintype
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.NumberTheory.ArithmeticFunction.Misc
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Multiplicity
public import Mathlib.NumberTheory.Niven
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
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Bound.Init
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.GCD
public import Mathlib.Tactic.NormNum.Ineq
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.NormNum.Pow
public import Mathlib.Tactic.Positivity.Basic
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.Ring.RingNF

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

namespace SibleyPGroupCoherence

open _root_.Subgroup NormalLinearInduced
open scoped ComplexOrder

section Abstract

variable {L G : Type*} [Group L] [Fintype L] [Group G] [Fintype G]

theorem isCoherent_of_isCoherent_subfamily {S T : Set (L → ℂ)} (hSfin : S.Finite)
    (hSIrr : S ⊆ Irr L) (hTS : T ⊆ S) (hTfin : T.Finite) (h2 : 2 ≤ T.ncard)
    {ψ : L → ℂ} (hψ : ψ ∈ T)
    (τ : charSpanZero S →+ virtualChars G)
    (hτiso : ∀ f g : charSpanZero S,
      cfInner (τ f : G → ℂ) (τ g : G → ℂ) = cfInner (f : L → ℂ) (g : L → ℂ))
    (hτ1 : ∀ f : charSpanZero S, (τ f : G → ℂ) 1 = 0)
    (hcoh : IsCoherent T (restrictBaseline hTS τ))
    (hdeg : ∀ χ ∈ S, ∃ d : ℤ, 0 < d ∧ χ 1 = (d : ℂ) * ψ 1)
    (hthr : ∀ χ ∈ S, 2 * ψ 1 * χ 1 < ∑ f ∈ hTfin.toFinset, f 1 ^ 2) :
    IsCoherent S τ := by
  classical
  set D : Finset (L → ℂ) := hSfin.toFinset \ hTfin.toFinset with hD
  have hDS : (D : Set (L → ℂ)) ⊆ S := by
    intro x hx
    rw [hD] at hx
    simp only [Finset.coe_sdiff, Set.mem_sdiff, Set.Finite.coe_toFinset] at hx
    exact hx.1
  have hunion : T ∪ (D : Set (L → ℂ)) = S := by
    rw [hD]
    simp only [Finset.coe_sdiff, Set.Finite.coe_toFinset]
    rw [Set.union_sdiff_self]
    exact Set.union_eq_self_of_subset_left hTS
  have hU : T ∪ (D : Set (L → ℂ)) ⊆ S := hunion.le
  have key := isCoherent_union_coe_finset hTfin (hTS.trans hSIrr) h2 hψ τ hτiso hτ1 hTS hcoh
    D (hDS.trans hSIrr) (fun χ hχ => hdeg χ (hDS hχ)) (fun χ hχ => hthr χ (hDS hχ)) hU
  refine (isCoherent_restrictBaseline_congr hunion τ hU (subset_refl S) key).congr_baseline ?_
  intro f
  rw [restrictBaseline_apply]
  rfl

end Abstract

section Prelim

variable {G : Type*} [Group G] {p a : ℕ} {L P E : Subgroup G}

theorem subgroupOf_ne_bot (hp : p.Prime) (ha : 1 ≤ a) (hPcard : Nat.card ↥P = p ^ a)
    (hPL : P ≤ L) : P.subgroupOf L ≠ ⊥ := by
  have hPbot : P ≠ ⊥ := by
    intro hbot
    rw [hbot, Subgroup.card_bot] at hPcard
    have h1 : 1 < p ^ a := Nat.one_lt_pow (by omega) hp.one_lt
    omega
  intro hbot
  rw [Subgroup.subgroupOf_eq_bot, disjoint_iff, inf_eq_left.2 hPL] at hbot
  exact hPbot hbot

theorem sdiff_eq_sdiff_map_subgroupOf (hPL : P ≤ L) :
    ((P : Set G) \ {1}) = (((P.subgroupOf L).map L.subtype : Subgroup G) : Set G) \ {1} := by
  rw [Subgroup.map_subgroupOf_eq_of_le hPL]

theorem isComplement'_subgroupOf (hPL : P ≤ L) (hEL : E ≤ L)
    (hnormP : L ≤ normalizer (P : Set G)) (hsup : P ⊔ E = L) (hinf : P ⊓ E = ⊥) :
    (P.subgroupOf L).IsComplement' (E.subgroupOf L) := by
  have _ : (P.subgroupOf L).Normal := (Subgroup.normal_subgroupOf_iff_le_normalizer hPL).2 hnormP
  have hsupOf : P.subgroupOf L ⊔ E.subgroupOf L = ⊤ := by
    rw [← Subgroup.subgroupOf_sup hPL hEL, hsup, Subgroup.subgroupOf_self]
  have hinfOf : P.subgroupOf L ⊓ E.subgroupOf L = ⊥ := by
    refine le_bot_iff.1 fun x hx => ?_
    obtain ⟨hx1, hx2⟩ := Subgroup.mem_inf.1 hx
    rw [Subgroup.mem_subgroupOf] at hx1 hx2
    have hmem : (x : G) ∈ P ⊓ E := Subgroup.mem_inf.2 ⟨hx1, hx2⟩
    rw [hinf, Subgroup.mem_bot] at hmem
    exact Subgroup.mem_bot.2 (Subtype.ext hmem)
  exact (isComplement'_of_sup_eq_top_of_inf_eq_bot hsupOf hinfOf).symm

theorem isTIWithNormalizer_sdiff (hp : p.Prime) (ha : 1 ≤ a) (hPcard : Nat.card ↥P = p ^ a)
    (hPL : P ≤ L)
    (hstab : ∀ g : G, (fun x => g⁻¹ * x * g) '' ((P : Set G) \ {1}) = (P : Set G) \ {1} ↔ g ∈ L)
    (hTIor : ∀ g : G, (fun x => g⁻¹ * x * g) '' ((P : Set G) \ {1}) = (P : Set G) \ {1} ∨
      (fun x => g⁻¹ * x * g) '' ((P : Set G) \ {1}) ∩ ((P : Set G) \ {1}) = ∅) :
    IsTIWithNormalizer ((P : Set G) \ {1}) L :=
  isTIWithNormalizer_of_conj_image_eq_or_disjoint
    (sdiff_eq_sdiff_map_subgroupOf hPL ▸
      sdiff_map_nonempty (H := P.subgroupOf L) (subgroupOf_ne_bot hp ha hPcard hPL))
    (sdiff_eq_sdiff_map_subgroupOf hPL ▸ one_notMem_sdiff_map (H := P.subgroupOf L)) hTIor hstab

variable [Fintype ↥L]

theorem indFam_subset_Irr (hp : p.Prime) (ha : 1 ≤ a) (hPcard : Nat.card ↥P = p ^ a)
    (hPL : P ≤ L) (hEL : E ≤ L) (hnormP : L ≤ normalizer (P : Set G))
    (hsup : P ⊔ E = L) (hinf : P ⊓ E = ⊥)
    (hCfree : ∀ u ∈ E, u ≠ 1 → P ⊓ centralizer ({u} : Set G) = ⊥) :
    indFam (P.subgroupOf L) (nonprincipalIrr ↥(P.subgroupOf L)) ⊆ Irr ↥L :=
  have _ : (P.subgroupOf L).Normal := (Subgroup.normal_subgroupOf_iff_le_normalizer hPL).2 hnormP
  indFam_nonprincipalIrr_subset_Irr (subgroupOf_ne_bot hp ha hPcard hPL)
    (isComplement'_subgroupOf hPL hEL hnormP hsup hinf) (free_subgroupOf hPL hCfree)

theorem charSpanZero_le_dadeZDomain_sdiff (hp : p.Prime) (ha : 1 ≤ a)
    (hPcard : Nat.card ↥P = p ^ a)
    (hPL : P ≤ L) (hEL : E ≤ L) (hnormP : L ≤ normalizer (P : Set G))
    (hsup : P ⊔ E = L) (hinf : P ⊓ E = ⊥)
    (hCfree : ∀ u ∈ E, u ≠ 1 → P ⊓ centralizer ({u} : Set G) = ⊥) :
    charSpanZero (indFam (P.subgroupOf L) (nonprincipalIrr ↥(P.subgroupOf L)))
      ≤ dadeZDomain L ((P : Set G) \ {1}) :=
  have _ : (P.subgroupOf L).Normal := (Subgroup.normal_subgroupOf_iff_le_normalizer hPL).2 hnormP
  charSpanZero_le_dadeZDomain (indFam_mono _ nonprincipalIrr_subset_Irr)
    (indFam_subset_Irr (E := E) hp ha hPcard hPL hEL hnormP hsup hinf hCfree)
    (sdiff_eq_sdiff_map_subgroupOf hPL)

end Prelim

section Config

variable {G : Type*} [Group G] [Fintype G] {p a : ℕ} {L P E : Subgroup G} [Fintype ↥L]

omit [Fintype G] [Fintype ↥L] in
theorem isFreeCentralSection_center_inf_commutator
    (hp : p.Prime) (hpodd : Odd p) (ha : 1 ≤ a) (hPcard : Nat.card ↥P = p ^ a)
    (hLodd : Odd (Nat.card ↥L)) (hPL : P ≤ L) (hEL : E ≤ L)
    (hnormP : L ≤ normalizer (P : Set G))
    (hsup : P ⊔ E = L) (hinf : P ⊓ E = ⊥) (hEbot : E ≠ ⊥)
    (hCfree : ∀ u ∈ E, u ≠ 1 → P ⊓ centralizer ({u} : Set G) = ⊥)
    (hstab : ∀ g : G, (fun x => g⁻¹ * x * g) '' ((P : Set G) \ {1}) = (P : Set G) \ {1} ↔ g ∈ L)
    (hTIor : ∀ g : G, (fun x => g⁻¹ * x * g) '' ((P : Set G) \ {1}) = (P : Set G) \ {1} ∨
      (fun x => g⁻¹ * x * g) '' ((P : Set G) \ {1}) ∩ ((P : Set G) \ {1}) = ∅)
    (hna : ¬ IsMulCommutative ↥P) :
    IsFreeCentralSection p a L P E ((P ⊓ centralizer (P : Set G)) ⊓ ⁅P, P⁆) := by
  refine
  { prime := hp
    odd_prime := hpodd
    one_le_exponent := ha
    natCard_P := hPcard
    odd_natCard_L := hLodd
    P_le := hPL
    le_normalizer_P := hnormP
    E_le := hEL
    sup_eq := hsup
    inf_eq_bot := hinf
    E_ne_bot := hEbot
    Z_ne_bot := inf_centralizer_inf_commutator_ne_bot P hp hPcard hna
    le_normalizer_Z := ?_
    Z_le_center := inf_le_left
    inf_centralizer_eq_bot := ?_
    stabilizer_punctured_eq := Set.ext fun g => hstab g
    inter_conj_eq_empty := ?_ }
  · rw [← map_subtype_center_inf_commutator P]
    exact le_normalizer_map_subtype_of_characteristic _ hnormP
  · intro u hu hu1
    refine le_bot_iff.1 (le_trans ?_ (le_of_eq (hCfree u hu hu1)))
    exact inf_le_inf_right _ (le_trans inf_le_left inf_le_left)
  · intro g hg
    rcases hTIor g with hc | hc
    · exact absurd ((hstab g).1 hc) hg
    · rw [Set.inter_comm]; exact hc

theorem isCoherent_of_isFreeCentralSection
    (h : IsFreeCentralSection p a L P E ((P ⊓ centralizer (P : Set G)) ⊓ ⁅P, P⁆))
    (hCfree : ∀ u ∈ E, u ≠ 1 → P ⊓ centralizer ({u} : Set G) = ⊥)
    (hSIrr : indFam (P.subgroupOf L) (nonprincipalIrr ↥(P.subgroupOf L)) ⊆ Irr ↥L)
    (τ : charSpanZero (indFam (P.subgroupOf L) (nonprincipalIrr ↥(P.subgroupOf L))) →+
      virtualChars G)
    (hτ : ∀ f, (τ f : G → ℂ) = indClassFun L (f : ↥L → ℂ))
    (hτiso : ∀ f g : charSpanZero (indFam (P.subgroupOf L)
      (nonprincipalIrr ↥(P.subgroupOf L))),
      cfInner (τ f : G → ℂ) (τ g : G → ℂ) = cfInner (f : ↥L → ℂ) (g : ↥L → ℂ))
    (hτ1 : ∀ f : charSpanZero (indFam (P.subgroupOf L) (nonprincipalIrr ↥(P.subgroupOf L))),
      (τ f : G → ℂ) 1 = 0) :
    IsCoherent (indFam (P.subgroupOf L) (nonprincipalIrr ↥(P.subgroupOf L))) τ := by
  classical
  have hPn := h.normal_subgroupOf
  have hZn := h.normal_Z_subgroupOf
  have hXS : indFamDetect (P.subgroupOf L)
      ((((P ⊓ centralizer (P : Set G)) ⊓ ⁅P, P⁆).subgroupOf L).subgroupOf (P.subgroupOf L))
      ⊆ indFam (P.subgroupOf L) (nonprincipalIrr ↥(P.subgroupOf L)) :=
    indFamDetect_subset_indFam_nonprincipalIrr _ _
  have hYS : indFamLinear (P.subgroupOf L)
      ⊆ indFam (P.subgroupOf L) (nonprincipalIrr ↥(P.subgroupOf L)) := by
    rw [nonprincipalIrr_eq_sdiff_singleton]
    exact indFamLinear_subset_indFam
  have hXYS := Set.union_subset hXS hYS
  have hcohXY :=
    SibleyCentralLinearJoining.IsFreeCentralSection.isCoherent_indFamDetect_union_indFamLinear
      h inf_le_right hCfree (restrictBaseline hXYS τ)
      (fun f => by rw [restrictBaseline_apply]; exact hτ _)
  have hXfin : (indFamDetect (P.subgroupOf L)
      ((((P ⊓ centralizer (P : Set G)) ⊓ ⁅P, P⁆).subgroupOf L).subgroupOf
        (P.subgroupOf L))).Finite := finite_indFamDetect _ _
  have hYfin : (indFamLinear (P.subgroupOf L)).Finite := finite_indFamLinear _
  have hXYfin := hXfin.union hYfin
  have hSfin : (indFam (P.subgroupOf L) (nonprincipalIrr ↥(P.subgroupOf L))).Finite :=
    indFam_finite _ finite_nonprincipalIrr
  have hdisj := Set.disjoint_iff_inter_eq_empty.2
    (h.inter_indFamDetect_indFamLinear_eq_empty' inf_le_right)
  obtain ⟨η₀, hη₀⟩ := h.indFamLinear_nonempty' (E := E)
  obtain ⟨ξ₀, hξ₀⟩ := h.indFamDetect_nonempty_subgroupOf (E := E)
  have hne : ξ₀ ≠ η₀ := fun hcon => (Set.disjoint_left.1 hdisj) hξ₀ (hcon ▸ hη₀)
  have hXY2 : 2 ≤ (indFamDetect (P.subgroupOf L)
      ((((P ⊓ centralizer (P : Set G)) ⊓ ⁅P, P⁆).subgroupOf L).subgroupOf (P.subgroupOf L))
      ∪ indFamLinear (P.subgroupOf L)).ncard := by
    have hsub : ({ξ₀, η₀} : Set (↥L → ℂ)) ⊆ (indFamDetect (P.subgroupOf L)
        ((((P ⊓ centralizer (P : Set G)) ⊓ ⁅P, P⁆).subgroupOf L).subgroupOf (P.subgroupOf L))
        ∪ indFamLinear (P.subgroupOf L)) := by
      intro x hx
      rcases hx with rfl | hx
      · exact Set.mem_union_left _ hξ₀
      · rw [Set.mem_singleton_iff] at hx; exact Set.mem_union_right _ (hx ▸ hη₀)
    calc (2 : ℕ) = ({ξ₀, η₀} : Set (↥L → ℂ)).ncard := (Set.ncard_pair hne).symm
      _ ≤ _ := Set.ncard_le_ncard hsub hXYfin
  have hη₀deg : η₀ 1 = (Nat.card ↥E : ℂ) := h.apply_one_of_mem_indFamLinear hη₀
  have hdeg : ∀ χ ∈ indFam (P.subgroupOf L) (nonprincipalIrr ↥(P.subgroupOf L)),
      ∃ d : ℤ, 0 < d ∧ χ 1 = (d : ℂ) * η₀ 1 := by
    intro χ hχ
    obtain ⟨n, hn0, hn⟩ := h.exists_pos_apply_one_div_natCard_eq hχ
    have hcard : ((Nat.card ↥E : ℂ)) ≠ 0 := Nat.cast_ne_zero.2 Nat.card_pos.ne'
    rw [div_eq_iff hcard] at hn
    exact ⟨(n : ℤ), Int.natCast_pos.2 hn0, by rw [hη₀deg, hn]; push_cast; ring⟩
  have hsum : ∑ f ∈ hXYfin.toFinset, f 1 ^ 2
      = (∑ ξ ∈ indFamDetectFinset (P.subgroupOf L)
            ((((P ⊓ centralizer (P : Set G)) ⊓ ⁅P, P⁆).subgroupOf L).subgroupOf
              (P.subgroupOf L)), ξ 1 ^ 2)
        + ∑ η ∈ indFamLinearFinset (P.subgroupOf L), η 1 ^ 2 := by
    rw [Set.Finite.toFinset_union hXfin hYfin, Finset.sum_union]
    · congr 1
      · apply Finset.sum_congr _ (fun _ _ => rfl)
        ext f; rw [Set.Finite.mem_toFinset, mem_indFamDetectFinset]
      · apply Finset.sum_congr _ (fun _ _ => rfl)
        ext f; rw [Set.Finite.mem_toFinset, mem_indFamLinearFinset]
    · rw [Finset.disjoint_left]
      intro f hf hf2
      rw [Set.Finite.mem_toFinset] at hf hf2
      exact (Set.disjoint_left.1 hdisj) hf hf2
  have hthr : ∀ χ ∈ indFam (P.subgroupOf L) (nonprincipalIrr ↥(P.subgroupOf L)),
      2 * η₀ 1 * χ 1 < ∑ f ∈ hXYfin.toFinset, f 1 ^ 2 := by
    intro χ hχ
    rw [hsum, hη₀deg]
    exact h.two_mul_natCard_mul_apply_one_lt_sum_sq hχ
  exact isCoherent_of_isCoherent_subfamily hSfin hSIrr hXYS hXYfin hXY2
    (Set.mem_union_right _ hη₀) τ hτiso hτ1 hcohXY hdeg hthr

theorem isCoherent_indFam_nonprincipalIrr
    (hp : p.Prime) (hpodd : Odd p) (ha : 1 ≤ a) (hPcard : Nat.card ↥P = p ^ a)
    (hLodd : Odd (Nat.card ↥L)) (hPL : P ≤ L) (hEL : E ≤ L)
    (hnormP : L ≤ normalizer (P : Set G))
    (hsup : P ⊔ E = L) (hinf : P ⊓ E = ⊥) (hEbot : E ≠ ⊥)
    (hCfree : ∀ u ∈ E, u ≠ 1 → P ⊓ centralizer ({u} : Set G) = ⊥)
    (hstab : ∀ g : G, (fun x => g⁻¹ * x * g) '' ((P : Set G) \ {1}) = (P : Set G) \ {1} ↔ g ∈ L)
    (hTIor : ∀ g : G, (fun x => g⁻¹ * x * g) '' ((P : Set G) \ {1}) = (P : Set G) \ {1} ∨
      (fun x => g⁻¹ * x * g) '' ((P : Set G) \ {1}) ∩ ((P : Set G) \ {1}) = ∅)
    (τ : charSpanZero (indFam (P.subgroupOf L) (nonprincipalIrr ↥(P.subgroupOf L))) →+
      virtualChars G)
    (hτ : ∀ f, (τ f : G → ℂ) = indClassFun L (f : ↥L → ℂ)) :
    IsCoherent (indFam (P.subgroupOf L) (nonprincipalIrr ↥(P.subgroupOf L))) τ := by
  classical
  have _ : (P.subgroupOf L).Normal := (Subgroup.normal_subgroupOf_iff_le_normalizer hPL).2 hnormP
  have hHbot : P.subgroupOf L ≠ ⊥ := subgroupOf_ne_bot hp ha hPcard hPL
  have hcompl : (P.subgroupOf L).IsComplement' (E.subgroupOf L) :=
    isComplement'_subgroupOf hPL hEL hnormP hsup hinf
  have hCOf : ∀ u ∈ E.subgroupOf L, u ≠ 1 →
      (P.subgroupOf L) ⊓ centralizer ({u} : Set ↥L) = ⊥ := free_subgroupOf hPL hCfree
  have hA := sdiff_eq_sdiff_map_subgroupOf (P := P) hPL
  have hTI : IsTIWithNormalizer ((P : Set G) \ {1}) L :=
    isTIWithNormalizer_sdiff hp ha hPcard hPL hstab hTIor
  have hpair := SibleyCentralLinearJoining.conjInv_image_eq_or_inter_eq_empty hTI
  have hSIrr : indFam (P.subgroupOf L) (nonprincipalIrr ↥(P.subgroupOf L)) ⊆ Irr ↥L :=
    indFam_subset_Irr (E := E) hp ha hPcard hPL hEL hnormP hsup hinf hCfree
  have hz0 := charSpanZero_le_dadeZDomain_sdiff (E := E) hp ha hPcard hPL hEL hnormP hsup hinf
    hCfree
  have hτiso : ∀ f g : charSpanZero (indFam (P.subgroupOf L)
      (nonprincipalIrr ↥(P.subgroupOf L))),
      cfInner (τ f : G → ℂ) (τ g : G → ℂ) = cfInner (f : ↥L → ℂ) (g : ↥L → ℂ) := fun f g => by
    rw [hτ f, hτ g]
    exact hTI.cfInner_indClassFun (mem_dadeDomain_of_mem_dadeZDomain (hz0 f.2))
      (mem_dadeDomain_of_mem_dadeZDomain (hz0 g.2))
  have hτ1 : ∀ f : charSpanZero (indFam (P.subgroupOf L) (nonprincipalIrr ↥(P.subgroupOf L))),
      (τ f : G → ℂ) 1 = 0 := fun f => by
    rw [hτ f]
    exact hTI.indClassFun_apply_one fun x hx => (mem_dadeZDomain.1 (hz0 f.2)).2 x hx
  by_cases habel : IsMulCommutative ↥P
  ·
    have : IsMulCommutative ↥(P.subgroupOf L) :=
      isMulCommutative_subgroupOf_of_isMulCommutative habel
    exact isCoherent_of_coe_eq_indClassFun (A := (P : Set G) \ {1}) hHbot hcompl hCOf hA hstab
      hpair τ hτ
  ·
    exact isCoherent_of_isFreeCentralSection
      (isFreeCentralSection_center_inf_commutator hp hpodd ha hPcard hLodd hPL hEL hnormP hsup
        hinf hEbot hCfree hstab hTIor habel)
      hCfree hSIrr τ hτ hτiso hτ1

theorem isCoherent_indCharSpanZeroHom
    (hp : p.Prime) (hpodd : Odd p) (ha : 1 ≤ a) (hPcard : Nat.card ↥P = p ^ a)
    (hLodd : Odd (Nat.card ↥L)) (hPL : P ≤ L) (hEL : E ≤ L)
    (hnormP : L ≤ normalizer (P : Set G))
    (hsup : P ⊔ E = L) (hinf : P ⊓ E = ⊥) (hEbot : E ≠ ⊥)
    (hCfree : ∀ u ∈ E, u ≠ 1 → P ⊓ centralizer ({u} : Set G) = ⊥)
    (hstab : ∀ g : G, (fun x => g⁻¹ * x * g) '' ((P : Set G) \ {1}) = (P : Set G) \ {1} ↔ g ∈ L)
    (hTIor : ∀ g : G, (fun x => g⁻¹ * x * g) '' ((P : Set G) \ {1}) = (P : Set G) \ {1} ∨
      (fun x => g⁻¹ * x * g) '' ((P : Set G) \ {1}) ∩ ((P : Set G) \ {1}) = ∅) :
    IsCoherent (indFam (P.subgroupOf L) (nonprincipalIrr ↥(P.subgroupOf L)))
      ((isTIWithNormalizer_sdiff hp ha hPcard hPL hstab hTIor).indCharSpanZeroHom
        (charSpanZero_le_dadeZDomain_sdiff (E := E) hp ha hPcard hPL hEL hnormP hsup hinf
          hCfree)) :=
  isCoherent_indFam_nonprincipalIrr hp hpodd ha hPcard hLodd hPL hEL hnormP hsup hinf hEbot
    hCfree hstab hTIor _ (IsTIWithNormalizer.coe_indCharSpanZeroHom _ _)

end Config

end SibleyPGroupCoherence

end CFSG.FeitThompson

end
