/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/LargeAbelianizationDescendingCoherence.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.FeitThompson.Definitions.CoherentExtensionOfACharacterFamilyMap
public import CFSG.FeitThompson.Definitions.NormalInducedCharacterFamily
public import CFSG.FeitThompson.Definitions.TISubsetWithItsExactNormalizer
public import CFSG.FeitThompson.Representations.AbelianFrobeniusKernelTICoherence
import CFSG.FeitThompson.Representations.AbelianizationLayerUniformCoherent
public import CFSG.FeitThompson.Representations.DadeIntegerIsometry
import CFSG.FeitThompson.Representations.FrobeniusKernelInductionIrreducible
public import CFSG.FeitThompson.Representations.FrobeniusReciprocityClassFunctions
import CFSG.FeitThompson.Representations.InductionIntegerIsometryTISupport
import CFSG.FeitThompson.Representations.LargeAbelianizationFrobeniusIsometryCoherence
public import CFSG.FeitThompson.Representations.NormalKernelLayerWeightedDegreeSum
public import CFSG.FeitThompson.Representations.NormalSubgroupInduction
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
import CFSG.FeitThompson.Representations.SolvableFrobeniusKernelInducedIndexDegree
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Group.Finset.Indicator
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.Subgroup.ZPowers.Basic
public import Mathlib.Algebra.Module.LinearMap.Defs
public import Mathlib.Algebra.Module.Pi
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Order.Algebra
public import Mathlib.Algebra.Order.BigOperators.Expect
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Norm
public import Mathlib.Analysis.Complex.Order
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.CategoryTheory.Category.Init
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.ZMod.QuotientGroup
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.GroupAction.Hom
public import Mathlib.GroupTheory.GroupAction.SubMulAction
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Defs
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.Sylow
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.ExteriorPower.Basis
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.NumberTheory.Niven
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.DedekindDomain.Basic
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.IntegralClosure.IsIntegral.Defs
public import Mathlib.RingTheory.MvPolynomial.Symmetric.Defs
public import Mathlib.RingTheory.MvPolynomial.Symmetric.NewtonIdentities
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Bound.Init
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.Ineq
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.NormNum.Pow
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.GroupTheory.Nilpotent

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

open NormalInducedFamily
open scoped Pointwise

section Bot

variable {L : Type*} [Group L]

theorem kerLayerIrr_bot_eq_nonprincipalIrr (K : Subgroup L) :
    kerLayerIrr (⊥ : Subgroup L) K = nonprincipalIrr ↥K := by
  ext θ
  rw [mem_kerLayerIrr, mem_nonprincipalIrr]
  refine ⟨fun h => ⟨h.1, h.2.2⟩, fun h => ⟨h.1, fun n hn => ?_, h.2⟩⟩
  rw [show n = 1 from Subtype.ext (by simpa using hn)]

theorem kerLayerIndFam_bot_eq_indFam_nonprincipalIrr [Fintype L] (K : Subgroup L) :
    kerLayerIndFam (⊥ : Subgroup L) K = indFam K (nonprincipalIrr ↥K) := by
  ext f
  rw [mem_kerLayerIndFam, mem_indFam, kerLayerIrr_bot_eq_nonprincipalIrr]

end Bot

variable {G : Type*} [Group G] [Fintype G] {L : Subgroup G} [Fintype ↥L] {A : Set G}
  {H E : Subgroup ↥L} {S : Set (↥L → ℂ)}

omit [Fintype G] in
theorem charSpanZero_kerLayerIndFam_bot_le_dadeZDomain [H.Normal] (hH : H ≠ ⊥)
    (hmul : (H : Set ↥L) * (E : Set ↥L) = Set.univ) (hinf : H ⊓ E = ⊥)
    (hC : ∀ u ∈ E, u ≠ 1 → H ⊓ Subgroup.centralizer {u} = ⊥)
    (hA : A = ((H.map L.subtype : Subgroup G) : Set G) \ {1}) :
    charSpanZero (kerLayerIndFam (⊥ : Subgroup ↥L) H) ≤ dadeZDomain L A :=
  charSpanZero_le_dadeZDomain kerLayerIndFam_subset_indFam
    (kerLayerIndFam_subset_Irr_of_frobenius (E := E) _ hH hmul hinf hC) hA

theorem isCoherent_kerLayerIndFam_bot_of_coe_eq_indClassFun_of_lt_relIndex [H.Normal]
    [Group.IsNilpotent ↥H] (hodd : Odd (Nat.card ↥L)) (hH : H ≠ ⊥)
    (hmul : (H : Set ↥L) * (E : Set ↥L) = Set.univ) (hinf : H ⊓ E = ⊥)
    (hC : ∀ u ∈ E, u ≠ 1 → H ⊓ Subgroup.centralizer {u} = ⊥)
    (hA : A = ((H.map L.subtype : Subgroup G) : Set G) \ {1})
    (hstab : ∀ g : G, (fun x => g⁻¹ * x * g) '' A = A ↔ g ∈ L)
    (hpair : ∀ g k : G, (fun x => g⁻¹ * x * g) '' A = (fun x => k⁻¹ * x * k) '' A ∨
      ((fun x => g⁻¹ * x * g) '' A) ∩ ((fun x => k⁻¹ * x * k) '' A) = ∅)
    (hidx : 4 * H.index ^ 2 + 1 < (⁅H, H⁆ : Subgroup ↥L).relIndex H)
    (hS : S = kerLayerIndFam (⊥ : Subgroup ↥L) H) (τ : charSpanZero S →+ virtualChars G)
    (hτ : ∀ f, (τ f : G → ℂ) = indClassFun L (f : ↥L → ℂ)) :
    IsCoherent S τ := by
  subst hS
  have hTI : IsTIWithNormalizer A L :=
    isTIWithNormalizer_of_stabilizer_eq_and_pairwise hH hA hstab hpair
  have hle := charSpanZero_kerLayerIndFam_bot_le_dadeZDomain (E := E) hH hmul hinf hC hA
  refine isCoherent_kerLayerIndFam_bot_of_lt_relIndex_commutator (E := E) hodd hH hmul hinf hC
    hidx τ ?_ ?_
  · intro f g
    rw [hτ, hτ]
    exact hTI.cfInner_indClassFun (mem_dadeDomain_of_mem_dadeZDomain (hle f.2))
      (mem_dadeDomain_of_mem_dadeZDomain (hle g.2))
  · intro f
    rw [hτ]
    exact hTI.indClassFun_apply_one fun x hx => (mem_dadeZDomain.1 (hle f.2)).2 x hx

theorem isCoherent_kerLayerIndFam_bot_of_coe_eq_indClassFun [H.Normal]
    [Group.IsNilpotent ↥H] (hodd : Odd (Nat.card ↥L)) (hH : H ≠ ⊥)
    (hmul : (H : Set ↥L) * (E : Set ↥L) = Set.univ) (hinf : H ⊓ E = ⊥)
    (hC : ∀ u ∈ E, u ≠ 1 → H ⊓ Subgroup.centralizer {u} = ⊥)
    (hA : A = ((H.map L.subtype : Subgroup G) : Set G) \ {1})
    (hstab : ∀ g : G, (fun x => g⁻¹ * x * g) '' A = A ↔ g ∈ L)
    (hpair : ∀ g k : G, (fun x => g⁻¹ * x * g) '' A = (fun x => k⁻¹ * x * k) '' A ∨
      ((fun x => g⁻¹ * x * g) '' A) ∩ ((fun x => k⁻¹ * x * k) '' A) = ∅)
    (hidx : 4 * Nat.card ↥E ^ 2 + 1 < (⁅H, H⁆ : Subgroup ↥L).relIndex H)
    (hS : S = kerLayerIndFam (⊥ : Subgroup ↥L) H) (τ : charSpanZero S →+ virtualChars G)
    (hτ : ∀ f, (τ f : G → ℂ) = indClassFun L (f : ↥L → ℂ)) :
    IsCoherent S τ :=
  isCoherent_kerLayerIndFam_bot_of_coe_eq_indClassFun_of_lt_relIndex (E := E) hodd hH hmul hinf
    hC hA hstab hpair
    (by rwa [index_eq_card_of_isComplement'
      (isComplement'_of_mul_eq_univ_of_inf_eq_bot hmul hinf)]) hS τ hτ

theorem isCoherent_tiIndCharSpanZeroHom_kerLayerIndFam_bot [H.Normal]
    [Group.IsNilpotent ↥H] (hodd : Odd (Nat.card ↥L)) (hH : H ≠ ⊥)
    (hmul : (H : Set ↥L) * (E : Set ↥L) = Set.univ) (hinf : H ⊓ E = ⊥)
    (hC : ∀ u ∈ E, u ≠ 1 → H ⊓ Subgroup.centralizer {u} = ⊥)
    (hA : A = ((H.map L.subtype : Subgroup G) : Set G) \ {1})
    (hstab : ∀ g : G, (fun x => g⁻¹ * x * g) '' A = A ↔ g ∈ L)
    (hpair : ∀ g k : G, (fun x => g⁻¹ * x * g) '' A = (fun x => k⁻¹ * x * k) '' A ∨
      ((fun x => g⁻¹ * x * g) '' A) ∩ ((fun x => k⁻¹ * x * k) '' A) = ∅)
    (hidx : 4 * Nat.card ↥E ^ 2 + 1 < (⁅H, H⁆ : Subgroup ↥L).relIndex H) :
    IsCoherent (kerLayerIndFam (⊥ : Subgroup ↥L) H)
      ((isTIWithNormalizer_of_stabilizer_eq_and_pairwise hH hA hstab hpair).indCharSpanZeroHom
        (charSpanZero_kerLayerIndFam_bot_le_dadeZDomain (E := E) hH hmul hinf hC hA)) :=
  isCoherent_kerLayerIndFam_bot_of_coe_eq_indClassFun (E := E) hodd hH hmul hinf hC hA hstab
    hpair hidx rfl _ (IsTIWithNormalizer.coe_indCharSpanZeroHom _ _)

end CFSG.FeitThompson
