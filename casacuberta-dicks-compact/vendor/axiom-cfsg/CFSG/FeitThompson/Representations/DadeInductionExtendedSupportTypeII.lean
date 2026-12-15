/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/DadeInductionExtendedSupportTypeII.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `Set.image_congr'` takes the carrier equality (`rfl`) first.
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AdmissibleCoprimeActionQuadruple
public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.DadeCosetPacket
public import CFSG.FeitThompson.Definitions.DadeData
public import CFSG.FeitThompson.Definitions.DadeSupportExtension
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.NormalInducedCharacterFamily
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.PowerOperationOnClassFunctions
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TISubsetWithItsExactNormalizer
public import CFSG.FeitThompson.Definitions.TheLocalFrobeniusTypePredicate
public import CFSG.FeitThompson.Definitions.TotalDadeSupport
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
public import CFSG.FeitThompson.Representations.ClassFunctionInnerProductNorms
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
import CFSG.FeitThompson.Representations.DadeIntegerIsometry
import CFSG.FeitThompson.Representations.DadeMapRestrictsInductionTI
import CFSG.FeitThompson.Representations.DadeMapWellDefinedLinear
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
public import CFSG.FeitThompson.Representations.FrobeniusReciprocityClassFunctions
import CFSG.FeitThompson.Representations.InductionIntegerIsometryTISupport
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.NormalSubgroupInduction
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
import CFSG.FeitThompson.Representations.TISetDadeData
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.SignalizerTypeStatements
public import Mathlib
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Group.Finset.Indicator
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.EuclideanDomain.Int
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
public import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Field.Basic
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
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Real.Basic
public import Mathlib.CategoryTheory.Category.Init
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Data.Int.ModEq
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Nat.Choose.Dvd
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
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Pi
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.Basis
public import Mathlib.LinearAlgebra.Matrix.Charpoly.Minpoly
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.Unique
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.NumberTheory.Basic
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Multiplicity
public import Mathlib.NumberTheory.Niven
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
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Bound.Init
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.GCD
public import Mathlib.Tactic.NormNum.Ineq
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.NormNum.Pow
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.Ring.RingNF

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open CFSG.FeitThompson _root_.Subgroup
open CFSG.FeitThompson
open CFSG.FeitThompson.Prep09

universe u

variable {G : Type*} [Group G]

theorem isDadeData_congr [Finite G] {L : Subgroup G} {A : Set G} {H H' : G → Subgroup G}
    (hD : IsDadeData L A H) (h : ∀ a ∈ A, H' a = H a) : IsDadeData L A H' where
  subset_sdiff := hD.subset_sdiff
  conj_mem := hD.conj_mem
  fusion := hD.fusion
  le_centralizer := by intro a ha; rw [h a ha]; exact hD.le_centralizer ha
  normal_subgroupOf := by intro a ha; rw [h a ha]; exact hD.normal_subgroupOf ha
  inf_eq_bot := by intro a ha; rw [h a ha]; exact hD.inf_eq_bot ha
  mul_eq := by intro a ha; rw [h a ha]; exact hD.mul_eq ha
  coprime_card := by intro a ha b hb; rw [h a ha]; exact hD.coprime_card ha hb

theorem isTIWithNormalizer_of_normalizer_eq {A : Set G} {M : Subgroup G} (hne : A.Nonempty)
    (h1 : (1 : G) ∉ A) (hnorm : normalizer A = M)
    (hdisj : ∀ g : G, g ∉ M → A ∩ conjSet g A = ∅) : IsTIWithNormalizer A M where
  nonempty := hne
  one_notMem := h1
  normalizer_eq := hnorm
  disjoint_conj_image := by
    intro g hg
    have hg' : g⁻¹ ∉ M := fun h => hg (by simpa using inv_mem h)
    have himg : conjSet g⁻¹ A = MulAut.conj g '' A := by
      refine Set.image_congr' rfl fun x => ?_
      simp [mul_assoc]
    rw [Set.disjoint_iff_inter_eq_empty, ← himg]
    exact hdisj g⁻¹ hg'

theorem mem_classFun_restrict {M : Subgroup G} {f : G → ℂ}
    (hfc : ∀ m ∈ M, ∀ z : G, f (m⁻¹ * z * m) = f z) : (fun x : ↥M => f x) ∈ classFun ↥M := by
  refine mem_classFun.2 fun x y hxy => ?_
  obtain ⟨c, hc⟩ := isConj_iff.1 hxy
  have hcG : (c : G) * (x : G) * (c : G)⁻¹ = (y : G) := by
    have := congrArg (Subtype.val (p := fun z => z ∈ M)) hc
    simpa using this
  have := hfc (c : G)⁻¹ (inv_mem c.2) (x : G)
  rw [inv_inv] at this
  rw [← hcG]
  exact this.symm

theorem dadeCoset_eq_singleton {H : G → Subgroup G} {a : G} (h : H a = ⊥) :
    dadeCoset H a = {a} := by
  ext x
  rw [mem_dadeCoset_iff, h, Subgroup.mem_bot, mul_inv_eq_one, Set.mem_singleton_iff]

theorem mem_dadeSupport_iff_of_trivial {J : G → Subgroup G} {a : G} (h : J a = ⊥) {g : G} :
    g ∈ dadeSupport J a ↔ IsConj a g := by
  rw [mem_dadeSupport_iff, dadeCoset_eq_singleton h]
  simp

theorem mem_totalDadeSupport_iff_of_trivial {A₀ : Set G} {J : G → Subgroup G}
    (hJ : ∀ a ∈ A₀, J a = ⊥) {g : G} :
    g ∈ totalDadeSupport A₀ J ↔ ∃ a ∈ A₀, IsConj a g := by
  rw [mem_totalDadeSupport_iff]
  refine ⟨fun ⟨a, ha, hx⟩ => ⟨a, ha, ?_⟩, fun ⟨a, ha, hc⟩ => ⟨a, ha, ?_⟩⟩
  · exact (mem_dadeSupport_iff_of_trivial (hJ a ha)).1 hx
  · exact (mem_dadeSupport_iff_of_trivial (hJ a ha)).2 hc

theorem extendByZero_restrict {M : Subgroup G} {f : G → ℂ} (hf : ∀ z : G, z ∉ M → f z = 0) :
    extendByZero M (fun x : ↥M => f x) = f := by
  funext x
  by_cases hx : x ∈ M
  · rw [extendByZero_of_mem _ hx]
  · rw [extendByZero_of_notMem M _ hx, hf x hx]

theorem dadeSupportExtension_eq_indClassFun [Fintype G] {M : Subgroup G} {A₀ : Set G}
    {J : G → Subgroup G} (hD : IsDadeData M A₀ J) (hTI : IsTIWithNormalizer A₀ M)
    {f : G → ℂ} (hf0 : ∀ z : G, z ∉ A₀ → f z = 0)
    (hfc : ∀ m ∈ M, ∀ z : G, f (m⁻¹ * z * m) = f z) :
    dadeSupportExtension A₀ J f = indClassFun M (fun x : ↥M => f x) := by
  have hfd : (fun x : ↥M => f x) ∈ dadeDomain M A₀ :=
    mem_dadeDomain.2 ⟨mem_classFun_restrict hfc, fun x hx => hf0 x hx⟩
  have hext : extendByZero M (fun x : ↥M => f x) = f :=
    extendByZero_restrict fun z hz => hf0 z fun h => hz (hD.subset h)
  have h1 := dadeMap_eq_indClassFun hD hTI subset_rfl (fun x : ↥M => f x) hfd
  rw [dadeMap_apply_coe, hext] at h1
  exact h1

theorem classFunInner_eq_cfInner (X : Type*) [Group X] [Fintype X] (f h : X → ℂ) :
    classFunInner X f h = cfInner f h := by
  rw [classFunInner_def, cfInner_def, finsum_eq_sum_of_fintype]

theorem inducedClassFun_eq_indClassFun [Fintype G] (M : Subgroup G) (f : G → ℂ) (g : G) :
    inducedClassFun M f g = indClassFun M (fun x : ↥M => f x) g := by
  classical
  rw [inducedClassFun_def, indClassFun_eq_sum_extendByZero]
  congr 1
  rw [show {x : G | x⁻¹ * g * x ∈ M}
      = ((({x : G | x⁻¹ * g * x ∈ M}).toFinset : Finset G) : Set G) from (Set.coe_toFinset _).symm,
    finsum_mem_coe_finset, Set.toFinset_ofPred, Finset.sum_filter]
  refine Finset.sum_congr rfl fun x _ => ?_
  by_cases hx : x⁻¹ * g * x ∈ M
  · rw [ite_eq_left hx, extendByZero_of_mem _ hx]
  · rw [ite_eq_right hx, extendByZero_of_notMem M _ hx]

theorem FTS_type_II_extended_dade_induction
    (h₁ : Statements.FTS_canonical_signalizer_structure.{u})
    (h₂ : Statements.FTS_type_II_extended_support_ti.{u}) :
    Statements.FTS_type_II_extended_dade_induction.{u} := by
  intro G _ _ hG M E W₁ W₂ hM hMII hW A₀ hA₀
  have : Fintype G := Fintype.ofFinite _
  have : Fintype ↥M := Fintype.ofFinite _
  have hamb : IsFTAmbient G :=
    { isSimpleGroup := hG.isSimpleGroup
      not_isMulCommutative := hG.not_isMulCommutative
      odd_natCard := hG.odd_natCard
      isSolvable := hG.isSolvable_of_ne_top }
  obtain ⟨hHS, hne, hsub, hnorm, hdisj, hfus, hcent⟩ := h₂ G hG M E W₁ W₂ hM hMII hW A₀ hA₀
  have h1A : (1 : G) ∉ A₀ := fun h => (hsub h).2 rfl
  have hTI : IsTIWithNormalizer A₀ M :=
    isTIWithNormalizer_of_normalizer_eq hne h1A hnorm hdisj
  have hJ : ∀ a ∈ A₀, hallSignalizerOn M a = ⊥ := by
    intro a ha
    by_cases haH : a ∈ hallCoreIn M
    ·
      rw [hallSignalizerOn_of_mem haH]
      have ha1 : a ≠ 1 := fun h => (hsub ha).2 h
      have hasig : a ∈ sigmaCore M := hHS ▸ haH
      have haU : a ∈ sigmaSupport G := mem_sigmaSupport.2 ⟨M, hM, hasig, ha1⟩
      have hinf := ((h₁ G hamb a haU).2.2.2.2.1 M
        (mem_sigmaSupportingMaximals.2 ⟨hM, hasig⟩)).2
      have hle : sigmaSignalizer a ≤ M := by
        refine le_trans (sigmaSignalizer_le_centralizer a) ?_
        rw [hcent a ha]
        exact centIn_le M {a}
      exact le_antisymm (by rw [← hinf]; exact le_inf le_rfl hle) bot_le
    · exact hallSignalizerOn_of_notMem haH
  have hD : IsDadeData M A₀ (hallSignalizerOn M) := isDadeData_congr hTI.isDadeData hJ
  refine ⟨hJ, ?_, ?_, ?_, hne, h1A, ?_, hD, ?_, ?_, ?_⟩
  ·
    intro a ha
    refine ⟨by rw [hJ a ha]; exact bot_le, ?_, ?_, ?_, ?_⟩
    · rw [hJ a ha, Subgroup.bot_subgroupOf]; infer_instance
    · rw [hJ a ha, bot_sup_eq, hcent a ha]
    · rw [hJ a ha]
      exact le_top.trans (Subgroup.normalizer_eq_top (⊥ : Subgroup G)).ge
    · rw [hJ a ha]; exact disjoint_bot_left
  ·
    intro a ha b _
    rw [hJ a ha]
    simp
  ·
    intro a ha m hm
    have hmem := Subgroup.mem_normalizer_iff_conj_image_eq.1
      (hnorm ▸ (inv_mem hm) : m⁻¹ ∈ normalizer A₀)
    rw [← hmem]
    exact ⟨a, ha, by simp [MulAut.conj]⟩
  ·
    rintro a ha b hb ⟨g, hg⟩
    exact ⟨g, hfus a ha b hb g hg, hg⟩
  ·
    intro f hf0 hfc g
    have hind := dadeSupportExtension_eq_indClassFun hD hTI hf0 hfc
    refine ⟨⟨?_, ?_⟩, ?_⟩
    · intro a ha hconj
      refine dadeSupportExtension_apply_of_mem_dadeSupport hD ?_ ha
        ((mem_dadeSupport_iff_of_trivial (hJ a ha)).2 hconj)
      intro b _ l hl
      have := hfc l⁻¹ (inv_mem hl) b
      rwa [inv_inv] at this
    · intro hgn
      refine dadeSupportExtension_eq_zero_of_notMem ?_
      intro hmem
      obtain ⟨a, ha, hc⟩ := (mem_totalDadeSupport_iff_of_trivial hJ).1 hmem
      exact hgn a ha hc
    · rw [hind, inducedClassFun_eq_indClassFun]
  ·
    intro f h hf0 hh0 hfc hhc
    rw [dadeSupportExtension_eq_indClassFun hD hTI hf0 hfc,
      dadeSupportExtension_eq_indClassFun hD hTI hh0 hhc,
      classFunInner_eq_cfInner, classFunInner_eq_cfInner]
    exact hTI.cfInner_indClassFun
      (mem_dadeDomain.2 ⟨mem_classFun_restrict hfc, fun x hx => hf0 x hx⟩)
      (mem_dadeDomain.2 ⟨mem_classFun_restrict hhc, fun x hx => hh0 x hx⟩)
  ·
    intro f hf0 hfc hfZ
    have hfd : (fun x : ↥M => f x) ∈ dadeZDomain M A₀ :=
      mem_dadeZDomain.2 ⟨hfZ, fun x hx => hf0 x hx⟩
    rw [dadeSupportExtension_eq_indClassFun hD hTI hf0 hfc]
    exact ⟨hTI.indClassFun_mem_virtualChars hfd,
      hTI.indClassFun_apply_one fun x hx => hf0 x hx⟩

end

end CFSG.FeitThompson.Proofs
