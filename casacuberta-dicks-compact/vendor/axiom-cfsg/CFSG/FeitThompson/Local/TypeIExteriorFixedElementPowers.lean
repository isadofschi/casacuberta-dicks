/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/TypeIExteriorFixedElementPowers.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AdmissibleCoprimeActionQuadruple
public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TheLocalFrobeniusTypePredicate
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.NormalHallContainsPiSubgroups
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.CentralProductPlaneCentralizer
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.InvariantHallSubgroupsConjugate
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
import CFSG.FeitThompson.Local.PrimeFreeFactorizationFixedSubgroupTransport
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.OddOrder.InvariantHallComplement
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.SignalizerTypeStatements
public import Mathlib
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Finprod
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
public import Mathlib.Algebra.Module.Torsion.Basic
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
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
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.CategoryTheory.Category.Init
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

open CFSG.FeitThompson _root_.Subgroup Pointwise
open CFSG.FeitThompson.Prep09

universe u

variable {G : Type*} [Group G]

theorem subgroupOf_hallCoreIn (M : Subgroup G) :
    (hallCoreIn M).subgroupOf M = hallCore M := by
  rw [hallCoreIn_def, Subgroup.subgroupOf,
    Subgroup.comap_map_eq_self_of_injective M.subtype_injective]

theorem relIndex_hallCoreIn (M : Subgroup G) :
    (hallCoreIn M).relIndex M = (hallCore M).index := by
  rw [Subgroup.relIndex, subgroupOf_hallCoreIn]

theorem hallCoreIn_eq_self_of_index_eq_one {M : Subgroup G}
    (h : (hallCore M).index = 1) : hallCoreIn M = M := by
  rw [hallCoreIn_def, Subgroup.index_eq_one.1 h, ← MonoidHom.range_eq_map, range_subtype]

theorem mem_hallCoreIn_of_orderOf_dvd [Finite G] {M : Subgroup G} {x : G} (hx : x ∈ M)
    (hord : orderOf x ∣ Nat.card (hallCore M)) : x ∈ hallCoreIn M := by
  have hcrit := (isHallSubgroup_hallCore (X := ↥M)).isHallPiSubgroup.mem_iff (⟨x, hx⟩ : M)
  have hmem : (⟨x, hx⟩ : M) ∈ hallCore M := by
    refine hcrit.2 fun p hp => ?_
    rw [(Subgroup.orderOf_coe (⟨x, hx⟩ : M)).symm] at hp
    exact dvd_trans (Nat.dvd_of_mem_primeFactors hp) hord
  exact ⟨⟨x, hx⟩, hmem, rfl⟩

theorem isComplementTo_map_subtype {M : Subgroup G} {K L : Subgroup M}
    (h : K.IsComplement' L) : IsComplementTo M (K.map M.subtype) (L.map M.subtype) := by
  refine ⟨Subgroup.map_subtype_le _, ?_, ?_⟩
  · have hset : ((K : Set M)) * (L : Set M) = Set.univ := h.mul_eq
    have h2 := congrArg (fun s : Set M => (M.subtype : M →* G) '' s) hset
    rw [Set.image_mul] at h2
    simpa [Subgroup.coe_map, Set.image_univ, Subtype.range_coe] using h2
  · rw [← Subgroup.map_inf _ _ _ M.subtype_injective, h.disjoint.eq_bot, Subgroup.map_bot]

theorem FTS_type_I_exterior_power_centralizer
    (h₁ : Statements.FTS_type_I_complement_structure.{u})
    (_h₂ : Statements.FTS_type_I_core_kappa_identity.{u}) :
    Statements.FTS_type_I_exterior_power_centralizer.{u} := by
  intro G _ _ hG M hM hMI k hak hk y hy
  obtain ⟨hyM, hyH, hyc⟩ := hy
  rw [hallCoreIn_def, Subgroup.card_subtype] at hak
  rw [relIndex_hallCoreIn] at hk ⊢
  set a := Nat.card (hallCore ↥M) with ha
  set b := (hallCore ↥M).index with hb
  have hab : a.Coprime b := isGreatest_hallCore.1.2.2
  have hb1 : b ≠ 1 := fun h => hyH (by rw [hallCoreIn_eq_self_of_index_eq_one h]; exact hyM)
  have hk1 : 1 ≤ k := by
    rcases Nat.eq_zero_or_pos k with rfl | h
    · exact absurd (Nat.dvd_one.1 ((Nat.modEq_iff_dvd' (by norm_num : (0 : ℕ) ≤ 1)).1 hk)) hb1
    · exact h
  obtain ⟨m, hm⟩ := (Nat.modEq_iff_dvd' hk1).1 hk.symm
  have hkm : k = b * m + 1 := by omega
  have hyord : orderOf y ∣ a * b := by
    rw [ha, hb, Subgroup.card_mul_index]
    exact M.orderOf_dvd_natCard hyM
  have huord : orderOf (y ^ k) ∣ b :=
    orderOf_dvd_of_pow_eq_one (by
      rw [← pow_mul]
      exact orderOf_dvd_iff_pow_eq_one.1 (hyord.trans (mul_dvd_mul_right hak b)))
  have huM : y ^ k ∈ M := M.pow_mem hyM k
  have hvM : y * (y ^ k)⁻¹ ∈ M := M.mul_mem hyM (M.inv_mem huM)
  have hvord : orderOf (y * (y ^ k)⁻¹) ∣ a :=
    orderOf_dvd_of_pow_eq_one (by
      have hv : y * (y ^ k)⁻¹ = (y ^ (b * m))⁻¹ := by rw [hkm, pow_succ]; group
      rw [hv, inv_pow, ← pow_mul]
      exact inv_eq_one.2 (orderOf_dvd_iff_pow_eq_one.1 (hyord.trans ⟨m, by ring⟩)))
  have hvH : y * (y ^ k)⁻¹ ∈ hallCoreIn M := mem_hallCoreIn_of_orderOf_dvd hvM hvord
  have hu1 : y ^ k ≠ 1 := by
    intro h
    rw [h, inv_one, mul_one] at hvH
    exact hyH hvH
  obtain ⟨x, hx, hx1⟩ :=
    (centIn (hallCoreIn M) {y}).nontrivial_iff_exists_ne_one.1
      ((centIn (hallCoreIn M) {y}).nontrivial_iff_ne_bot.2 hyc)
  have hxu : x ∈ centIn (hallCoreIn M) {y ^ k} := by
    refine mem_centIn.2 ⟨(mem_centIn.1 hx).1, ?_⟩
    intro s hs
    rw [Set.mem_singleton_iff] at hs
    subst hs
    have hcom : Commute y x := (mem_centIn.1 hx).2 y rfl
    exact hcom.pow_left k
  have hcu : centIn (hallCoreIn M) {y ^ k} ≠ ⊥ :=
    (centIn (hallCoreIn M) {y ^ k}).nontrivial_iff_ne_bot.1
      ((centIn (hallCoreIn M) {y ^ k}).nontrivial_iff_exists_ne_one.2 ⟨x, hxu, hx1⟩)
  refine ⟨hu1, huord, hcu, ?_⟩
  have hsolv : Group.IsSolvable ↥M := hG.isSolvable_of_ne_top M hM.1
  have hcop : a.Coprime (Nat.card (zpowers (⟨y ^ k, huM⟩ : M))) := by
    rw [Nat.card_zpowers, ← Subgroup.orderOf_coe (⟨y ^ k, huM⟩ : M)]
    exact Nat.Coprime.coprime_dvd_right huord hab
  obtain ⟨L, hKL, hcompl⟩ :=
    exists_isComplement'_le_of_coprime (H := hallCore ↥M)
      (K := zpowers (⟨y ^ k, huM⟩ : M)) hab hcop
  set U : Subgroup G := L.map M.subtype with hU
  have hUcompl : IsComplementTo M (hallCoreIn M) U := by
    rw [hallCoreIn_def, hU]
    exact isComplementTo_map_subtype hcompl
  have hXU : (zpowers (y ^ k) : Subgroup G) ≤ U := by
    rw [Subgroup.zpowers_le, hU]
    exact ⟨⟨y ^ k, huM⟩, hKL (Subgroup.mem_zpowers _), rfl⟩
  have hXbot : (zpowers (y ^ k) : Subgroup G) ≠ ⊥ := fun h => hu1 (Subgroup.zpowers_eq_bot.1 h)
  have hcX : centIn (hallCoreIn M) ((zpowers (y ^ k) : Subgroup G) : Set G) ≠ ⊥ := by
    rw [centIn_def, centralizer_coe_zpowers]
    exact hcu
  obtain ⟨hle, huniq⟩ := (h₁ G hG M hM hMI U hUcompl).2 _ hXU hXbot hcX
  rw [centralizer_coe_zpowers] at hle huniq
  exact ⟨hM, hle, fun N hN hNle => huniq N hN hNle⟩

end

end CFSG.FeitThompson.Proofs
