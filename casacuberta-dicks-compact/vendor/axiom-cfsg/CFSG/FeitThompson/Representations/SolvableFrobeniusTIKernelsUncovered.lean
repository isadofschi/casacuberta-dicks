/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/SolvableFrobeniusTIKernelsUncovered.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

import CFSG.FeitThompson.Definitions.CoherentExtensionOfACharacterFamilyMap
public import CFSG.FeitThompson.Definitions.DadeCosetPacket
public import CFSG.FeitThompson.Definitions.DadeData
import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
import CFSG.FeitThompson.Definitions.NormalInducedCharacterFamily
import CFSG.FeitThompson.Definitions.TISubsetWithItsExactNormalizer
public import CFSG.FeitThompson.Definitions.TotalDadeSupport
import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
import CFSG.FeitThompson.Local.SupportingFrobeniusComplementShape
import CFSG.FeitThompson.Representations.AbelianFrobeniusKernelTICoherence
import CFSG.FeitThompson.Representations.CentralActionCasesComplementOrderBound
import CFSG.FeitThompson.Representations.ClassFunctionCauchySchwarzProjection
import CFSG.FeitThompson.Representations.ClassFunctionInnerProductNorms
import CFSG.FeitThompson.Representations.CoherentMultipleKernelUncovered
public import CFSG.FeitThompson.Representations.CoprimeOrdersDisjointPuncturedSupports
import CFSG.FeitThompson.Representations.CrossMaximalFirstWitnessValue
import CFSG.FeitThompson.Representations.DadeIntegerIsometry
import CFSG.FeitThompson.Representations.DadeMapRestrictsInductionTI
import CFSG.FeitThompson.Representations.DadeMapWellDefinedLinear
import CFSG.FeitThompson.Representations.DerivedKernelLayerUniformlyIrreducible
import CFSG.FeitThompson.Representations.FreeCentralSectionCoherentLayer
import CFSG.FeitThompson.Representations.FreeCentralSectionInducedLayerIrreducible
import CFSG.FeitThompson.Representations.FreeCentralSectionJointCoherence
import CFSG.FeitThompson.Representations.FreeCentralSectionTISylowRestriction
import CFSG.FeitThompson.Representations.FrobeniusKernelInductionIrreducible
import CFSG.FeitThompson.Representations.InducedCharacterTraceFormula
import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
import CFSG.FeitThompson.Representations.LinearFrobeniusLayerCoherence
import CFSG.FeitThompson.Representations.NormInequalityDisjointDadeSupports
import CFSG.FeitThompson.Representations.NormalKernelLayerWeightedDegreeSum
import CFSG.FeitThompson.Representations.NormalSubgroupInduction
import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
import CFSG.FeitThompson.Representations.PGroupFrobeniusTISibleyCoherence
import CFSG.FeitThompson.Representations.QuotientFrobeniusNoncoherentChiefReduction
import CFSG.FeitThompson.Representations.SibleyNilpotentFrobeniusCoherence
import CFSG.FeitThompson.Representations.SolvableFrobeniusKernelInducedIndexDegree
import CFSG.FeitThompson.Representations.SolvableFrobeniusKernelTICoherence
import CFSG.FeitThompson.Representations.TISetDadeData
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Field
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
public import Mathlib.Algebra.Order.Field.Power
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Order.Ring.Nat
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Int
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.Submonoid
public import Mathlib.Algebra.Ring.Divisibility.Basic
public import Mathlib.Algebra.Ring.Int.Defs
public import Mathlib.Algebra.Ring.Parity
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
public import Mathlib.Combinatorics.Matroid.Basic
public import Mathlib.Combinatorics.Matroid.Init
public import Mathlib.Data.EReal.Inv
public import Mathlib.Data.Fin.VecNotation
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.Sort
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Fintype.Fin
public import Mathlib.Data.Fintype.Lattice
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
public import Mathlib.NumberTheory.Basic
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
public import Mathlib.Tactic.FieldSimp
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
public import Mathlib.GroupTheory.Solvable

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

namespace FrobeniusMultipleKernel

open _root_.Subgroup
open scoped Pointwise

variable {G : Type*} [Group G]

theorem le_of_coe_mul_eq_left {H E L : Subgroup G}
    (hmul : (H : Set G) * (E : Set G) = (L : Set G)) : H ≤ L := by
  intro h hh
  have hx : h ∈ (H : Set G) * (E : Set G) := ⟨h, hh, 1, one_mem _, mul_one h⟩
  rw [hmul] at hx
  exact hx

theorem le_of_coe_mul_eq_right {H E L : Subgroup G}
    (hmul : (H : Set G) * (E : Set G) = (L : Set G)) : E ≤ L := by
  intro e he
  have hx : e ∈ (H : Set G) * (E : Set G) := ⟨1, one_mem _, e, he, one_mul e⟩
  rw [hmul] at hx
  exact hx

theorem sup_eq_of_coe_mul_eq {H E L : Subgroup G}
    (hmul : (H : Set G) * (E : Set G) = (L : Set G)) : H ⊔ E = L := by
  refine le_antisymm (sup_le (le_of_coe_mul_eq_left hmul) (le_of_coe_mul_eq_right hmul))
    fun l hl => ?_
  have hx : l ∈ (H : Set G) * (E : Set G) := by rw [hmul]; exact hl
  obtain ⟨h, hh, e, he, rfl⟩ := hx
  exact mul_mem (mem_sup_left hh) (mem_sup_right he)

theorem coe_sdiff_eq_image_subgroupOf {K M : Subgroup G} (hKM : K ≤ M) :
    (K : Set G) \ {1} = (fun x : ↥M => (x : G)) '' ((K.subgroupOf M : Set ↥M) \ {1}) := by
  ext x
  constructor
  · rintro ⟨hxK, hx1⟩
    exact ⟨⟨x, hKM hxK⟩, ⟨Subgroup.mem_subgroupOf.2 hxK, by simpa using hx1⟩, rfl⟩
  · rintro ⟨y, ⟨hyK, hy1⟩, rfl⟩
    exact ⟨Subgroup.mem_subgroupOf.1 hyK, by simpa using hy1⟩

theorem totalDadeSupport_bot_eq_puncturedConjSupport (K : Subgroup G) :
    totalDadeSupport ((K : Set G) \ {1}) (fun _ => (⊥ : Subgroup G)) = puncturedConjSupport K := by
  ext x
  rw [mem_totalDadeSupport_iff_exists_isConj, mem_puncturedConjSupport_iff]
  constructor
  · rintro ⟨a, ⟨haK, ha1⟩, y, hy, hconj⟩
    have hya : y = a := by simpa [mem_dadeCoset_iff, mul_inv_eq_one] using hy
    subst hya
    obtain ⟨c, hc⟩ := isConj_iff.1 hconj
    refine ⟨⟨c⁻¹, ?_⟩, ?_⟩
    · have h2 : c⁻¹ * x * (c⁻¹)⁻¹ = y := by rw [← hc]; group
      rw [h2]; exact haK
    · intro hx1
      exact ha1 (by simpa [hx1] using hconj)
  · rintro ⟨⟨g, hg⟩, hx1⟩
    refine ⟨g * x * g⁻¹, ⟨hg, fun h => hx1 ?_⟩, g * x * g⁻¹, self_mem_dadeCoset _ _,
      isConj_iff.2 ⟨g⁻¹, by group⟩⟩
    have h1 : g * x * g⁻¹ = 1 := h
    have h2 : x = g⁻¹ * (g * x * g⁻¹) * g := by group
    rw [h2, h1]
    group

variable [Finite G] {I : Type*} [Finite I] [Nonempty I] {L H E : I → Subgroup G}

theorem exists_ne_one_notMem_puncturedConjSupport [∀ i, Group.IsSolvable ↥(H i)]
    (hodd : Odd (Nat.card G))
    (hnorm : ∀ i, L i ≤ normalizer ((H i : Set G)))
    (hmul : ∀ i, (H i : Set G) * (E i : Set G) = (L i : Set G))
    (hinf : ∀ i, H i ⊓ E i = ⊥)
    (hHbot : ∀ i, H i ≠ ⊥) (hEbot : ∀ i, E i ≠ ⊥)
    (hCfree : ∀ (i : I), ∀ u ∈ E i, u ≠ 1 → H i ⊓ centralizer ({u} : Set G) = ⊥)
    (hstab : ∀ (i : I) (g : G),
      (fun x => g⁻¹ * x * g) '' ((H i : Set G) \ {1}) = (H i : Set G) \ {1} ↔ g ∈ L i)
    (hTIor : ∀ (i : I) (g : G),
      (fun x => g⁻¹ * x * g) '' ((H i : Set G) \ {1}) = (H i : Set G) \ {1} ∨
        (fun x => g⁻¹ * x * g) '' ((H i : Set G) \ {1}) ∩ ((H i : Set G) \ {1}) = ∅)
    (hcop : Pairwise fun i j => (Nat.card ↥(H i)).Coprime (Nat.card ↥(H j))) :
    ∃ x : G, x ≠ 1 ∧ ∀ i : I, x ∉ puncturedConjSupport (H i) := by
  classical
  have _ : Fintype G := Fintype.ofFinite G
  have hHL : ∀ i, H i ≤ L i := fun i => le_of_coe_mul_eq_left (hmul i)
  have hEL : ∀ i, E i ≤ L i := fun i => le_of_coe_mul_eq_right (hmul i)
  have hsup : ∀ i, H i ⊔ E i = L i := fun i => sup_eq_of_coe_mul_eq (hmul i)
  have _ : ∀ i, Fintype ↥(L i) := fun i => Fintype.ofFinite _
  have hLodd : ∀ i, Odd (Nat.card ↥(L i)) := fun i =>
    hodd.of_dvd_nat (Subgroup.card_subgroup_dvd_card (L i))
  set A : I → Set G := fun i => (H i : Set G) \ {1} with hAdef
  set K : ∀ i, Subgroup ↥(L i) := fun i => (H i).subgroupOf (L i) with hKdef
  have _ : ∀ i, (K i).Normal := fun i => (normal_subgroupOf_iff_le_normalizer (hHL i)).2 (hnorm i)
  have _ : ∀ i, Group.IsSolvable ↥(K i) := fun i =>
    Group.isSolvable_of_isSolvable_injective (f := (subgroupOfEquivOfLe (hHL i)).toMonoidHom)
      (by simpa using (subgroupOfEquivOfLe (hHL i)).injective)
  have hcompl : ∀ i, (K i).IsComplement' ((E i).subgroupOf (L i)) := fun i =>
    SibleyPGroupCoherence.isComplement'_subgroupOf (hHL i) (hEL i) (hnorm i) (hsup i) (hinf i)
  have hKbot : ∀ i, K i ≠ ⊥ := fun i =>
    SibleyNilpotentCoherence.subgroupOf_ne_bot (hHL i) (hHbot i)
  have hEbot' : ∀ i, (E i).subgroupOf (L i) ≠ ⊥ := fun i =>
    SibleyNilpotentCoherence.subgroupOf_ne_bot (hEL i) (hEbot i)
  have hC' : ∀ (i : I), ∀ u ∈ (E i).subgroupOf (L i), u ≠ 1 →
      K i ⊓ centralizer ({u} : Set ↥(L i)) = ⊥ := fun i => free_subgroupOf (hHL i) (hCfree i)
  have hKcard : ∀ i, Nat.card ↥(K i) = Nat.card ↥(H i) := fun i =>
    Nat.card_congr (subgroupOfEquivOfLe (hHL i)).toEquiv
  have isTI : ∀ i, IsTIWithNormalizer (A i) (L i) := fun i =>
    SibleyNilpotentCoherence.isTIWithNormalizer_sdiff (hHbot i) (hstab i) (hTIor i)
  set J : I → G → Subgroup G := fun _ _ => ⊥ with hJdef
  have hDade : ∀ i, IsDadeData (L i) (A i) (J i) := fun i => (isTI i).isDadeData
  set S : ∀ i, Set (↥(L i) → ℂ) := fun i => indFam (K i) (nonprincipalIrr ↥(K i)) with hSdef
  have hSfin : ∀ i, (S i).Finite := fun i =>
    indFam_finite _ (finite_nonprincipalIrr.subset fun _ h => h)
  have _ : ∀ i, Finite ↥(S i) := fun i => (hSfin i).to_subtype
  have hrange : ∀ i, Set.range (Subtype.val : ↥(S i) → (↥(L i) → ℂ)) = S i := fun i =>
    Subtype.range_coe
  have hinj : ∀ i, Function.Injective (Subtype.val : ↥(S i) → (↥(L i) → ℂ)) := fun _ =>
    Subtype.val_injective
  have hSIrr : ∀ i, S i ⊆ Irr ↥(L i) := fun i =>
    SibleyNilpotentCoherence.indFam_subgroupOf_subset_Irr (E := E i) (hHL i) (hEL i) (hnorm i)
      (hsup i) (hinf i) (hHbot i) (hCfree i)
  have hleS : ∀ i, charSpanZero (S i) ≤ dadeZDomain (L i) (A i) := fun i =>
    SibleyNilpotentCoherence.charSpanZero_le_dadeZDomain_sdiff (E := E i) (hHL i) (hEL i)
      (hnorm i) (hsup i) (hinf i) (hHbot i) (hCfree i)
  have hle : ∀ i, charSpanZero (Set.range (Subtype.val : ↥(S i) → (↥(L i) → ℂ)))
      ≤ dadeZDomain (L i) (A i) := fun i => by rw [hrange i]; exact hleS i
  set τ : ∀ i, charSpanZero (Set.range (Subtype.val : ↥(S i) → (↥(L i) → ℂ))) →+ virtualChars G :=
    fun i => (isTI i).indCharSpanZeroHom (hle i) with hτdef
  have hτcoe : ∀ (i : I) (f), ((τ i f : virtualChars G) : G → ℂ)
      = indClassFun (L i) (f : ↥(L i) → ℂ) := fun i =>
    IsTIWithNormalizer.coe_indCharSpanZeroHom _ _
  have hcohτ : ∀ i, IsCoherent (Set.range (Subtype.val : ↥(S i) → (↥(L i) → ℂ))) (τ i) := fun i => by
    refine FreeCentralSectionJointCoherence.isCoherent_of_eq_of_coe_eq
      (tau := indClassFun (L i)) (τ := (isTI i).indCharSpanZeroHom (hleS i)) (hrange i).symm
      (IsTIWithNormalizer.coe_indCharSpanZeroHom _ _)
      (IsTIWithNormalizer.coe_indCharSpanZeroHom _ _) ?_
    exact SibleySolvableCoherence.isCoherent_indFam_nonprincipalIrr (E := E i) (hLodd i) (hHL i)
      (hEL i) (hnorm i) (hsup i) (hinf i) (hHbot i) (hEbot i) (hCfree i) (hstab i) (hTIor i) _
      (IsTIWithNormalizer.coe_indCharSpanZeroHom _ _)
  choose ν hν using fun i => isCoherent_iff.1 (hcohτ i)
  have hζ : ∀ i, ∃ z : ↥(S i), (z : ↥(L i) → ℂ) 1 = ((K i).index : ℂ) := fun i => by
    obtain ⟨θ, hθ, hθne, -, -, hdeg⟩ :=
      exists_mem_Irr_indClassFun_mem_Irr_index (E := (E i).subgroupOf (L i)) (hKbot i)
        (Subgroup.IsComplement.mul_eq (hcompl i)) (disjoint_iff.1 (hcompl i).disjoint) (hC' i)
    exact ⟨⟨_, indClassFun_mem_indFam _ (mem_nonprincipalIrr.2 ⟨hθ, hθne⟩)⟩, hdeg⟩
  choose k₀ hk₀ using hζ
  have hindex : ∀ i, 1 < (K i).index := fun i => by
    rw [index_eq_card_of_isComplement' (hcompl i)]
    exact (Subgroup.one_lt_card_iff_ne_bot _).mpr (hEbot' i)
  have hbound : ∀ i, 2 * (K i).index + 1 ≤ Nat.card ↥(K i) := fun i => by
    have h := two_mul_natCard_le_natCard_sub_one (L := ↥(L i)) (E := (E i).subgroupOf (L i))
      (V := K i) (hLodd i) (hKbot i) (hC' i)
    have hpos : 0 < Nat.card ↥(K i) := Nat.card_pos
    rw [index_eq_card_of_isComplement' (hcompl i)]
    omega
  have hpackets : ∀ i, totalDadeSupport (A i) (J i) = puncturedConjSupport (H i) := fun i =>
    totalDadeSupport_bot_eq_puncturedConjSupport (H i)
  have hdisj : Pairwise fun i j =>
      Disjoint (totalDadeSupport (A i) (J i)) (totalDadeSupport (A j) (J j)) := by
    intro i j hij
    rw [hpackets i, hpackets j]
    exact pairwise_disjoint_puncturedConjSupport hcop hij
  have hdistinct : Function.Injective fun i => Nat.card ↥(K i) := by
    intro i j hij
    have h : Nat.card ↥(H i) = Nat.card ↥(H j) := by
      rw [← hKcard i, ← hKcard j]; exact hij
    exact injective_natCard_of_pairwise_coprime hcop hHbot h
  have hτdade : ∀ (i : I) (f : charSpanZero (Set.range (Subtype.val : ↥(S i) → (↥(L i) → ℂ))))
      (F : dadeDomain (L i) (A i)), (f : ↥(L i) → ℂ) = (F : ↥(L i) → ℂ) →
      ((τ i f : virtualChars G) : G → ℂ)
        = ((dadeMap (hDade i) F : classFun G) : G → ℂ) := by
    intro i f F hfF
    have hkey := dadeMap_eq_indClassFun (hDade i) (isTI i) (subset_refl (A i))
      (F : ↥(L i) → ℂ) F.2
    have hFeq : (⟨(F : ↥(L i) → ℂ), dadeDomain_mono (subset_refl (A i)) F.2⟩ :
        dadeDomain (L i) (A i)) = F := Subtype.ext rfl
    rw [hFeq] at hkey
    rw [hτcoe i f, hfF, hkey]
  obtain ⟨x, hxmem, hx1⟩ :=
    CoherentFrobeniusUncovered.exists_mem_dadeCoverComplement_ne_one (Lsub := L) (A := A) (J := J)
      (H := K) (ξ := fun i => (Subtype.val : ↥(S i) → (↥(L i) → ℂ))) (k₀ := k₀) (τ := τ) (ν := ν)
      hodd hDade
      (fun i => by rw [hAdef]; exact coe_sdiff_eq_image_subgroupOf (hHL i))
      (fun i => by
        rw [hrange i]
        simp only [hSdef, nonprincipalIrr_eq_sdiff_singleton])
      (fun i => by rw [hrange i]; exact hSIrr i) hinj hν hτdade hk₀ hdisj hindex hbound hdistinct
  refine ⟨x, hx1, fun i => ?_⟩
  rw [← hpackets i]
  exact mem_dadeCoverComplement_iff.1 hxmem i

theorem exists_ne_one_notMem_conj_image [∀ i, Group.IsSolvable ↥(H i)]
    (hodd : Odd (Nat.card G))
    (hnorm : ∀ i, L i ≤ normalizer ((H i : Set G)))
    (hmul : ∀ i, (H i : Set G) * (E i : Set G) = (L i : Set G))
    (hinf : ∀ i, H i ⊓ E i = ⊥)
    (hHbot : ∀ i, H i ≠ ⊥) (hEbot : ∀ i, E i ≠ ⊥)
    (hCfree : ∀ (i : I), ∀ u ∈ E i, u ≠ 1 → H i ⊓ centralizer ({u} : Set G) = ⊥)
    (hstab : ∀ (i : I) (g : G),
      (fun x => g⁻¹ * x * g) '' ((H i : Set G) \ {1}) = (H i : Set G) \ {1} ↔ g ∈ L i)
    (hTIor : ∀ (i : I) (g : G),
      (fun x => g⁻¹ * x * g) '' ((H i : Set G) \ {1}) = (H i : Set G) \ {1} ∨
        (fun x => g⁻¹ * x * g) '' ((H i : Set G) \ {1}) ∩ ((H i : Set G) \ {1}) = ∅)
    (hcop : Pairwise fun i j => (Nat.card ↥(H i)).Coprime (Nat.card ↥(H j))) :
    ∃ x : G, x ≠ 1 ∧ ∀ (i : I) (g : G),
      x ∉ (fun y => g⁻¹ * y * g) '' ((H i : Set G) \ {1}) := by
  obtain ⟨x, hx1, hx⟩ := exists_ne_one_notMem_puncturedConjSupport (L := L) (E := E) hodd hnorm
    hmul hinf hHbot hEbot hCfree hstab hTIor hcop
  refine ⟨x, hx1, fun i g hmem => hx i ?_⟩
  rw [puncturedConjSupport_eq_iUnion]
  exact Set.mem_iUnion.2 ⟨g, hmem⟩

end FrobeniusMultipleKernel

end CFSG.FeitThompson

end
