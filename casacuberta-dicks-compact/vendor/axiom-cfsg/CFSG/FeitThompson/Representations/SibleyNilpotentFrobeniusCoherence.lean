/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/SibleyNilpotentFrobeniusCoherence.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.CoherentExtensionOfACharacterFamilyMap
public import CFSG.FeitThompson.Definitions.NormalInducedCharacterFamily
public import CFSG.FeitThompson.Definitions.TISubsetWithItsExactNormalizer
import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
import CFSG.FeitThompson.Local.NilpotentFrobeniusAbelianizationPrimePower
import CFSG.FeitThompson.Local.SmallAbelianizationChiefFactor
import CFSG.FeitThompson.Local.SupportingFrobeniusComplementShape
public import CFSG.FeitThompson.Representations.AbelianFrobeniusKernelTICoherence
public import CFSG.FeitThompson.Representations.ClassFunctionInnerProductNorms
public import CFSG.FeitThompson.Representations.DadeIntegerIsometry
import CFSG.FeitThompson.Representations.InductionIntegerIsometryTISupport
import CFSG.FeitThompson.Representations.LargeAbelianizationDescendingCoherence
import CFSG.FeitThompson.Representations.NormalKernelLayerWeightedDegreeSum
import CFSG.FeitThompson.Representations.NormalSubgroupInduction
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
import CFSG.FeitThompson.Representations.PGroupFrobeniusTISibleyCoherence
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
public import Mathlib.GroupTheory.Nilpotent

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

namespace SibleyNilpotentCoherence

open _root_.Subgroup NormalInducedFamily
open scoped Pointwise

variable {G : Type*} [Group G] [Fintype G] {L H E : Subgroup G} [Fintype ↥L]

omit [Fintype G] [Fintype ↥L] in
theorem subgroupOf_ne_bot (hHL : H ≤ L) (hHbot : H ≠ ⊥) : H.subgroupOf L ≠ ⊥ := by
  intro h
  rw [Subgroup.subgroupOf_eq_bot, disjoint_iff, inf_eq_left.2 hHL] at h
  exact hHbot h

omit [Fintype G] [Fintype ↥L] in
theorem isTIWithNormalizer_sdiff (hHbot : H ≠ ⊥)
    (hstab : ∀ g : G, (fun x => g⁻¹ * x * g) '' ((H : Set G) \ {1}) = (H : Set G) \ {1} ↔ g ∈ L)
    (hTIor : ∀ g : G, (fun x => g⁻¹ * x * g) '' ((H : Set G) \ {1}) = (H : Set G) \ {1} ∨
      (fun x => g⁻¹ * x * g) '' ((H : Set G) \ {1}) ∩ ((H : Set G) \ {1}) = ∅) :
    IsTIWithNormalizer ((H : Set G) \ {1}) L := by
  have : Nontrivial ↥H := (Subgroup.nontrivial_iff_ne_bot H).2 hHbot
  obtain ⟨x, hx⟩ := exists_ne (1 : ↥H)
  exact isTIWithNormalizer_of_conj_image_eq_or_disjoint
    ⟨(x : G), x.2, by simpa using hx⟩ (by simp) hTIor hstab

omit [Fintype G] in
theorem indFam_subgroupOf_subset_Irr (hHL : H ≤ L) (hEL : E ≤ L)
    (hnormH : L ≤ normalizer (H : Set G)) (hsup : H ⊔ E = L) (hinf : H ⊓ E = ⊥) (hHbot : H ≠ ⊥)
    (hCfree : ∀ u ∈ E, u ≠ 1 → H ⊓ centralizer ({u} : Set G) = ⊥) :
    indFam (H.subgroupOf L) (nonprincipalIrr ↥(H.subgroupOf L)) ⊆ Irr ↥L :=
  have _ : (H.subgroupOf L).Normal := (Subgroup.normal_subgroupOf_iff_le_normalizer hHL).2 hnormH
  indFam_nonprincipalIrr_subset_Irr (subgroupOf_ne_bot hHL hHbot)
    (SibleyPGroupCoherence.isComplement'_subgroupOf hHL hEL hnormH hsup hinf)
    (free_subgroupOf hHL hCfree)

omit [Fintype G] in
theorem charSpanZero_le_dadeZDomain_sdiff (hHL : H ≤ L) (hEL : E ≤ L)
    (hnormH : L ≤ normalizer (H : Set G)) (hsup : H ⊔ E = L) (hinf : H ⊓ E = ⊥) (hHbot : H ≠ ⊥)
    (hCfree : ∀ u ∈ E, u ≠ 1 → H ⊓ centralizer ({u} : Set G) = ⊥) :
    charSpanZero (indFam (H.subgroupOf L) (nonprincipalIrr ↥(H.subgroupOf L)))
      ≤ dadeZDomain L ((H : Set G) \ {1}) :=
  have _ : (H.subgroupOf L).Normal := (Subgroup.normal_subgroupOf_iff_le_normalizer hHL).2 hnormH
  charSpanZero_le_dadeZDomain (indFam_mono _ nonprincipalIrr_subset_Irr)
    (indFam_subgroupOf_subset_Irr (E := E) hHL hEL hnormH hsup hinf hHbot hCfree)
    (SibleyPGroupCoherence.sdiff_eq_sdiff_map_subgroupOf hHL)

theorem isCoherent_indFam_nonprincipalIrr [Group.IsNilpotent ↥H]
    (hLodd : Odd (Nat.card ↥L)) (hHL : H ≤ L) (hEL : E ≤ L)
    (hnormH : L ≤ normalizer (H : Set G)) (hsup : H ⊔ E = L) (hinf : H ⊓ E = ⊥)
    (hHbot : H ≠ ⊥) (hEbot : E ≠ ⊥)
    (hCfree : ∀ u ∈ E, u ≠ 1 → H ⊓ centralizer ({u} : Set G) = ⊥)
    (hstab : ∀ g : G, (fun x => g⁻¹ * x * g) '' ((H : Set G) \ {1}) = (H : Set G) \ {1} ↔ g ∈ L)
    (hTIor : ∀ g : G, (fun x => g⁻¹ * x * g) '' ((H : Set G) \ {1}) = (H : Set G) \ {1} ∨
      (fun x => g⁻¹ * x * g) '' ((H : Set G) \ {1}) ∩ ((H : Set G) \ {1}) = ∅)
    (τ : charSpanZero (indFam (H.subgroupOf L) (nonprincipalIrr ↥(H.subgroupOf L))) →+
      virtualChars G)
    (hτ : ∀ f, (τ f : G → ℂ) = indClassFun L (f : ↥L → ℂ)) :
    IsCoherent (indFam (H.subgroupOf L) (nonprincipalIrr ↥(H.subgroupOf L))) τ := by
  classical
  have hnormOf : (H.subgroupOf L).Normal :=
    (Subgroup.normal_subgroupOf_iff_le_normalizer hHL).2 hnormH
  have hHOfbot : H.subgroupOf L ≠ ⊥ := subgroupOf_ne_bot hHL hHbot
  have hnil : Group.IsNilpotent ↥(H.subgroupOf L) :=
    (Group.isNilpotent_congr (Subgroup.subgroupOfEquivOfLe hHL)).2 ‹_›
  have hcompl := SibleyPGroupCoherence.isComplement'_subgroupOf hHL hEL hnormH hsup hinf
  have hmul : ((H.subgroupOf L : Subgroup ↥L) : Set ↥L) *
      ((E.subgroupOf L : Subgroup ↥L) : Set ↥L) = Set.univ := hcompl.mul_eq
  have hinfOf : H.subgroupOf L ⊓ E.subgroupOf L = ⊥ := disjoint_iff.1 hcompl.disjoint
  have hCOf := free_subgroupOf hHL hCfree
  have hA := SibleyPGroupCoherence.sdiff_eq_sdiff_map_subgroupOf (P := H) hHL
  have hTI := isTIWithNormalizer_sdiff hHbot hstab hTIor
  have hpair := SibleyCentralLinearJoining.conjInv_image_eq_or_inter_eq_empty hTI
  by_cases hidx : 4 * Nat.card ↥(E.subgroupOf L) ^ 2 + 1 <
      (⁅H.subgroupOf L, H.subgroupOf L⁆ : Subgroup ↥L).relIndex (H.subgroupOf L)
  ·
    exact isCoherent_kerLayerIndFam_bot_of_coe_eq_indClassFun (E := E.subgroupOf L) hLodd
      hHOfbot hmul hinfOf hCOf hA hstab hpair hidx
      (kerLayerIndFam_bot_eq_indFam_nonprincipalIrr _).symm τ hτ
  ·
    obtain ⟨p, a, d, hp, ha, hd, hcard, -⟩ :=
      exists_prime_pow_natCard_nonempty_mulEquiv_quotientFactor_commutator_self
        (E := E.subgroupOf L) hLodd hHOfbot hCOf (not_lt.1 hidx)
    have hcardH : Nat.card ↥H = p ^ a := by
      rw [← Nat.card_congr (Subgroup.subgroupOfEquivOfLe hHL).toEquiv]; exact hcard
    have hpodd : Odd p := by
      refine hLodd.of_dvd_nat (dvd_trans ?_ (Subgroup.card_dvd_of_le hHL))
      rw [hcardH]
      exact dvd_pow_self p (by omega)
    exact SibleyPGroupCoherence.isCoherent_indFam_nonprincipalIrr hp hpodd ha hcardH hLodd hHL
      hEL hnormH hsup hinf hEbot hCfree hstab hTIor τ hτ

theorem isCoherent_indCharSpanZeroHom [Group.IsNilpotent ↥H]
    (hLodd : Odd (Nat.card ↥L)) (hHL : H ≤ L) (hEL : E ≤ L)
    (hnormH : L ≤ normalizer (H : Set G)) (hsup : H ⊔ E = L) (hinf : H ⊓ E = ⊥)
    (hHbot : H ≠ ⊥) (hEbot : E ≠ ⊥)
    (hCfree : ∀ u ∈ E, u ≠ 1 → H ⊓ centralizer ({u} : Set G) = ⊥)
    (hstab : ∀ g : G, (fun x => g⁻¹ * x * g) '' ((H : Set G) \ {1}) = (H : Set G) \ {1} ↔ g ∈ L)
    (hTIor : ∀ g : G, (fun x => g⁻¹ * x * g) '' ((H : Set G) \ {1}) = (H : Set G) \ {1} ∨
      (fun x => g⁻¹ * x * g) '' ((H : Set G) \ {1}) ∩ ((H : Set G) \ {1}) = ∅) :
    IsCoherent (indFam (H.subgroupOf L) (nonprincipalIrr ↥(H.subgroupOf L)))
      ((isTIWithNormalizer_sdiff hHbot hstab hTIor).indCharSpanZeroHom
        (charSpanZero_le_dadeZDomain_sdiff (E := E) hHL hEL hnormH hsup hinf hHbot hCfree)) :=
  isCoherent_indFam_nonprincipalIrr (E := E) hLodd hHL hEL hnormH hsup hinf hHbot hEbot hCfree
    hstab hTIor _ (IsTIWithNormalizer.coe_indCharSpanZeroHom _ _)

end SibleyNilpotentCoherence

end CFSG.FeitThompson

end
